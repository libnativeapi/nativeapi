use codegen_shared::naming::{c_field_type, callback_has_payload};
use std::fmt::Write;
use std::path::Path;

use heck::{ToSnakeCase, ToUpperCamelCase};

use codegen_shared::ir::{
    Alias, Api, Class, Constructor, Enum, EnumVariant, EventGroup, EventVariant, Field, Header,
    Method, Param, Struct, TypeRef,
};
use codegen_shared::naming::{
    c_add_listener_symbol, c_constructor_symbol, c_event_variant, c_event_variant_field,
    c_free_symbol, c_list_field, c_list_free_symbol, c_list_release_symbol, c_method_symbol,
    c_native_object_symbol, c_remove_listener_symbol, c_type_name, emitted_group, foreign_types,
    is_callback, rust_constructor_name, rust_enum_variant, rust_ident, rust_int_type,
    rust_method_name, rust_public_type, struct_has_owned_fields, TypeOrigins, STRING_FREE_FN,
    STRING_LIST_FREE_FN, STRING_MAP_FREE_FN,
};
use codegen_shared::GeneratedFile;

pub fn generate(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    rust_out: &Path,
    prefix: &str,
) -> GeneratedFile {
    GeneratedFile {
        path: rust_out.join(format!("{}.rs", header.stem)),
        contents: render_rust_wrapper(api, header, origins, prefix),
    }
}

/// The crate's module list. `lib.rs` stays hand-written — it also holds the
/// crate's error type — and pulls this in with `include!("modules.rs");`.
pub fn generate_modules(api: &Api, origins: &TypeOrigins, rust_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    writeln!(out, "// AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "// Pulled into lib.rs with `include!(\"modules.rs\");`."
    )
    .unwrap();
    writeln!(out).unwrap();
    let mut modules: Vec<(&str, Vec<String>)> = api
        .headers
        .iter()
        .map(|header| (header.stem.as_str(), reexports(header, origins)))
        .collect();
    modules.sort_unstable_by_key(|(stem, _)| *stem);

    for (stem, _) in &modules {
        writeln!(out, "pub mod {stem};").unwrap();
    }
    writeln!(out).unwrap();
    writeln!(
        out,
        "// Flat re-exports, so `use nativeapi::Display;` works alongside"
    )
    .unwrap();
    writeln!(out, "// `use nativeapi::display::Display;`.").unwrap();
    for (stem, names) in &modules {
        if names.is_empty() {
            continue;
        }
        writeln!(out, "pub use {stem}::{{{}}};", names.join(", ")).unwrap();
    }
    GeneratedFile {
        path: rust_out.join("modules.rs"),
        contents: out,
    }
}

/// Type names this header owns, in the order they appear. A name declared in
/// several modules (`ListenerId`) is left out: re-exporting it twice would be
/// ambiguous, and it is a plain integer alias anyway.
fn reexports(header: &Header, origins: &TypeOrigins) -> Vec<String> {
    let mut names: Vec<String> = Vec::new();
    let owns = |name: &str| origins.get(name).map(String::as_str) == Some(header.stem.as_str());

    for alias in &header.aliases {
        if owns(&alias.name) {
            names.push(alias.name.clone());
        }
    }
    for item in &header.enums {
        names.push(item.name.clone());
    }
    for item in &header.structs {
        names.push(item.name.clone());
    }
    for group in &header.events {
        names.push(group.name.clone());
    }
    for class in &header.classes {
        names.push(class.name.clone());
        if class.is_instance() {
            names.push(format!("{}Ref", class.name));
        }
    }
    names
}

fn render_rust_wrapper(api: &Api, header: &Header, origins: &TypeOrigins, prefix: &str) -> String {
    let mut out = String::new();
    writeln!(out, "// AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out, "#![allow(dead_code)]").unwrap();
    writeln!(out, "#![allow(unused_imports)]").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "use cnativeapi;").unwrap();
    writeln!(out, "use std::ffi::{{CStr, CString}};").unwrap();
    writeln!(out).unwrap();

    // Types owned by other generated modules of this crate.
    let mut imports: Vec<(String, String)> = foreign_types(header, origins)
        .into_iter()
        .filter_map(|name| origins.get(&name).map(|stem| (stem.clone(), name)))
        .collect();
    // Nested value structs keep their conversion buffers alive in RawOf<T>.
    for item in &header.structs {
        for field in &item.fields {
            if let TypeRef::Struct { name, .. } = &field.ty {
                if let Some(module) = origins.get(name).filter(|module| *module != &header.stem) {
                    imports.push((module.clone(), format!("RawOf{name}")));
                }
            }
        }
    }
    // Event handles use the non-owning Ref wrapper, which is a distinct Rust
    // type even though the IR names only the underlying C++ class.
    for group in &header.events {
        for field in group.common.iter().chain(
            group
                .variants
                .iter()
                .flat_map(|variant| variant.fields.iter()),
        ) {
            if let TypeRef::Object { name, .. } = &field.ty {
                if let Some(module) = origins.get(name).filter(|module| *module != &header.stem) {
                    imports.push((module.clone(), format!("{name}Ref")));
                }
            }
        }
    }
    imports.sort();
    imports.dedup();
    if !imports.is_empty() {
        let mut current = String::new();
        let mut names: Vec<String> = Vec::new();
        for (module, name) in imports {
            if current != module {
                write_use(&mut out, &current, &names);
                current = module;
                names = Vec::new();
            }
            names.push(name);
        }
        write_use(&mut out, &current, &names);
        writeln!(out).unwrap();
    }

    if header.classes.iter().any(|class| class.event.is_some()) {
        writeln!(out, "/// Identifies one registered event listener.").unwrap();
        writeln!(
            out,
            "pub type ListenerId = cnativeapi::native_listener_id_t;"
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for alias in &header.aliases {
        if origins.get(&alias.name).map(String::as_str) != Some(header.stem.as_str()) {
            continue;
        }
        writeln!(out, "{}", alias_decl(alias)).unwrap();
        writeln!(out).unwrap();
    }

    for item in &header.enums {
        render_rust_enum(&mut out, item, prefix);
    }

    for item in &header.structs {
        render_rust_struct(&mut out, api, item, prefix);
    }

    for group in &header.events {
        render_rust_event(&mut out, group, prefix);
    }

    for class in &header.classes {
        if class.is_instance() {
            render_rust_handle_type(&mut out, class, prefix);
        } else {
            writeln!(out, "{};", class_decl(class)).unwrap();
            writeln!(out).unwrap();
        }

        writeln!(out, "impl {} {{", class.name).unwrap();
        if class.is_instance() {
            render_rust_handle_helpers(&mut out, class, prefix);
        }
        for ctor in &class.constructors {
            render_rust_constructor(&mut out, class, ctor, prefix);
        }
        for method in &class.methods {
            render_rust_method(&mut out, class, method, header, prefix);
        }
        if class.is_instance() && class.native_object {
            render_rust_native_object(&mut out, class, prefix);
        }
        render_rust_listener(&mut out, api, class, prefix);
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();

        if class.is_instance() {
            render_rust_drop(&mut out, class, prefix);
        }
    }

    out
}

fn write_use(out: &mut String, module: &str, names: &[String]) {
    if module.is_empty() || names.is_empty() {
        return;
    }
    if names.len() == 1 {
        writeln!(out, "use crate::{module}::{};", names[0]).unwrap();
    } else {
        writeln!(out, "use crate::{module}::{{{}}};", names.join(", ")).unwrap();
    }
}

// ---------------------------------------------------------------------------
// Enums and structs
// ---------------------------------------------------------------------------

fn render_rust_enum(out: &mut String, item: &codegen_shared::ir::Enum, prefix: &str) {
    writeln!(out, "#[repr(i32)]").unwrap();
    writeln!(out, "#[derive(Debug, Copy, Clone, PartialEq, Eq)]").unwrap();
    writeln!(out, "{} {{", enum_decl(item)).unwrap();
    for variant in &item.variants {
        writeln!(out, "    {},", enum_variant_decl(item, variant).1).unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    let c_ty = format!("cnativeapi::{}", c_type_name(prefix, &item.name));
    writeln!(out, "impl {} {{", item.name).unwrap();
    writeln!(out, "    pub(crate) fn from_raw(raw: {c_ty}) -> Self {{").unwrap();
    writeln!(out, "        match raw {{").unwrap();
    for variant in &item.variants {
        writeln!(
            out,
            "            cnativeapi::{} => Self::{},",
            c_enum_variant_const(prefix, item, &variant.name),
            rust_enum_variant(&variant.name)
        )
        .unwrap();
    }
    let fallback = item
        .variants
        .first()
        .map(|variant| rust_enum_variant(&variant.name))
        .unwrap_or_else(|| "Unknown".to_string());
    writeln!(out, "            _ => Self::{fallback},").unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "    pub(crate) fn to_raw(self) -> {c_ty} {{").unwrap();
    writeln!(out, "        self as {c_ty}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// bindgen keeps the C spelling for enum constants.
fn c_enum_variant_const(prefix: &str, item: &codegen_shared::ir::Enum, variant: &str) -> String {
    codegen_shared::naming::c_enum_variant(prefix, item, variant)
}

fn render_rust_struct(out: &mut String, api: &Api, item: &Struct, prefix: &str) {
    // Trait support is transitive: a nested Rectangle is not Eq, and a
    // nested handle/callback cannot gain traits its fields don't implement.
    let traits = struct_traits(api, item);
    let names: Vec<_> = [(1, "Debug"), (2, "Clone"), (4, "PartialEq"), (8, "Eq")]
        .into_iter().filter_map(|(bit, name)| (traits & bit != 0).then_some(name)).collect();
    if !names.is_empty() {
        writeln!(out, "#[derive({})]", names.join(", ")).unwrap();
    }
    writeln!(out, "{} {{", struct_decl(item)).unwrap();
    for field in &item.fields {
        writeln!(out, "    {},", struct_field_decl(field).1).unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    let ffi_struct = format!("cnativeapi::{}", c_type_name(prefix, &item.name));
    writeln!(out, "impl {} {{", item.name).unwrap();
    writeln!(
        out,
        "    pub(crate) unsafe fn from_raw(raw: &{ffi_struct}) -> Self {{"
    )
    .unwrap();
    writeln!(out, "        Self {{").unwrap();
    for field in &item.fields {
        let name = rust_ident(&field.name.to_snake_case());
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(out, "            {name}: if raw.{raw}.is_null() {{ None }} else {{ Some(CStr::from_ptr(raw.{raw}).to_string_lossy().into_owned()) }},").unwrap();
            }
            TypeRef::Enum {
                name: enum_name, ..
            } => {
                writeln!(out, "            {name}: {enum_name}::from_raw(raw.{raw}),").unwrap();
            }
            TypeRef::Struct {
                name: struct_name, ..
            } => {
                writeln!(
                    out,
                    "            {name}: {struct_name}::from_raw(&raw.{raw}),"
                )
                .unwrap();
            }
            TypeRef::Optional { .. } | TypeRef::Object { .. } | TypeRef::Vector { .. } => {
                writeln!(
                    out,
                    "            {name}: {},",
                    owned_raw_expr(&field.ty, &format!("raw.{raw}"))
                )
                .unwrap();
            }
            TypeRef::Callback { .. } => {
                writeln!(out, "            {name}: None,").unwrap();
            }
            _ => {
                writeln!(out, "            {name}: raw.{raw},").unwrap();
            }
        }
    }
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();

    // The reverse direction: needed wherever a struct crosses as a parameter.
    writeln!(
        out,
        "    pub(crate) fn to_raw(&self) -> RawOf{} {{",
        item.name
    )
    .unwrap();
    writeln!(out, "        let mut raw = {ffi_struct}::default();").unwrap();
    let mut owned = Vec::new();
    for field in &item.fields {
        let name = rust_ident(&field.name.to_snake_case());
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(
                    out,
                    "        let {raw}_owned = self.{name}.as_deref().map(|value| CString::new(value).unwrap_or_default());"
                )
                .unwrap();
                writeln!(
                    out,
                    "        raw.{raw} = {raw}_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);"
                )
                .unwrap();
                owned.push(format!("{raw}_owned"));
            }
            TypeRef::Enum { .. } => {
                writeln!(out, "        raw.{raw} = self.{name}.to_raw();").unwrap();
            }
            TypeRef::Struct { .. } => {
                writeln!(out, "        let {raw}_nested = self.{name}.to_raw();").unwrap();
                writeln!(out, "        raw.{raw} = {raw}_nested.raw;").unwrap();
                owned.push(format!("{raw}_nested"));
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                writeln!(out, "        let {raw}_owned = self.{name}.as_deref().map(|v| CString::new(v).expect(\"interior NUL\"));\n        raw.{raw} = {raw}_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);").unwrap();
                owned.push(format!("{raw}_owned"));
            }
            TypeRef::Object { .. } => {
                writeln!(
                    out,
                    "        raw.{raw} = self.{name}.as_ref().map_or(0, |v| v.as_raw());"
                )
                .unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(out, "        let {raw}_owned: Vec<CString> = self.{name}.iter().map(|v| CString::new(v.as_str()).expect(\"interior NUL\")).collect();\n        let mut {raw}_items: Vec<*mut std::os::raw::c_char> = {raw}_owned.iter().map(|v| v.as_ptr() as *mut _).collect();\n        raw.{raw} = cnativeapi::native_string_list_t {{ items: {raw}_items.as_mut_ptr(), count: {raw}_items.len() as _ }};").unwrap();
                owned.push(format!("{raw}_owned"));
                owned.push(format!("{raw}_items"));
            }
            TypeRef::Callback { params } => {
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = codegen_shared::naming::c_release_user_data_param(&field.name);
                writeln!(out, "        if let Some(callback) = &self.{name} {{").unwrap();
                render_callback_trampoline(out, params, "            ");
                writeln!(
                    out,
                    "            raw.{raw} = Some(trampoline);\n            raw.{user_data} = into_user_data(callback.clone());\n            raw.{release} = Some(release);"
                )
                .unwrap();
                writeln!(out, "        }}").unwrap();
            }
            _ => {
                writeln!(out, "        raw.{raw} = self.{name};").unwrap();
            }
        }
    }
    writeln!(out, "        RawOf{} {{ raw, _owned: ({}) }}", item.name, {
        let mut parts = owned.clone();
        if parts.len() == 1 {
            parts.push(String::new());
            parts[1] = "()".to_string();
        }
        parts.join(", ")
    })
    .unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    // Anything the raw struct points at has to outlive the call, so `to_raw`
    // hands back the backing storage alongside the struct instead of dangling.
    writeln!(
        out,
        "/// `{}` in its C form, keeping any borrowed buffers alive.",
        item.name
    )
    .unwrap();
    writeln!(out, "pub(crate) struct RawOf{} {{", item.name).unwrap();
    writeln!(out, "    pub(crate) raw: {ffi_struct},").unwrap();
    writeln!(out, "    _owned: ({}),", owned_tuple_type(item)).unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn owned_tuple_type(item: &Struct) -> String {
    let mut parts: Vec<String> = Vec::new();
    for field in &item.fields {
        match &field.ty {
            TypeRef::String | TypeRef::CString => parts.push("Option<CString>".to_string()),
            TypeRef::Struct { name, .. } => parts.push(format!("RawOf{name}")),
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                parts.push("Option<CString>".into())
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                parts.push("Vec<CString>".into());
                parts.push("Vec<*mut std::os::raw::c_char>".into());
            }
            _ => {}
        }
    }
    if parts.len() == 1 {
        parts.push("()".to_string());
    }
    parts.join(", ")
}

fn struct_traits(api: &Api, item: &Struct) -> u8 {
    item.fields.iter().fold(15, |traits, field| traits & type_traits(api, &field.ty))
}

fn type_traits(api: &Api, ty: &TypeRef) -> u8 {
    match ty {
        TypeRef::Float { .. } => 7,
        TypeRef::Object { .. } => 1,
        TypeRef::Callback { .. } => 2,
        TypeRef::Optional { inner } => type_traits(api, inner),
        TypeRef::Vector { element } => type_traits(api, element),
        TypeRef::Struct { name, .. } => api.headers.iter()
            .flat_map(|header| &header.structs).find(|item| item.name == *name)
            .map_or(0, |item| struct_traits(api, item)),
        _ => 15,
    }
}

#[cfg(test)]
mod struct_tests {
    use super::*;

    #[test]
    fn nested_cross_module_values_import_raw_storage_and_preserve_trait_limits() {
        let rectangle = Struct {
            name: "Rectangle".into(), qualified_name: "nativeapi::Rectangle".into(),
            fields: vec![Field { name: "width".into(), ty: TypeRef::Float { name: "double".into() } }],
            methods: vec![], constants: vec![],
        };
        let capture = Struct {
            name: "CaptureOptions".into(), qualified_name: "nativeapi::CaptureOptions".into(),
            fields: vec![Field { name: "crop".into(), ty: TypeRef::Struct {
                name: "Rectangle".into(), qualified_name: "nativeapi::Rectangle".into(),
            } }], methods: vec![], constants: vec![],
        };
        let header = |stem: &str, item| Header {
            path: format!("{stem}.h").into(), stem: stem.into(), namespace: "nativeapi".into(),
            enums: vec![], structs: vec![item], classes: vec![], aliases: vec![], events: vec![],
        };
        let api = Api { headers: vec![header("geometry", rectangle), header("capture", capture)],
            diagnostics: vec![], docs: Default::default() };
        let origins = codegen_shared::naming::type_origins(&api);
        let text = render_rust_wrapper(&api, &api.headers[1], &origins, "native_");
        assert!(text.contains("RawOfRectangle"));
        assert!(text.contains("use crate::geometry::{RawOfRectangle, Rectangle}"));
        assert!(text.contains("#[derive(Debug, Clone, PartialEq)]"));
        assert!(!text.contains("PartialEq, Eq"));
        assert_eq!(type_traits(&api, &TypeRef::Object {
            name: "Window".into(), qualified_name: "nativeapi::Window".into(), shared: true,
        }), 1);
    }
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_rust_event(out: &mut String, group: &EventGroup, prefix: &str) {
    writeln!(out, "/// One `{}`, in its concrete form.", group.name).unwrap();
    writeln!(out, "#[derive(Debug, Clone, PartialEq)]").unwrap();
    writeln!(out, "{} {{", event_decl(group)).unwrap();
    for variant in &group.variants {
        writeln!(out, "    {},", event_variant_decl(group, variant).1).unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    let raw_ty = format!("cnativeapi::{}", c_type_name(prefix, &group.name));
    writeln!(out, "impl {} {{", group.name).unwrap();
    writeln!(
        out,
        "    pub(crate) unsafe fn from_raw(raw: &{raw_ty}) -> Option<Self> {{"
    )
    .unwrap();
    writeln!(out, "        Some(match raw.type_ {{").unwrap();
    for variant in &group.variants {
        let payload = c_event_variant_field(&variant.discriminant);
        let mut fields: Vec<String> = Vec::new();
        for field in &group.common {
            fields.push(format!(
                "{}: {}",
                rust_ident(&field.name.to_snake_case()),
                raw_field_expr(&field.ty, &format!("raw.{}", field.name.to_snake_case()))
            ));
        }
        for field in &variant.fields {
            fields.push(format!(
                "{}: {}",
                rust_ident(&field.name.to_snake_case()),
                raw_field_expr(
                    &field.ty,
                    &format!("raw.data.{payload}.{}", field.name.to_snake_case())
                )
            ));
        }
        let constructor = if fields.is_empty() {
            format!("Self::{}", variant.discriminant.to_upper_camel_case())
        } else {
            format!(
                "Self::{} {{ {} }}",
                variant.discriminant.to_upper_camel_case(),
                fields.join(", ")
            )
        };
        writeln!(
            out,
            "            cnativeapi::{} => {constructor},",
            c_event_variant(prefix, &group.name, &variant.discriminant)
        )
        .unwrap();
    }
    writeln!(out, "            _ => return None,").unwrap();
    writeln!(out, "        }})").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// Payload field type. A handle in an event is borrowed, so it surfaces as the
/// non-owning `XRef` rather than as an owned wrapper that would release it.
fn rust_event_field_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Object { name, .. } => format!("{name}Ref"),
        other => rust_public_type(other),
    }
}

/// Reads one event payload field out of the raw struct.
fn raw_field_expr(ty: &TypeRef, access: &str) -> String {
    match ty {
        TypeRef::String | TypeRef::CString => format!(
            "if {access}.is_null() {{ None }} else {{ Some(CStr::from_ptr({access}).to_string_lossy().into_owned()) }}"
        ),
        // Borrowed: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => format!(
            "if {access}.items.is_null() {{ Vec::new() }} else {{ (0..{access}.count as usize).map(|index| {{ let ptr = *{access}.items.add(index); if ptr.is_null() {{ String::new() }} else {{ CStr::from_ptr(ptr).to_string_lossy().into_owned() }} }}).collect() }}"
        ),
        TypeRef::Enum { name, .. } => format!("{name}::from_raw({access})"),
        TypeRef::Struct { name, .. } => format!("{name}::from_raw(&{access})"),
        // Borrowed for the duration of the callback only; see `XRef`.
        TypeRef::Object { name, .. } => format!("{name}Ref::from_raw({access})"),
        _ => access.to_string(),
    }
}

/// Listener registration for a class deriving from `EventEmitter<T>`.
fn render_rust_listener(out: &mut String, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let raw_ty = format!("cnativeapi::{}", c_type_name(prefix, &group.name));
    let instance = class.is_instance();
    let (add_decl, remove_decl) = listener_decls(class, group);
    let self_arg = if instance { "self.handle, " } else { "" };

    writeln!(
        out,
        "    /// Registers `callback` for every `{}` this `{}` emits.",
        group.name, class.name
    )
    .unwrap();
    writeln!(out, "    ///").unwrap();
    writeln!(
        out,
        "    /// The closure is dropped on the main thread once the listener is removed"
    )
    .unwrap();
    writeln!(out, "    /// or its emitter destroyed.").unwrap();
    writeln!(out, "    {add_decl} {{").unwrap();
    writeln!(
        out,
        "        unsafe extern \"C\" fn trampoline(event: *const {raw_ty}, user_data: *mut std::ffi::c_void) {{"
    )
    .unwrap();
    writeln!(
        out,
        "            if event.is_null() || user_data.is_null() {{"
    )
    .unwrap();
    writeln!(out, "                return;").unwrap();
    writeln!(out, "            }}").unwrap();
    writeln!(
        out,
        "            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {{"
    )
    .unwrap();
    writeln!(
        out,
        "                let callback = &*(user_data as *const Box<dyn Fn(&{}) + Send + Sync>);",
        group.name
    )
    .unwrap();
    writeln!(
        out,
        "                if let Some(event) = {}::from_raw(&*event) {{",
        group.name
    )
    .unwrap();
    writeln!(out, "                    callback(&event);").unwrap();
    writeln!(out, "                }}").unwrap();
    writeln!(out, "            }}));").unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(
        out,
        "        let boxed: Box<Box<dyn Fn(&{}) + Send + Sync>> = Box::new(Box::new(callback));",
        group.name
    )
    .unwrap();
    writeln!(
        out,
        "        let user_data = Box::into_raw(boxed) as *mut std::ffi::c_void;"
    )
    .unwrap();
    writeln!(
        out,
        "        unsafe extern \"C\" fn release(user_data: *mut std::ffi::c_void) {{"
    )
    .unwrap();
    writeln!(out, "            if !user_data.is_null() {{").unwrap();
    writeln!(
        out,
        "                let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {{"
    )
    .unwrap();
    writeln!(
        out,
        "                    drop(Box::from_raw(user_data as *mut Box<dyn Fn(&{}) + Send + Sync>));",
        group.name
    )
    .unwrap();
    writeln!(out, "                }}));").unwrap();
    writeln!(out, "            }}").unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(
        out,
        "        unsafe {{ cnativeapi::{}({self_arg}Some(trampoline), user_data, Some(release)) }}",
        c_add_listener_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "    /// Unregisters a listener. Returns false if unknown."
    )
    .unwrap();
    writeln!(out, "    {remove_decl} {{").unwrap();
    writeln!(
        out,
        "        unsafe {{ cnativeapi::{}({self_arg}listener_id) }}",
        c_remove_listener_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
}

// ---------------------------------------------------------------------------
// Handles
// ---------------------------------------------------------------------------

fn render_rust_handle_type(out: &mut String, class: &Class, prefix: &str) {
    let handle_ty = format!("cnativeapi::{}", c_type_name(prefix, &class.name));
    writeln!(out, "/// Owned handle to a native `{}`.", class.name).unwrap();
    if let Some(base) = &class.base {
        writeln!(out, "///").unwrap();
        writeln!(
            out,
            "/// Derefs to [`{base}`]: the C ABI resolves this handle as a `{base}` too, so"
        )
        .unwrap();
        writeln!(
            out,
            "/// every `{base}` method is available and a `&{}` coerces to `&{base}`.",
            class.name
        )
        .unwrap();
    }
    writeln!(out, "#[derive(Debug)]").unwrap();
    // Transparent over the handle so a derived class can reinterpret itself as
    // its base (same single field, same layout).
    writeln!(out, "#[repr(transparent)]").unwrap();
    writeln!(out, "{} {{", class_decl(class)).unwrap();
    writeln!(out, "    handle: {handle_ty},").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
    if let Some(base) = &class.base {
        let (deref_impl, deref_target) = deref_decls(class, base);
        writeln!(out, "{deref_impl} {{").unwrap();
        writeln!(out, "    {deref_target}").unwrap();
        writeln!(out, "    fn deref(&self) -> &{base} {{").unwrap();
        writeln!(
            out,
            "        // Both are #[repr(transparent)] over the same handle type."
        )
        .unwrap();
        writeln!(
            out,
            "        unsafe {{ &*(self as *const {} as *const {base}) }}",
            class.name
        )
        .unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
        writeln!(out, "impl AsRef<{base}> for {} {{", class.name).unwrap();
        writeln!(out, "    fn as_ref(&self) -> &{base} {{").unwrap();
        writeln!(out, "        self").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }
}

fn render_rust_handle_helpers(out: &mut String, class: &Class, prefix: &str) {
    let handle_ty = format!("cnativeapi::{}", c_type_name(prefix, &class.name));
    writeln!(out, "    /// Adopts a handle returned by the C API.").unwrap();
    writeln!(out, "    ///").unwrap();
    writeln!(out, "    /// # Safety").unwrap();
    writeln!(
        out,
        "    /// `handle` must be a live handle that is not owned elsewhere."
    )
    .unwrap();
    writeln!(
        out,
        "    pub unsafe fn from_raw(handle: {handle_ty}) -> Option<Self> {{"
    )
    .unwrap();
    // A handle is a table index; zero is the "no object" sentinel.
    writeln!(out, "        if handle == 0 {{").unwrap();
    writeln!(out, "            None").unwrap();
    writeln!(out, "        }} else {{").unwrap();
    writeln!(out, "            Some(Self {{ handle }})").unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "    /// Borrows the underlying C handle.").unwrap();
    writeln!(out, "    pub fn as_raw(&self) -> {handle_ty} {{").unwrap();
    writeln!(out, "        self.handle").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
}

/// A handle someone else owns. Event payloads hand these out: the C side
/// releases the handle as soon as the callback returns, so a value that ran
/// `Drop` would double-release it.
fn render_rust_borrowed_handle(out: &mut String, class: &Class, prefix: &str) {
    let handle_ty = format!("cnativeapi::{}", c_type_name(prefix, &class.name));
    let name = &class.name;
    writeln!(
        out,
        "/// A `{name}` owned elsewhere; using it does not release it."
    )
    .unwrap();
    writeln!(out, "#[derive(Debug, Clone, Copy, PartialEq, Eq)]").unwrap();
    writeln!(out, "pub struct {name}Ref({handle_ty});").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "impl {name}Ref {{").unwrap();
    writeln!(
        out,
        "    pub(crate) fn from_raw(handle: {handle_ty}) -> Self {{"
    )
    .unwrap();
    writeln!(out, "        Self(handle)").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "    pub fn as_raw(&self) -> {handle_ty} {{").unwrap();
    writeln!(out, "        self.0").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "    /// Runs `f` against the borrowed handle. The `{name}` it receives"
    )
    .unwrap();
    writeln!(out, "    /// must not outlive the call.").unwrap();
    writeln!(
        out,
        "    pub fn with<R>(&self, f: impl FnOnce(&{name}) -> R) -> R {{"
    )
    .unwrap();
    writeln!(
        out,
        "        let borrowed = std::mem::ManuallyDrop::new({name} {{ handle: self.0 }});"
    )
    .unwrap();
    writeln!(out, "        f(&borrowed)").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_rust_native_object(out: &mut String, class: &Class, prefix: &str) {
    writeln!(
        out,
        "    /// Platform-specific native object behind this handle."
    )
    .unwrap();
    writeln!(
        out,
        "    pub fn native_object(&self) -> *mut std::ffi::c_void {{"
    )
    .unwrap();
    writeln!(
        out,
        "        unsafe {{ cnativeapi::{}(self.handle) }}",
        c_native_object_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
}

fn render_rust_drop(out: &mut String, class: &Class, prefix: &str) {
    writeln!(out, "impl Drop for {} {{", class.name).unwrap();
    writeln!(out, "    fn drop(&mut self) {{").unwrap();
    writeln!(out, "        if self.handle != 0 {{").unwrap();
    writeln!(
        out,
        "            unsafe {{ cnativeapi::{}(self.handle) }};",
        c_free_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    render_rust_borrowed_handle(out, class, prefix);
}

// ---------------------------------------------------------------------------
// Calls
// ---------------------------------------------------------------------------

fn render_rust_constructor(out: &mut String, class: &Class, ctor: &Constructor, prefix: &str) {
    writeln!(
        out,
        "    /// Creates a new `{}`; returns `None` if the native side failed.",
        class.name
    )
    .unwrap();
    render_pointer_safety(out, &ctor.params);
    writeln!(out, "    {} {{", constructor_decl(class, ctor).1).unwrap();
    render_param_bindings(out, &ctor.params, "        ");
    writeln!(out, "        unsafe {{").unwrap();
    writeln!(
        out,
        "            Self::from_raw(cnativeapi::{}({}))",
        c_constructor_symbol(prefix, class, ctor),
        call_args(&ctor.params, None)
    )
    .unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
}

fn render_rust_method(
    out: &mut String,
    class: &Class,
    method: &Method,
    header: &Header,
    prefix: &str,
) {
    let instance = method_has_receiver(class, method);
    render_pointer_safety(out, &method.params);
    writeln!(out, "    {} {{", method_decl(class, method).1).unwrap();

    if class.name == "Clipboard" || class.name == "ClipboardScope" {
        let data_has_nul = "data.text.as_ref().is_some_and(|s| s.contains('\\0')) || data.html.as_ref().is_some_and(|s| s.contains('\\0')) || data.rtf.as_ref().is_some_and(|s| s.contains('\\0')) || data.file_paths.iter().any(|s| s.contains('\\0'))";
        match method.name.as_str() {
            "Write" => {
                writeln!(out, "        if {data_has_nul} {{ return false; }}").unwrap();
            }
            "WriteText" => {
                writeln!(out, "        if text.contains('\\0') {{ return false; }}").unwrap();
            }
            "WriteHtml" => {
                writeln!(out, "        if html.contains('\\0') {{ return false; }}").unwrap();
            }
            "WriteRtf" => {
                writeln!(out, "        if rtf.contains('\\0') {{ return false; }}").unwrap();
            }
            "WriteFilePaths" => {
                writeln!(
                    out,
                    "        if file_paths.iter().any(|s| s.contains('\\0')) {{ return false; }}"
                )
                .unwrap();
            }
            "WriteFormatBase64" => {
                writeln!(
                    out,
                    "        if format.contains('\\0') || base64_data.contains('\\0') {{ return false; }}"
                )
                .unwrap();
            }
            "WriteAsync" => {
                writeln!(
                    out,
                    "        if {data_has_nul} {{ callback(false); return; }}"
                )
                .unwrap();
            }
            "WriteTextAsync" => {
                writeln!(
                    out,
                    "        if text.contains('\\0') {{ callback(false); return; }}"
                )
                .unwrap();
            }
            _ => {}
        }
    }
    render_param_bindings(out, &method.params, "        ");
    writeln!(out, "        unsafe {{").unwrap();

    let receiver = instance.then(|| "self.handle".to_string());
    let args = call_args(&method.params, receiver);
    let symbol = c_method_symbol(prefix, class, method);
    let ffi_fn = format!("cnativeapi::{symbol}");

    render_return(out, &method.return_type, &ffi_fn, &args, header, prefix);

    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
}

/// `unsafe ` when a parameter is a raw pointer, else nothing.
fn pointer_safety(params: &[Param]) -> &'static str {
    if params
        .iter()
        .any(|param| rust_param_type(&param.ty).starts_with('*'))
    {
        "unsafe "
    } else {
        ""
    }
}

/// The `# Safety` doc section of a function `pointer_safety` marks unsafe.
fn render_pointer_safety(out: &mut String, params: &[Param]) {
    if pointer_safety(params).is_empty() {
        return;
    }
    writeln!(out, "    ///").unwrap();
    writeln!(out, "    /// # Safety").unwrap();
    writeln!(
        out,
        "    /// Raw pointers must reference valid platform objects of the expected type."
    )
    .unwrap();
    writeln!(
        out,
        "    /// The caller must uphold the native API's thread and lifetime requirements,"
    )
    .unwrap();
    writeln!(
        out,
        "    /// including keeping objects alive while the returned wrapper uses them."
    )
    .unwrap();
}

fn rust_param_list(params: &[Param]) -> Vec<String> {
    params
        .iter()
        .map(|param| {
            format!(
                "{}: {}",
                rust_ident(&param.name.to_snake_case()),
                rust_param_type(&param.ty)
            )
        })
        .collect()
}

/// Public Rust type for one parameter.
fn rust_param_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::String | TypeRef::CString => "&str".to_string(),
        // A shared_ptr parameter accepts None: that is how the C++ API clears
        // an icon or detaches a submenu.
        TypeRef::Object {
            name, shared: true, ..
        } => format!("Option<&{name}>"),
        TypeRef::Object { name, .. } => format!("&{name}"),
        TypeRef::Struct { name, .. } => format!("&{name}"),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
            format!("&[{}]", element.named_type().unwrap())
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            "&[String]".to_string()
        }
        TypeRef::Map { .. } => "&std::collections::HashMap<String, String>".to_string(),
        TypeRef::Callback { .. } => {
            format!("impl Fn({}) + Send + Sync + 'static", callback_signature(ty))
        }
        TypeRef::Optional { inner } => match inner.as_ref() {
            TypeRef::String | TypeRef::CString => "Option<&str>".to_string(),
            TypeRef::Object { name, .. } => format!("Option<&{name}>"),
            TypeRef::Struct { name, .. } => format!("Option<&{name}>"),
            TypeRef::Callback { .. } => {
                format!(
                    "Option<Box<dyn Fn({}) + Send + Sync>>",
                    callback_signature(inner)
                )
            }
            other => rust_param_type(other),
        },
        other => rust_public_type(other),
    }
}

/// Rust argument list of a callback, e.g. `u32` for `void(WindowId)`.
fn callback_signature(ty: &TypeRef) -> String {
    let TypeRef::Callback { params } = ty.unwrap_optional() else {
        return String::new();
    };
    params
        .iter()
        .map(|param| match param {
            TypeRef::Int { name } => rust_int_type(name),
            TypeRef::Alias { name, .. } => name.clone(),
            TypeRef::Bool => "bool".to_string(),
            other => rust_public_type(other),
        })
        .collect::<Vec<_>>()
        .join(", ")
}

/// Locals a call needs: owned CStrings, converted structs, boxed closures.
fn render_param_bindings(out: &mut String, params: &[Param], indent: &str) {
    for param in params {
        let name = rust_ident(&param.name.to_snake_case());
        match &param.ty {
            TypeRef::String | TypeRef::CString => {
                writeln!(
                    out,
                    "{indent}let {name}_native = CString::new({name}).expect(\"string argument contains interior nul byte\");"
                )
                .unwrap();
            }
            TypeRef::Struct { .. } => {
                writeln!(out, "{indent}let {name}_raw = {name}.to_raw();").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                writeln!(
                    out,
                    "{indent}let {name}_owned: Vec<_> = {name}.iter().map(|value| value.to_raw()).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let {name}_raw: Vec<_> = {name}_owned.iter().map(|value| value.raw).collect();"
                )
                .unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(
                    out,
                    "{indent}let {name}_owned: Vec<CString> = {name}\n{indent}    .iter()\n{indent}    .map(|value| CString::new(value.as_str()).unwrap_or_default())\n{indent}    .collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let mut {name}_ptrs: Vec<*mut std::os::raw::c_char> =\n{indent}    {name}_owned.iter().map(|value| value.as_ptr() as *mut _).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let {name}_native = cnativeapi::native_string_list_t {{\n{indent}    items: {name}_ptrs.as_mut_ptr(),\n{indent}    count: {name}_ptrs.len() as std::os::raw::c_long,\n{indent}}};"
                )
                .unwrap();
            }
            TypeRef::Map { .. } => {
                writeln!(
                    out,
                    "{indent}let {name}_keys: Vec<CString> = {name}.keys().map(|value| CString::new(value.as_str()).unwrap_or_default()).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let {name}_values: Vec<CString> = {name}.values().map(|value| CString::new(value.as_str()).unwrap_or_default()).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let mut {name}_key_ptrs: Vec<*mut std::os::raw::c_char> = {name}_keys.iter().map(|value| value.as_ptr() as *mut _).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let mut {name}_value_ptrs: Vec<*mut std::os::raw::c_char> = {name}_values.iter().map(|value| value.as_ptr() as *mut _).collect();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}let {name}_native = cnativeapi::native_string_map_t {{\n{indent}    keys: {name}_key_ptrs.as_mut_ptr(),\n{indent}    values: {name}_value_ptrs.as_mut_ptr(),\n{indent}    count: {name}_key_ptrs.len() as std::os::raw::c_long,\n{indent}}};"
                )
                .unwrap();
            }
            TypeRef::Callback { params: args } => {
                render_callback_trampoline(out, args, indent);
                writeln!(
                    out,
                    "{indent}let {name}_user_data = into_user_data(std::sync::Arc::new({name}));"
                )
                .unwrap();
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    writeln!(
                        out,
                        "{indent}let {name}_native = {name}.map(|value| CString::new(value).expect(\"string argument contains interior nul byte\"));"
                    )
                    .unwrap();
                }
                TypeRef::Struct { .. } => {
                    writeln!(
                        out,
                        "{indent}let {name}_raw = {name}.map(|value| value.to_raw());"
                    )
                    .unwrap();
                }
                TypeRef::Callback { params: args } => {
                    render_callback_trampoline(out, args, indent);
                    writeln!(
                        out,
                        "{indent}let {name}_user_data = {name}\n{indent}    .map(|value| into_user_data(std::sync::Arc::from(value)))\n{indent}    .unwrap_or(std::ptr::null_mut());"
                    )
                    .unwrap();
                }
                _ => {}
            },
            _ => {}
        }
    }
}

/// Emits the `extern "C"` shim, the `user_data` boxing, and the release the
/// core calls once it drops the callback. All local to the enclosing function
/// so their names never collide.
fn render_callback_trampoline(out: &mut String, params: &[TypeRef], indent: &str) {
    let signature = params
        .iter()
        .map(|param| match param {
            TypeRef::Int { name } => rust_int_type(name),
            TypeRef::Alias { underlying, .. } => rust_public_type(underlying),
            TypeRef::Bool => "bool".to_string(),
            other => rust_public_type(other),
        })
        .collect::<Vec<_>>();
    let args: Vec<String> = (0..params.len())
        .map(|index| format!("arg{index}"))
        .collect();
    let mut decl: Vec<String> = args
        .iter()
        .zip(signature.iter())
        .map(|(name, ty)| format!("{name}: {ty}"))
        .collect();

    if callback_has_payload(params) {
        decl = params
            .iter()
            .enumerate()
            .map(|(i, ty)| format!("arg{i}: {}", callback_raw_type(ty)))
            .collect();
        decl.push("delivery: cnativeapi::native_event_delivery_t".into());
    }
    writeln!(
        out,
        "{indent}unsafe extern \"C\" fn trampoline({}{}user_data: *mut std::ffi::c_void) {{",
        decl.join(", "),
        if decl.is_empty() { "" } else { ", " }
    )
    .unwrap();
    if callback_has_payload(params) {
        writeln!(out, "{indent}    struct Delivery(cnativeapi::native_event_delivery_t, bool);\n{indent}    impl Drop for Delivery {{ fn drop(&mut self) {{ unsafe {{ cnativeapi::native_event_delivery_complete(self.0, self.1); }} }} }}\n{indent}    let mut delivery_guard = Delivery(delivery, false);\n{indent}    if !cnativeapi::native_event_delivery_is_active(delivery) {{ return; }}").unwrap();
    }
    writeln!(out, "{indent}    if user_data.is_null() {{").unwrap();
    writeln!(out, "{indent}        return;").unwrap();
    writeln!(out, "{indent}    }}").unwrap();
    if callback_has_payload(params) {
        for (ty, arg) in params.iter().zip(&args) {
            if matches!(
                ty,
                TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
            ) {
                writeln!(out, "{indent}    if {arg}.is_null() {{ return; }}").unwrap();
            }
        }
    }
    writeln!(
        out,
        "{indent}    let callback = &*(user_data as *const std::sync::Arc<dyn Fn({}) + Send + Sync>);",
        signature.join(", ")
    )
    .unwrap();
    let values = if callback_has_payload(params) {
        params
            .iter()
            .zip(&args)
            .map(|(ty, arg)| {
                let access = if matches!(
                    ty,
                    TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
                ) {
                    format!("(*{arg})")
                } else {
                    arg.clone()
                };
                owned_raw_expr(ty, &access)
            })
            .collect::<Vec<_>>()
    } else {
        args.clone()
    };
    if callback_has_payload(params) {
        writeln!(
            out,
            "{indent}    if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback({}))).is_ok() {{ delivery_guard.1 = true; }}",
            values.join(", ")
        )
        .unwrap();
    } else {
        writeln!(
            out,
            "{indent}    let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| callback({})));",
            values.join(", ")
        )
        .unwrap();
    }
    writeln!(out, "{indent}}}").unwrap();
    writeln!(
        out,
        "{indent}fn into_user_data(callback: std::sync::Arc<dyn Fn({}) + Send + Sync>) -> *mut std::ffi::c_void {{",
        signature.join(", ")
    )
    .unwrap();
    writeln!(
        out,
        "{indent}    Box::into_raw(Box::new(callback)) as *mut std::ffi::c_void"
    )
    .unwrap();
    writeln!(out, "{indent}}}").unwrap();
    writeln!(
        out,
        "{indent}unsafe extern \"C\" fn release(user_data: *mut std::ffi::c_void) {{"
    )
    .unwrap();
    writeln!(out, "{indent}    if !user_data.is_null() {{").unwrap();
    writeln!(
        out,
        "{indent}        let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {{"
    )
    .unwrap();
    writeln!(
        out,
        "{indent}            drop(Box::from_raw(user_data as *mut std::sync::Arc<dyn Fn({}) + Send + Sync>));",
        signature.join(", ")
    )
    .unwrap();
    writeln!(out, "{indent}        }}));").unwrap();
    writeln!(out, "{indent}    }}").unwrap();
    writeln!(out, "{indent}}}").unwrap();
}

/// The C argument list, assuming `render_param_bindings` ran first.
fn call_args(params: &[Param], receiver: Option<String>) -> String {
    let mut args: Vec<String> = receiver.into_iter().collect();
    for param in params {
        let name = rust_ident(&param.name.to_snake_case());
        match &param.ty {
            TypeRef::String | TypeRef::CString => args.push(format!("{name}_native.as_ptr()")),
            TypeRef::Object { shared: true, .. } => {
                args.push(format!("{name}.map_or(0, |value| value.as_raw())"))
            }
            TypeRef::Object { .. } => args.push(format!("{name}.as_raw()")),
            TypeRef::Struct { .. } => args.push(format!("{name}_raw.raw")),
            TypeRef::Enum { .. } => args.push(format!("{name}.to_raw()")),
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                args.push(format!(
                    "if {name}_raw.is_empty() {{ std::ptr::null() }} else {{ {name}_raw.as_ptr() }}"
                ));
                args.push(format!("{name}_raw.len()"));
            }
            TypeRef::Vector { .. } | TypeRef::Map { .. } => args.push(format!("{name}_native")),
            // A callback occupies two C parameters.
            TypeRef::Callback { .. } => {
                args.push("Some(trampoline)".to_string());
                args.push(format!("{name}_user_data"));
                args.push("Some(release)".to_string());
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => args.push(format!(
                    "{name}_native.as_ref().map_or(std::ptr::null(), |value| value.as_ptr())"
                )),
                TypeRef::Object { .. } => {
                    args.push(format!("{name}.map_or(0, |value| value.as_raw())"))
                }
                TypeRef::Struct { .. } => args.push(format!(
                    "{name}_raw.as_ref().map_or(std::ptr::null(), |value| &value.raw as *const _)"
                )),
                TypeRef::Callback { .. } => {
                    args.push(format!(
                        "if {name}_user_data.is_null() {{ None }} else {{ Some(trampoline) }}"
                    ));
                    args.push(format!("{name}_user_data"));
                    args.push("Some(release)".to_string());
                }
                _ => args.push(name),
            },
            _ => args.push(name),
        }
    }
    args.join(", ")
}

fn render_return(
    out: &mut String,
    ty: &TypeRef,
    ffi_fn: &str,
    args: &str,
    header: &Header,
    prefix: &str,
) {
    match ty {
        TypeRef::Void => {
            writeln!(out, "            {ffi_fn}({args});").unwrap();
        }
        TypeRef::Struct { name, .. } => {
            let owns_memory = header
                .structs
                .iter()
                .any(|item| item.name == *name && struct_has_owned_fields(item));
            if owns_memory {
                writeln!(out, "            let mut raw = {ffi_fn}({args});").unwrap();
                writeln!(out, "            let result = {name}::from_raw(&raw);").unwrap();
                writeln!(
                    out,
                    "            cnativeapi::{}(&mut raw);",
                    c_free_symbol(prefix, name)
                )
                .unwrap();
                writeln!(out, "            result").unwrap();
            } else {
                writeln!(out, "            let raw = {ffi_fn}({args});").unwrap();
                writeln!(out, "            {name}::from_raw(&raw)").unwrap();
            }
        }
        TypeRef::Enum { name, .. } => {
            writeln!(out, "            {name}::from_raw({ffi_fn}({args}))").unwrap();
        }
        TypeRef::String | TypeRef::CString => {
            writeln!(out, "            let ptr = {ffi_fn}({args});").unwrap();
            writeln!(out, "            if ptr.is_null() {{").unwrap();
            writeln!(out, "                return None;").unwrap();
            writeln!(out, "            }}").unwrap();
            writeln!(
                out,
                "            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();"
            )
            .unwrap();
            writeln!(out, "            cnativeapi::{STRING_FREE_FN}(ptr);").unwrap();
            writeln!(out, "            Some(value)").unwrap();
        }
        TypeRef::Object { name, .. } => {
            writeln!(out, "            {name}::from_raw({ffi_fn}({args}))").unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(out, "            let mut list = {ffi_fn}({args});").unwrap();
            writeln!(out, "            let mut items = Vec::new();").unwrap();
            writeln!(out, "            if !list.items.is_null() {{").unwrap();
            writeln!(
                out,
                "                for index in 0..list.count as isize {{"
            )
            .unwrap();
            writeln!(
                out,
                "                    let ptr = *list.items.offset(index);"
            )
            .unwrap();
            writeln!(
                out,
                "                    items.push(if ptr.is_null() {{ String::new() }} else {{ CStr::from_ptr(ptr).to_string_lossy().into_owned() }});"
            )
            .unwrap();
            writeln!(out, "                }}").unwrap();
            writeln!(out, "            }}").unwrap();
            writeln!(
                out,
                "            cnativeapi::{STRING_LIST_FREE_FN}(&mut list);"
            )
            .unwrap();
            writeln!(out, "            items").unwrap();
        }
        TypeRef::Vector { element } => {
            render_rust_list_return(out, element, prefix, ffi_fn, args);
        }
        TypeRef::Map { .. } => {
            writeln!(out, "            let mut raw = {ffi_fn}({args});").unwrap();
            writeln!(
                out,
                "            let mut entries = std::collections::HashMap::new();"
            )
            .unwrap();
            writeln!(
                out,
                "            if !raw.keys.is_null() && !raw.values.is_null() {{"
            )
            .unwrap();
            writeln!(out, "                for index in 0..raw.count as isize {{").unwrap();
            writeln!(
                out,
                "                    let key = *raw.keys.offset(index);"
            )
            .unwrap();
            writeln!(
                out,
                "                    let value = *raw.values.offset(index);"
            )
            .unwrap();
            writeln!(out, "                    if key.is_null() {{").unwrap();
            writeln!(out, "                        continue;").unwrap();
            writeln!(out, "                    }}").unwrap();
            writeln!(out, "                    entries.insert(").unwrap();
            writeln!(
                out,
                "                        CStr::from_ptr(key).to_string_lossy().into_owned(),"
            )
            .unwrap();
            writeln!(out, "                        if value.is_null() {{ String::new() }} else {{ CStr::from_ptr(value).to_string_lossy().into_owned() }},").unwrap();
            writeln!(out, "                    );").unwrap();
            writeln!(out, "                }}").unwrap();
            writeln!(out, "            }}").unwrap();
            writeln!(
                out,
                "            cnativeapi::{STRING_MAP_FREE_FN}(&mut raw);"
            )
            .unwrap();
            writeln!(out, "            entries").unwrap();
        }
        TypeRef::Optional { inner } => render_return(out, inner, ffi_fn, args, header, prefix),
        _ => {
            writeln!(out, "            {ffi_fn}({args})").unwrap();
        }
    }
}

fn render_rust_list_return(
    out: &mut String,
    element: &TypeRef,
    prefix: &str,
    ffi_fn: &str,
    args: &str,
) {
    if let TypeRef::Enum { name, .. } = element {
        writeln!(out, "            let mut list = {ffi_fn}({args});").unwrap();
        writeln!(out, "            let mut items = Vec::new();").unwrap();
        writeln!(out, "            if !list.values.is_null() {{").unwrap();
        writeln!(out, "                for index in 0..list.count as isize {{").unwrap();
        writeln!(
            out,
            "                    items.push({name}::from_raw(*list.values.offset(index)));"
        )
        .unwrap();
        writeln!(out, "                }}").unwrap();
        writeln!(out, "            }}").unwrap();
        writeln!(
            out,
            "            cnativeapi::{}(&mut list);",
            c_list_free_symbol(prefix, name)
        )
        .unwrap();
        writeln!(out, "            items").unwrap();
        return;
    }
    let name = match element {
        TypeRef::Object { name, .. } => name,
        _ => return,
    };
    let field = c_list_field(name);
    writeln!(out, "            let mut list = {ffi_fn}({args});").unwrap();
    writeln!(out, "            let mut items = Vec::new();").unwrap();
    writeln!(out, "            if !list.{field}.is_null() {{").unwrap();
    writeln!(
        out,
        "                for index in 0..list.count as isize {{"
    )
    .unwrap();
    writeln!(
        out,
        "                    if let Some(item) = {name}::from_raw(*list.{field}.offset(index)) {{"
    )
    .unwrap();
    writeln!(out, "                        items.push(item);").unwrap();
    writeln!(out, "                    }}").unwrap();
    writeln!(out, "                }}").unwrap();
    writeln!(out, "            }}").unwrap();
    writeln!(
        out,
        "            // Handles are now owned by `items`; drop just the array."
    )
    .unwrap();
    writeln!(
        out,
        "            cnativeapi::{}(&mut list);",
        c_list_release_symbol(prefix, name)
    )
    .unwrap();
    writeln!(out, "            items").unwrap();
}

fn callback_raw_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Optional { inner } => callback_raw_type(inner),
        TypeRef::String | TypeRef::CString => "*const std::os::raw::c_char".into(),
        TypeRef::Object { .. } => "u64".into(),
        TypeRef::Struct { .. } | TypeRef::Vector { .. } => {
            format!("*const cnativeapi::{}", c_field_type(ty, "native_"))
        }
        _ => rust_public_type(ty),
    }
}
fn owned_raw_expr(ty: &TypeRef, access: &str) -> String {
    match ty {
        TypeRef::Optional { inner } => owned_raw_expr(inner, access),
        TypeRef::Object { name, .. } => format!("{name}::from_raw(cnativeapi::native_handle_retain({access}))"),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Enum { .. }) => format!("if {access}.values.is_null() {{ Vec::new() }} else {{ (0..{access}.count as usize).map(|i| {}::from_raw(*{access}.values.add(i))).collect() }}", element.named_type().unwrap()),
        _ => raw_field_expr(ty, access),
    }
}

// ---------------------------------------------------------------------------
// Declarations
//
// Each helper builds one declaration line exactly as the renderer writes it,
// minus indentation and the trailing ` {` / `,` / `;`. The renderer and
// `reference` both call them, so the API reference cannot drift from the
// binding. Helpers for members return `(rust name, declaration)`.
// ---------------------------------------------------------------------------

fn alias_decl(alias: &Alias) -> String {
    format!(
        "pub type {} = {};",
        alias.name,
        rust_public_type(&alias.underlying)
    )
}

fn enum_decl(item: &Enum) -> String {
    format!("pub enum {}", item.name)
}

fn enum_variant_decl(item: &Enum, variant: &EnumVariant) -> (String, String) {
    let name = rust_enum_variant(&variant.name);
    (
        format!("{}::{name}", item.name),
        format!("{name} = {}", variant.value),
    )
}

fn struct_decl(item: &Struct) -> String {
    format!("pub struct {}", item.name)
}

fn struct_field_decl(field: &Field) -> (String, String) {
    let name = rust_ident(&field.name.to_snake_case());
    // A callback field is set by the caller, never read back; the wrapper
    // stores the closure and installs it in `to_raw`.
    let ty = if is_callback(&field.ty) {
        format!(
            "Option<std::sync::Arc<dyn Fn({}) + Send + Sync>>",
            callback_signature(&field.ty)
        )
    } else {
        rust_public_type(&field.ty)
    };
    let decl = format!("pub {name}: {ty}");
    (name, decl)
}

fn event_decl(group: &EventGroup) -> String {
    format!("pub enum {}", group.name)
}

/// One payload field of an event variant (common or variant-specific).
fn event_field_decl(field: &Field) -> (String, String) {
    let name = rust_ident(&field.name.to_snake_case());
    let decl = format!("{name}: {}", rust_event_field_type(&field.ty));
    (name, decl)
}

/// A variant of the event enum; it carries the group's common fields first.
fn event_variant_decl(group: &EventGroup, variant: &EventVariant) -> (String, String) {
    let name = variant.discriminant.to_upper_camel_case();
    let fields: Vec<String> = group
        .common
        .iter()
        .chain(variant.fields.iter())
        .map(|field| event_field_decl(field).1)
        .collect();
    let decl = if fields.is_empty() {
        name.clone()
    } else {
        format!("{name} {{ {} }}", fields.join(", "))
    };
    (format!("{}::{name}", group.name), decl)
}

/// `pub struct Window`: a handle wrapper for instance classes, a unit struct
/// (written with a trailing `;`) for singletons.
fn class_decl(class: &Class) -> String {
    format!("pub struct {}", class.name)
}

/// The `Deref` to the base class of a derived handle: the `impl` line and its
/// `Target`.
fn deref_decls(class: &Class, base: &str) -> (String, String) {
    (
        format!("impl std::ops::Deref for {}", class.name),
        format!("type Target = {base};"),
    )
}

fn constructor_decl(class: &Class, ctor: &Constructor) -> (String, String) {
    let name = rust_constructor_name(class, ctor);
    let decl = format!(
        "pub {}fn {name}({}) -> Option<Self>",
        pointer_safety(&ctor.params),
        rust_param_list(&ctor.params).join(", ")
    );
    (name, decl)
}

fn method_has_receiver(class: &Class, method: &Method) -> bool {
    class.is_instance() && !method.is_static
}

fn method_decl(class: &Class, method: &Method) -> (String, String) {
    let name = rust_method_name(class, method);
    let mut params: Vec<String> = Vec::new();
    if method_has_receiver(class, method) {
        params.push("&self".to_string());
    }
    params.extend(rust_param_list(&method.params));

    let rust_return = rust_public_type(&method.return_type);
    let safety = pointer_safety(&method.params);
    let decl = if rust_return == "()" {
        format!("pub {safety}fn {name}({})", params.join(", "))
    } else {
        format!(
            "pub {safety}fn {name}({}) -> {rust_return}",
            params.join(", ")
        )
    };
    (name, decl)
}

/// `add_listener` and `remove_listener` of a class emitting `group`.
fn listener_decls(class: &Class, group: &EventGroup) -> (String, String) {
    let receiver = if class.is_instance() { "&self, " } else { "" };
    (
        format!(
            "pub fn add_listener({receiver}callback: impl Fn(&{}) + Send + Sync + 'static) -> ListenerId",
            group.name
        ),
        format!("pub fn remove_listener({receiver}listener_id: ListenerId) -> bool"),
    )
}

/// Signatures this generator emits, keyed by `codegen_shared::symbols`.
///
/// Struct methods and struct constants (`Color::FromHex`, `Color::Black`) are
/// not generated for Rust, so their keys are absent.
pub fn reference(
    api: &Api,
    origins: &TypeOrigins,
    _prefix: &str,
) -> crate::reference::Reference {
    struct Emitter<'a> {
        origins: &'a TypeOrigins,
    }
    impl crate::reference::ReferenceEmitter for Emitter<'_> {
        fn alias(
            &mut self,
            header: &Header,
            alias: &Alias,
            _already_present: bool,
        ) -> Option<(String, String)> {
            (self.origins.get(&alias.name).map(String::as_str) == Some(header.stem.as_str()))
                .then(|| (alias.name.clone(), alias_decl(alias)))
        }
        fn enum_head(&mut self, item: &Enum) -> Option<(String, String)> {
            Some((item.name.clone(), enum_decl(item)))
        }
        fn enum_variant(&mut self, item: &Enum, variant: &EnumVariant) -> Option<(String, String)> {
            Some(enum_variant_decl(item, variant))
        }
        fn struct_head(&mut self, item: &Struct) -> Option<(String, String)> {
            Some((item.name.clone(), struct_decl(item)))
        }
        fn struct_field(&mut self, _item: &Struct, field: &Field) -> Option<(String, String)> {
            Some(struct_field_decl(field))
        }
        fn event_group_head(&mut self, group: &EventGroup) -> Option<(String, String)> {
            Some((group.name.clone(), event_decl(group)))
        }
        fn event_common_field(
            &mut self,
            _group: &EventGroup,
            field: &Field,
        ) -> Option<(String, String)> {
            Some(event_field_decl(field))
        }
        fn event_variant_head(
            &mut self,
            group: &EventGroup,
            variant: &EventVariant,
            _index: usize,
        ) -> Option<(String, String)> {
            Some(event_variant_decl(group, variant))
        }
        fn event_variant_field(
            &mut self,
            _group: &EventGroup,
            _variant: &EventVariant,
            field: &Field,
        ) -> Option<(String, String)> {
            Some(event_field_decl(field))
        }
        fn class_head(&mut self, class: &Class) -> Option<(String, String)> {
            let mut head = class_decl(class);
            if class.is_instance() {
                if let Some(base) = &class.base {
                    let (deref_impl, deref_target) = deref_decls(class, base);
                    head = format!("{head}\n{deref_impl}\n{deref_target}");
                }
            }
            Some((class.name.clone(), head))
        }
        fn constructor(&mut self, class: &Class, ctor: &Constructor) -> Option<(String, String)> {
            Some(constructor_decl(class, ctor))
        }
        fn class_method(&mut self, class: &Class, method: &Method) -> Option<(String, String)> {
            Some(method_decl(class, method))
        }
        fn listener(
            &mut self,
            class: &Class,
            group: Option<&EventGroup>,
        ) -> Option<(String, String)> {
            let group = group?;
            let (add, remove) = listener_decls(class, group);
            Some(("add_listener".to_string(), format!("{add}\n{remove}")))
        }
    }
    crate::reference::collect(api, &mut Emitter { origins })
}
