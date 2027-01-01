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
    rust_method_name, rust_public_type, struct_owns_memory, TypeOrigins, BYTES_FREE_FN,
    STRING_FREE_FN, STRING_LIST_FREE_FN, STRING_MAP_FREE_FN,
};
use codegen_shared::{emit, GeneratedFile};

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

/// Shared internal macros and FFI lifecycle helpers for all generated Rust modules.
pub fn generate_support(rust_out: &Path) -> GeneratedFile {
    let contents = r#"// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#![allow(dead_code)]

use std::ffi::{c_void, CStr};
use std::panic::{catch_unwind, AssertUnwindSafe};

pub(crate) struct DeliveryGuard(cnativeapi::native_event_delivery_t, bool);

impl DeliveryGuard {
    pub(crate) fn new(delivery: cnativeapi::native_event_delivery_t) -> Self {
        Self(delivery, false)
    }
    pub(crate) fn accept(&mut self) {
        self.1 = true;
    }
}

impl Drop for DeliveryGuard {
    fn drop(&mut self) {
        unsafe { cnativeapi::native_event_delivery_complete(self.0, self.1); }
    }
}

pub(crate) fn box_user_data<T>(value: T) -> *mut c_void {
    Box::into_raw(Box::new(value)) as *mut c_void
}

pub(crate) unsafe extern "C" fn release_user_data<T>(user_data: *mut c_void) {
    if !user_data.is_null() {
        let _ = catch_unwind(AssertUnwindSafe(|| {
            drop(Box::from_raw(user_data as *mut T));
        }));
    }
}

pub(crate) unsafe fn read_c_string(ptr: *const std::os::raw::c_char) -> Option<String> {
    if ptr.is_null() { None } else { Some(CStr::from_ptr(ptr).to_string_lossy().into_owned()) }
}

pub(crate) unsafe fn read_string_list(list: &cnativeapi::native_string_list_t) -> Vec<String> {
    if list.items.is_null() {
        return Vec::new();
    }
    (0..list.count as usize)
        .map(|i| {
            let ptr = *list.items.add(i);
            if ptr.is_null() { String::new() } else { CStr::from_ptr(ptr).to_string_lossy().into_owned() }
        })
        .collect()
}

pub(crate) unsafe fn read_string_map(map: &cnativeapi::native_string_map_t) -> std::collections::HashMap<String, String> {
    let mut entries = std::collections::HashMap::new();
    if map.keys.is_null() || map.values.is_null() || map.count <= 0 {
        return entries;
    }
    for i in 0..map.count as usize {
        let key = *map.keys.add(i);
        if key.is_null() {
            continue;
        }
        let value = *map.values.add(i);
        entries.insert(
            CStr::from_ptr(key).to_string_lossy().into_owned(),
            if value.is_null() { String::new() } else { CStr::from_ptr(value).to_string_lossy().into_owned() },
        );
    }
    entries
}

pub(crate) unsafe fn read_bytes(bytes: cnativeapi::native_bytes_t) -> Vec<u8> {
    if bytes.data.is_null() || bytes.length == 0 {
        Vec::new()
    } else {
        std::slice::from_raw_parts(bytes.data, bytes.length).to_vec()
    }
}

pub(crate) unsafe fn read_bytes_view(view: cnativeapi::native_bytes_view_t) -> Vec<u8> {
    if view.data.is_null() || view.length == 0 {
        Vec::new()
    } else {
        std::slice::from_raw_parts(view.data, view.length).to_vec()
    }
}

pub(crate) fn bytes_view(slice: &[u8]) -> cnativeapi::native_bytes_view_t {
    cnativeapi::native_bytes_view_t {
        data: if slice.is_empty() { std::ptr::null() } else { slice.as_ptr() },
        length: slice.len(),
    }
}

macro_rules! define_enum {
    ($name:ident, $c_ty:ty, $fallback:ident, $($variant:ident => $c_const:ident = $val:expr),* $(,)?) => {
        #[repr(i32)]
        #[derive(Debug, Copy, Clone, PartialEq, Eq)]
        pub enum $name { $($variant = $val),* }
        impl $name {
            pub(crate) fn from_raw(raw: $c_ty) -> Self {
                match raw { $(cnativeapi::$c_const => Self::$variant,)* _ => Self::$fallback }
            }
            pub(crate) fn to_raw(self) -> $c_ty { self as $c_ty }
        }
    };
}

macro_rules! define_handle {
    ($name:ident, $ref_name:ident, $c_ty:ty, $free_fn:ident $(, base = $base:ident)? $(, native_object = $native_obj:ident)?) => {
        #[derive(Debug)]
        #[repr(transparent)]
        pub struct $name { handle: $c_ty }
        impl $name {
            /// Adopts a handle returned by the C API.
            ///
            /// # Safety
            /// `handle` must be a live handle that is not owned elsewhere.
            pub unsafe fn from_raw(handle: $c_ty) -> Option<Self> {
                (handle != 0).then_some(Self { handle })
            }
            /// Borrows the underlying C handle.
            pub fn as_raw(&self) -> $c_ty { self.handle }
            $(
                /// Platform-specific native object behind this handle.
                pub fn native_object(&self) -> *mut std::ffi::c_void {
                    unsafe { cnativeapi::$native_obj(self.handle) }
                }
            )?
        }
        $(
            impl std::ops::Deref for $name {
                type Target = $base;
                fn deref(&self) -> &$base { unsafe { &*(self as *const $name as *const $base) } }
            }
            impl AsRef<$base> for $name { fn as_ref(&self) -> &$base { self } }
        )?
        impl Drop for $name {
            fn drop(&mut self) {
                if self.handle != 0 { unsafe { cnativeapi::$free_fn(self.handle) }; }
            }
        }
        #[derive(Debug, Clone, Copy, PartialEq, Eq)]
        pub struct $ref_name($c_ty);
        impl $ref_name {
            pub(crate) fn from_raw(handle: $c_ty) -> Self { Self(handle) }
            pub fn as_raw(&self) -> $c_ty { self.0 }
            pub fn with<R>(&self, f: impl FnOnce(&$name) -> R) -> R {
                let borrowed = std::mem::ManuallyDrop::new($name { handle: self.0 });
                f(&borrowed)
            }
        }
    };
}
"#;
    GeneratedFile {
        path: rust_out.join("support.rs"),
        contents: contents.to_string(),
    }
}

/// The crate's module list. `lib.rs` stays hand-written — it also holds the
/// crate's error type — and pulls this in with `include!("modules.rs");`.
pub fn generate_modules(api: &Api, origins: &TypeOrigins, rust_out: &Path) -> GeneratedFile {
    let mut out = String::new();
    emit!(out, "// AUTO-GENERATED. DO NOT EDIT.");
    emit!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    );
    emit!(out);
    emit!(
        out,
        "// Pulled into lib.rs with `include!(\"modules.rs\");`."
    );
    emit!(out);
    emit!(out, "#[macro_use]\npub(crate) mod support;\n");
    let mut modules: Vec<(&str, Vec<String>)> = api
        .headers
        .iter()
        .map(|header| (header.stem.as_str(), reexports(header, origins)))
        .collect();
    modules.sort_unstable_by_key(|(stem, _)| *stem);

    for (stem, _) in &modules {
        emit!(out, "pub mod {stem};");
    }
    emit!(out);
    emit!(
        out,
        "// Flat re-exports, so `use nativeapi::Display;` works alongside"
    );
    emit!(out, "// `use nativeapi::display::Display;`.");
    for (stem, names) in &modules {
        if names.is_empty() {
            continue;
        }
        emit!(out, "pub use {stem}::{{{}}};", names.join(", "));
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
    emit!(out, "// AUTO-GENERATED. DO NOT EDIT.");
    emit!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    );
    emit!(out, "#![allow(dead_code)]");
    emit!(out, "#![allow(unused_imports)]");
    emit!(out);
    emit!(out, "use cnativeapi;");
    emit!(out, "use std::ffi::{{CStr, CString}};");
    emit!(out);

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
        emit!(out);
    }

    if header.classes.iter().any(|class| class.event.is_some()) {
        emit!(out, "/// Identifies one registered event listener.");
        emit!(out, "pub type ListenerId = cnativeapi::native_listener_id_t;");
        emit!(out);
    }

    for alias in &header.aliases {
        if origins.get(&alias.name).map(String::as_str) != Some(header.stem.as_str()) {
            continue;
        }
        emit!(out, "{}", alias_decl(alias));
        emit!(out);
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
            render_rust_handle_macro(&mut out, class, prefix);
        } else {
            emit!(out, "{};\n", class_decl(class));
        }

        let mut impl_body = String::new();
        for ctor in &class.constructors {
            render_rust_constructor(&mut impl_body, class, ctor, prefix);
        }
        for method in &class.methods {
            render_rust_method(&mut impl_body, api, class, method, prefix);
        }
        render_rust_listener(&mut impl_body, api, class, prefix);
        if !impl_body.is_empty() {
            emit!(out, "impl {} {{\n{impl_body}}}\n", class.name);
        }
    }

    out
}

fn write_use(out: &mut String, module: &str, names: &[String]) {
    if module.is_empty() || names.is_empty() {
        return;
    }
    if names.len() == 1 {
        emit!(out, "use crate::{module}::{};", names[0]);
    } else {
        emit!(out, "use crate::{module}::{{{}}};", names.join(", "));
    }
}

// ---------------------------------------------------------------------------
// Enums and structs
// ---------------------------------------------------------------------------

fn render_rust_enum(out: &mut String, item: &codegen_shared::ir::Enum, prefix: &str) {
    let c_ty = format!("cnativeapi::{}", c_type_name(prefix, &item.name));
    let fallback = item
        .variants
        .first()
        .map(|variant| rust_enum_variant(&variant.name))
        .unwrap_or_else(|| "Unknown".to_string());
    let entries: Vec<String> = item
        .variants
        .iter()
        .map(|v| {
            format!(
                "{} => {} = {}",
                rust_enum_variant(&v.name),
                c_enum_variant_const(prefix, item, &v.name),
                v.value
            )
        })
        .collect();
    emit!(out, "define_enum!({}, {c_ty}, {fallback}, {});\n", item.name, entries.join(", "));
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
        emit!(out, "#[derive({})]", names.join(", "));
    }
    emit!(out, "{} {{", struct_decl(item));
    for field in &item.fields {
        emit!(out, "    {},", struct_field_decl(field).1);
    }
    emit!(out, "}}");
    emit!(out);

    let ffi_struct = format!("cnativeapi::{}", c_type_name(prefix, &item.name));
    emit!(out, "impl {} {{", item.name);
    emit!(out, "    pub(crate) unsafe fn from_raw(raw: &{ffi_struct}) -> Self {{");
    emit!(out, "        Self {{");
    for field in &item.fields {
        let name = rust_ident(&field.name.to_snake_case());
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                emit!(out, "            {name}: if raw.{raw}.is_null() {{ None }} else {{ Some(CStr::from_ptr(raw.{raw}).to_string_lossy().into_owned()) }},");
            }
            TypeRef::Bytes => {
                emit!(out, "            {name}: crate::support::read_bytes(raw.{raw}),");
            }
            TypeRef::Enum {
                name: enum_name, ..
            } => {
                emit!(out, "            {name}: {enum_name}::from_raw(raw.{raw}),");
            }
            TypeRef::Struct {
                name: struct_name, ..
            } => {
                emit!(out, "            {name}: {struct_name}::from_raw(&raw.{raw}),");
            }
            TypeRef::Optional { .. }
            | TypeRef::Object { .. }
            | TypeRef::Vector { .. }
            | TypeRef::Map { .. } => {
                emit!(out, "            {name}: {},", owned_raw_expr(&field.ty, &format!("raw.{raw}")));
            }
            TypeRef::Callback { .. } => {
                emit!(out, "            {name}: None,");
            }
            _ => {
                emit!(out, "            {name}: raw.{raw},");
            }
        }
    }
    emit!(out, "        }}");
    emit!(out, "    }}");
    emit!(out);

    // The reverse direction: needed wherever a struct crosses as a parameter.
    emit!(out, "    pub(crate) fn to_raw(&self) -> RawOf{} {{", item.name);
    emit!(out, "        let mut raw = {ffi_struct}::default();");
    let mut owned = Vec::new();
    for field in &item.fields {
        let name = rust_ident(&field.name.to_snake_case());
        let raw = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String | TypeRef::CString => {
                emit!(out, "        let {raw}_owned = self.{name}.as_deref().map(|value| CString::new(value).unwrap_or_default());");
                emit!(out, "        raw.{raw} = {raw}_owned.as_ref().map_or(std::ptr::null_mut(), |value| value.as_ptr() as *mut _);");
                owned.push(format!("{raw}_owned"));
            }
            TypeRef::Bytes => {
                emit!(out, "        let mut {raw}_owned = self.{name}.clone();");
                emit!(out, "        raw.{raw} = cnativeapi::native_bytes_t {{ data: if {raw}_owned.is_empty() {{ std::ptr::null_mut() }} else {{ {raw}_owned.as_mut_ptr() }}, length: {raw}_owned.len() }};");
                owned.push(format!("{raw}_owned"));
            }
            TypeRef::Enum { .. } => {
                emit!(out, "        raw.{raw} = self.{name}.to_raw();");
            }
            TypeRef::Struct { .. } => {
                emit!(out, "        let {raw}_nested = self.{name}.to_raw();");
                emit!(out, "        raw.{raw} = {raw}_nested.raw;");
                owned.push(format!("{raw}_nested"));
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                emit!(out, "        let {raw}_owned = self.{name}.as_deref().map(|v| CString::new(v).expect(\"interior NUL\"));\n        raw.{raw} = {raw}_owned.as_ref().map_or(std::ptr::null_mut(), |v| v.as_ptr() as *mut _);");
                owned.push(format!("{raw}_owned"));
            }
            TypeRef::Object { .. } => {
                emit!(out, "        raw.{raw} = self.{name}.as_ref().map_or(0, |v| v.as_raw());");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "        let {raw}_owned: Vec<CString> = self.{name}.iter().map(|v| CString::new(v.as_str()).expect(\"interior NUL\")).collect();\n        let mut {raw}_items: Vec<*mut std::os::raw::c_char> = {raw}_owned.iter().map(|v| v.as_ptr() as *mut _).collect();\n        raw.{raw} = cnativeapi::native_string_list_t {{ items: {raw}_items.as_mut_ptr(), count: {raw}_items.len() as _ }};");
                owned.push(format!("{raw}_owned"));
                owned.push(format!("{raw}_items"));
            }
            TypeRef::Map { .. } => {
                emit!(out, "        let mut {raw}_keys_owned: Vec<CString> = Vec::with_capacity(self.{name}.len());");
                emit!(out, "        let mut {raw}_values_owned: Vec<CString> = Vec::with_capacity(self.{name}.len());");
                emit!(out, "        for (key, value) in &self.{name} {{");
                emit!(out, "            {raw}_keys_owned.push(CString::new(key.as_str()).expect(\"interior NUL\"));");
                emit!(out, "            {raw}_values_owned.push(CString::new(value.as_str()).expect(\"interior NUL\"));");
                emit!(out, "        }}");
                emit!(out, "        let mut {raw}_keys: Vec<*mut std::os::raw::c_char> = {raw}_keys_owned.iter().map(|v| v.as_ptr() as *mut _).collect();");
                emit!(out, "        let mut {raw}_values: Vec<*mut std::os::raw::c_char> = {raw}_values_owned.iter().map(|v| v.as_ptr() as *mut _).collect();");
                emit!(out, "        raw.{raw} = cnativeapi::native_string_map_t {{ keys: if {raw}_keys.is_empty() {{ std::ptr::null_mut() }} else {{ {raw}_keys.as_mut_ptr() }}, values: if {raw}_values.is_empty() {{ std::ptr::null_mut() }} else {{ {raw}_values.as_mut_ptr() }}, count: {raw}_keys.len() as std::os::raw::c_long }};");
                owned.push(format!("{raw}_keys_owned"));
                owned.push(format!("{raw}_values_owned"));
                owned.push(format!("{raw}_keys"));
                owned.push(format!("{raw}_values"));
            }
            TypeRef::Callback { params } => {
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = codegen_shared::naming::c_release_user_data_param(&field.name);
                emit!(out, "        if let Some(callback) = &self.{name} {{");
                render_callback_trampoline(out, params, "            ");
                emit!(
                    out,
                    "            raw.{raw} = Some(trampoline);\n            raw.{user_data} = crate::support::box_user_data(callback.clone());\n            raw.{release} = Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn({}) + Send + Sync>>);",
                    params.iter().map(rust_cb_sig_param).collect::<Vec<_>>().join(", ")
                );
                emit!(out, "        }}");
            }
            _ => {
                emit!(out, "        raw.{raw} = self.{name};");
            }
        }
    }
    emit!(out, "        RawOf{} {{ raw, _owned: ({}) }}", item.name, {
        let mut parts = owned.clone();
        if parts.len() == 1 {
            parts.push(String::new());
            parts[1] = "()".to_string();
        }
        parts.join(", ")
    });
    emit!(out, "    }}");
    emit!(out, "}}");
    emit!(out);

    // Anything the raw struct points at has to outlive the call, so `to_raw`
    // hands back the backing storage alongside the struct instead of dangling.
    emit!(
        out,
        "/// `{}` in its C form, keeping any borrowed buffers alive.",
        item.name
    );
    emit!(out, "pub(crate) struct RawOf{} {{", item.name);
    emit!(out, "    pub(crate) raw: {ffi_struct},");
    emit!(out, "    _owned: ({}),", owned_tuple_type(item));
    emit!(out, "}}");
    emit!(out);
}

fn owned_tuple_type(item: &Struct) -> String {
    let mut parts: Vec<String> = Vec::new();
    for field in &item.fields {
        match &field.ty {
            TypeRef::String | TypeRef::CString => parts.push("Option<CString>".to_string()),
            TypeRef::Bytes => parts.push("Vec<u8>".to_string()),
            TypeRef::Struct { name, .. } => parts.push(format!("RawOf{name}")),
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                parts.push("Option<CString>".into())
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                parts.push("Vec<CString>".into());
                parts.push("Vec<*mut std::os::raw::c_char>".into());
            }
            TypeRef::Map { .. } => {
                parts.push("Vec<CString>".into());
                parts.push("Vec<CString>".into());
                parts.push("Vec<*mut std::os::raw::c_char>".into());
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

    #[test]
    fn string_map_fields_marshal_in_structs_and_events() {
        let string_map = || TypeRef::Map {
            key: Box::new(TypeRef::String),
            value: Box::new(TypeRef::String),
        };
        let options = Struct {
            name: "HttpRequestOptions".into(),
            qualified_name: "nativeapi::HttpRequestOptions".into(),
            fields: vec![Field { name: "headers".into(), ty: string_map() }],
            methods: vec![],
            constants: vec![],
        };
        let event = EventGroup {
            name: "HttpClientEvent".into(),
            qualified_name: "nativeapi::HttpClientEvent".into(),
            common: vec![],
            variants: vec![EventVariant {
                name: "HttpClientResponseEvent".into(),
                qualified_name: "nativeapi::HttpClientResponseEvent".into(),
                discriminant: "Response".into(),
                fields: vec![Field { name: "headers".into(), ty: string_map() }],
            }],
        };
        let header = Header {
            path: "http_client.h".into(),
            stem: "http_client".into(),
            namespace: "nativeapi".into(),
            enums: vec![],
            structs: vec![options],
            classes: vec![],
            aliases: vec![],
            events: vec![event],
        };
        let api = Api { headers: vec![header], diagnostics: vec![], docs: Default::default() };
        let origins = codegen_shared::naming::type_origins(&api);
        let text = render_rust_wrapper(&api, &api.headers[0], &origins, "native_");
        let support = generate_support(Path::new(".")).contents;

        assert!(support.contains("pub(crate) unsafe fn read_string_map(map: &cnativeapi::native_string_map_t) -> std::collections::HashMap<String, String>"));
        assert!(!support.contains("free_string_map"));
        assert!(text.contains("headers: crate::support::read_string_map(&raw.headers),"));
        assert!(!text.contains("headers: raw.headers,"));
        assert!(text.contains("raw.headers = cnativeapi::native_string_map_t {"));
        assert!(!text.contains("raw.headers = self.headers;"));
        assert!(text.contains("_owned: (Vec<CString>, Vec<CString>, Vec<*mut std::os::raw::c_char>, Vec<*mut std::os::raw::c_char>),"));
        assert!(text.contains("headers: crate::support::read_string_map(&raw.data.response.headers)"));
        assert!(!text.contains("headers: raw.data.response.headers"));
    }
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_rust_event(out: &mut String, group: &EventGroup, prefix: &str) {
    emit!(out, "/// One `{}`, in its concrete form.", group.name);
    emit!(out, "#[derive(Debug, Clone, PartialEq)]");
    emit!(out, "{} {{", event_decl(group));
    for variant in &group.variants {
        emit!(out, "    {},", event_variant_decl(group, variant).1);
    }
    emit!(out, "}}");
    emit!(out);

    let raw_ty = format!("cnativeapi::{}", c_type_name(prefix, &group.name));
    emit!(out, "impl {} {{", group.name);
    emit!(out, "    pub(crate) unsafe fn from_raw(raw: &{raw_ty}) -> Option<Self> {{");
    emit!(out, "        Some(match raw.type_ {{");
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
        emit!(out, "            cnativeapi::{} => {constructor},", c_event_variant(prefix, &group.name, &variant.discriminant));
    }
    emit!(out, "            _ => return None,");
    emit!(out, "        }})");
    emit!(out, "    }}");
    emit!(out, "}}");
    emit!(out);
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
        TypeRef::Bytes => format!("crate::support::read_bytes({access})"),
        // Borrowed: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => format!(
            "if {access}.items.is_null() {{ Vec::new() }} else {{ (0..{access}.count as usize).map(|index| {{ let ptr = *{access}.items.add(index); if ptr.is_null() {{ String::new() }} else {{ CStr::from_ptr(ptr).to_string_lossy().into_owned() }} }}).collect() }}"
        ),
        // Borrowed: the C side frees the map when the callback returns.
        TypeRef::Map { .. } => format!("crate::support::read_string_map(&{access})"),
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

    emit!(out, "    /// Registers `callback` for every `{}` this `{}` emits.", group.name, class.name);
    emit!(out, "    {add_decl} {{");
    emit!(out, "        unsafe extern \"C\" fn trampoline(event: *const {raw_ty}, user_data: *mut std::ffi::c_void) {{");
    emit!(out, "            if event.is_null() || user_data.is_null() {{ return; }}");
    emit!(out, "            let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {{");
    emit!(out, "                let cb = &*(user_data as *const Box<dyn Fn(&{0}) + Send + Sync>); if let Some(ev) = {0}::from_raw(&*event) {{ cb(&ev); }}", group.name);
    emit!(out, "            }}));");
    emit!(out, "        }}");
    emit!(out, "        let user_data = crate::support::box_user_data::<Box<dyn Fn(&{}) + Send + Sync>>(Box::new(callback));", group.name);
    emit!(out, "        unsafe {{ cnativeapi::{}({self_arg}Some(trampoline), user_data, Some(crate::support::release_user_data::<Box<dyn Fn(&{}) + Send + Sync>>)) }}", c_add_listener_symbol(prefix, &class.name), group.name);
    emit!(out, "    }}\n");
    emit!(out, "    /// Unregisters a listener. Returns false if unknown.");
    emit!(out, "    {remove_decl} {{ unsafe {{ cnativeapi::{}({self_arg}listener_id) }} }}\n", c_remove_listener_symbol(prefix, &class.name));
}

// ---------------------------------------------------------------------------
// Handles
// ---------------------------------------------------------------------------

fn render_rust_handle_macro(out: &mut String, class: &Class, prefix: &str) {
    let name = &class.name;
    let c_ty = format!("cnativeapi::{}", c_type_name(prefix, name));
    let free = c_free_symbol(prefix, name);
    let mut extras = String::new();
    if let Some(base) = &class.base {
        write!(extras, ", base = {base}").unwrap();
    }
    if class.native_object {
        write!(extras, ", native_object = {}", c_native_object_symbol(prefix, name)).unwrap();
    }
    emit!(out, "define_handle!({name}, {name}Ref, {c_ty}, {free}{extras});\n");
}

// ---------------------------------------------------------------------------
// Calls
// ---------------------------------------------------------------------------

fn render_rust_constructor(out: &mut String, class: &Class, ctor: &Constructor, prefix: &str) {
    emit!(
        out,
        "    /// Creates a new `{}`; returns `None` if the native side failed.",
        class.name
    );
    render_pointer_safety(out, &ctor.params);
    emit!(out, "    {} {{", constructor_decl(class, ctor).1);
    render_param_bindings(out, &ctor.params, "        ");
    emit!(out, "        unsafe {{");
    emit!(out, "            Self::from_raw(cnativeapi::{}({}))", c_constructor_symbol(prefix, class, ctor), call_args(&ctor.params, None));
    emit!(out, "        }}");
    emit!(out, "    }}");
    emit!(out);
}

fn render_rust_method(
    out: &mut String,
    api: &Api,
    class: &Class,
    method: &Method,
    prefix: &str,
) {
    let instance = method_has_receiver(class, method);
    render_pointer_safety(out, &method.params);
    emit!(out, "    {} {{", method_decl(class, method).1);

    if let Some(g) = codegen_shared::naming::clipboard_guard(class, method) {
        let data_has_nul = "data.text.as_ref().is_some_and(|s| s.contains('\\0')) || data.html.as_ref().is_some_and(|s| s.contains('\\0')) || data.rtf.as_ref().is_some_and(|s| s.contains('\\0')) || data.file_paths.iter().any(|s| s.contains('\\0'))";
        let (cond, is_async) = match g {
            codegen_shared::naming::ClipboardGuard::Data { is_async } => (data_has_nul.to_string(), is_async),
            codegen_shared::naming::ClipboardGuard::Single { param, is_async } => (format!("{param}.contains('\\0')"), is_async),
            codegen_shared::naming::ClipboardGuard::FilePaths => ("file_paths.iter().any(|s| s.contains('\\0'))".into(), false),
            codegen_shared::naming::ClipboardGuard::FormatBase64 => ("format.contains('\\0') || base64_data.contains('\\0')".into(), false),
        };
        let ret = if is_async { "callback(false); return;" } else { "return false;" };
        emit!(out, "        if {cond} {{ {ret} }}");
    } else if let Some(guard) = codegen_shared::naming::string_nul_guard(class, method) {
        let param = rust_ident(&method.params[0].name.to_snake_case());
        let ret = match guard {
            codegen_shared::naming::StringNulGuard::ReturnFalse => "false",
            codegen_shared::naming::StringNulGuard::ReturnUnknownFilePathKind => {
                "FilePathKind::Unknown"
            }
        };
        emit!(out, "        if {param}.contains('\\0') {{ return {ret}; }}");
    }
    render_param_bindings(out, &method.params, "        ");
    emit!(out, "        unsafe {{");

    let receiver = instance.then(|| "self.handle".to_string());
    let args = call_args(&method.params, receiver);
    let symbol = c_method_symbol(prefix, class, method);
    let ffi_fn = format!("cnativeapi::{symbol}");

    render_return(out, api, &method.return_type, &ffi_fn, &args, prefix);

    emit!(out, "        }}");
    emit!(out, "    }}");
    emit!(out);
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
    emit!(out, "    ///");
    emit!(out, "    /// # Safety");
    emit!(
        out,
        "    /// Raw pointers must reference valid platform objects of the expected type."
    );
    emit!(
        out,
        "    /// The caller must uphold the native API's thread and lifetime requirements,"
    );
    emit!(
        out,
        "    /// including keeping objects alive while the returned wrapper uses them."
    );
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
        TypeRef::Bytes => "&[u8]".to_string(),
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
                emit!(out, "{indent}let {name}_native = CString::new({name}).expect(\"string argument contains interior nul byte\");");
            }
            TypeRef::Struct { .. } => {
                emit!(out, "{indent}let {name}_raw = {name}.to_raw();");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                emit!(out, "{indent}let {name}_owned: Vec<_> = {name}.iter().map(|value| value.to_raw()).collect();");
                emit!(out, "{indent}let {name}_raw: Vec<_> = {name}_owned.iter().map(|value| value.raw).collect();");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "{indent}let {name}_owned: Vec<CString> = {name}\n{indent}    .iter()\n{indent}    .map(|value| CString::new(value.as_str()).unwrap_or_default())\n{indent}    .collect();");
                emit!(out, "{indent}let mut {name}_ptrs: Vec<*mut std::os::raw::c_char> =\n{indent}    {name}_owned.iter().map(|value| value.as_ptr() as *mut _).collect();");
                emit!(
                    out,
                    "{indent}let {name}_native = cnativeapi::native_string_list_t {{\n{indent}    items: {name}_ptrs.as_mut_ptr(),\n{indent}    count: {name}_ptrs.len() as std::os::raw::c_long,\n{indent}}};"
                );
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}let {name}_keys: Vec<CString> = {name}.keys().map(|value| CString::new(value.as_str()).unwrap_or_default()).collect();");
                emit!(out, "{indent}let {name}_values: Vec<CString> = {name}.values().map(|value| CString::new(value.as_str()).unwrap_or_default()).collect();");
                emit!(out, "{indent}let mut {name}_key_ptrs: Vec<*mut std::os::raw::c_char> = {name}_keys.iter().map(|value| value.as_ptr() as *mut _).collect();");
                emit!(out, "{indent}let mut {name}_value_ptrs: Vec<*mut std::os::raw::c_char> = {name}_values.iter().map(|value| value.as_ptr() as *mut _).collect();");
                emit!(
                    out,
                    "{indent}let {name}_native = cnativeapi::native_string_map_t {{\n{indent}    keys: {name}_key_ptrs.as_mut_ptr(),\n{indent}    values: {name}_value_ptrs.as_mut_ptr(),\n{indent}    count: {name}_key_ptrs.len() as std::os::raw::c_long,\n{indent}}};"
                );
            }
            TypeRef::Callback { params: args } => {
                render_callback_trampoline(out, args, indent);
                let sig = args.iter().map(rust_cb_sig_param).collect::<Vec<_>>().join(", ");
                emit!(out, "{indent}let {name}_user_data = crate::support::box_user_data::<std::sync::Arc<dyn Fn({sig}) + Send + Sync>>(std::sync::Arc::new({name}));");
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::String | TypeRef::CString => {
                    emit!(out, "{indent}let {name}_native = {name}.map(|value| CString::new(value).expect(\"string argument contains interior nul byte\"));");
                }
                TypeRef::Struct { .. } => {
                    emit!(out, "{indent}let {name}_raw = {name}.map(|value| value.to_raw());");
                }
                TypeRef::Callback { params: args } => {
                    render_callback_trampoline(out, args, indent);
                    let sig = args.iter().map(rust_cb_sig_param).collect::<Vec<_>>().join(", ");
                    emit!(
                        out,
                        "{indent}let {name}_user_data = {name}.map(|v| crate::support::box_user_data::<std::sync::Arc<dyn Fn({sig}) + Send + Sync>>(std::sync::Arc::from(v))).unwrap_or(std::ptr::null_mut());"
                    );
                }
                _ => {}
            },
            _ => {}
        }
    }
}

fn rust_cb_sig_param(param: &TypeRef) -> String {
    match param {
        TypeRef::Int { name } => rust_int_type(name),
        TypeRef::Alias { underlying, .. } => rust_public_type(underlying),
        TypeRef::Bool => "bool".to_string(),
        other => rust_public_type(other),
    }
}

/// Emits the `extern "C"` trampoline shim local to the enclosing function.
fn render_callback_trampoline(out: &mut String, params: &[TypeRef], indent: &str) {
    let signature: Vec<String> = params.iter().map(rust_cb_sig_param).collect();
    let args: Vec<String> = (0..params.len()).map(|i| format!("arg{i}")).collect();
    let mut decl: Vec<String> = if callback_has_payload(params) {
        let mut d: Vec<String> = params
            .iter()
            .enumerate()
            .map(|(i, ty)| format!("arg{i}: {}", callback_raw_type(ty)))
            .collect();
        d.push("delivery: cnativeapi::native_event_delivery_t".into());
        d
    } else {
        args.iter().zip(&signature).map(|(n, ty)| format!("{n}: {ty}")).collect()
    };
    decl.push("user_data: *mut std::ffi::c_void".into());

    emit!(out, "{indent}unsafe extern \"C\" fn trampoline({}) {{", decl.join(", "));
    if callback_has_payload(params) {
        emit!(out, "{indent}    let mut _guard = crate::support::DeliveryGuard::new(delivery);");
        emit!(out, "{indent}    if !cnativeapi::native_event_delivery_is_active(delivery) {{ return; }}");
    }
    emit!(out, "{indent}    if user_data.is_null() {{ return; }}");
    if callback_has_payload(params) {
        for (ty, arg) in params.iter().zip(&args) {
            if matches!(ty, TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }) {
                emit!(out, "{indent}    if {arg}.is_null() {{ return; }}");
            }
        }
    }
    emit!(out, "{indent}    let cb = &*(user_data as *const std::sync::Arc<dyn Fn({}) + Send + Sync>);", signature.join(", "));
    let values: Vec<String> = if callback_has_payload(params) {
        params.iter().zip(&args).map(|(ty, arg)| {
            let access = if matches!(ty, TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }) {
                format!("(*{arg})")
            } else {
                arg.clone()
            };
            owned_raw_expr(ty, &access)
        }).collect()
    } else {
        args.clone()
    };
    if callback_has_payload(params) {
        emit!(out, "{indent}    if std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb({}))).is_ok() {{ _guard.accept(); }}", values.join(", "));
    } else {
        emit!(out, "{indent}    let _ = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| cb({})));", values.join(", "));
    }
    emit!(out, "{indent}}}");
}

/// The C argument list, assuming `render_param_bindings` ran first.
fn call_args(params: &[Param], receiver: Option<String>) -> String {
    let mut args: Vec<String> = receiver.into_iter().collect();
    for param in params {
        let name = rust_ident(&param.name.to_snake_case());
        match &param.ty {
            TypeRef::String | TypeRef::CString => args.push(format!("{name}_native.as_ptr()")),
            TypeRef::Bytes => args.push(format!("crate::support::bytes_view({name})")),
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
            // A callback occupies three C parameters.
            TypeRef::Callback { params: cb_params } => {
                let sig = cb_params.iter().map(rust_cb_sig_param).collect::<Vec<_>>().join(", ");
                args.push("Some(trampoline)".to_string());
                args.push(format!("{name}_user_data"));
                args.push(format!("Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn({sig}) + Send + Sync>>)"));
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
                TypeRef::Callback { params: cb_params } => {
                    let sig = cb_params.iter().map(rust_cb_sig_param).collect::<Vec<_>>().join(", ");
                    args.push(format!(
                        "if {name}_user_data.is_null() {{ None }} else {{ Some(trampoline) }}"
                    ));
                    args.push(format!("{name}_user_data"));
                    args.push(format!("Some(crate::support::release_user_data::<std::sync::Arc<dyn Fn({sig}) + Send + Sync>>)"));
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
    api: &Api,
    ty: &TypeRef,
    ffi_fn: &str,
    args: &str,
    prefix: &str,
) {
    match ty {
        TypeRef::Void => {
            emit!(out, "            {ffi_fn}({args});");
        }
        TypeRef::Struct { name, .. } => {
            if struct_owns_memory(api, name) {
                emit!(out, "            let mut raw = {ffi_fn}({args});");
                emit!(out, "            let result = {name}::from_raw(&raw);");
                emit!(out, "            cnativeapi::{}(&mut raw);", c_free_symbol(prefix, name));
                emit!(out, "            result");
            } else {
                emit!(out, "            let raw = {ffi_fn}({args});");
                emit!(out, "            {name}::from_raw(&raw)");
            }
        }
        TypeRef::Enum { name, .. } => {
            emit!(out, "            {name}::from_raw({ffi_fn}({args}))");
        }
        TypeRef::String | TypeRef::CString => {
            emit!(out, "            let ptr = {ffi_fn}({args});");
            emit!(out, "            if ptr.is_null() {{");
            emit!(out, "                return None;");
            emit!(out, "            }}");
            emit!(out, "            let value = CStr::from_ptr(ptr).to_string_lossy().into_owned();");
            emit!(out, "            cnativeapi::{STRING_FREE_FN}(ptr);");
            emit!(out, "            Some(value)");
        }
        TypeRef::Bytes => {
            emit!(out, "            let raw = {ffi_fn}({args});");
            emit!(out, "            let value = crate::support::read_bytes(raw);");
            emit!(out, "            cnativeapi::{BYTES_FREE_FN}(raw);");
            emit!(out, "            value");
        }
        TypeRef::Object { name, .. } => {
            emit!(out, "            {name}::from_raw({ffi_fn}({args}))");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            emit!(out, "            let mut list = {ffi_fn}({args});");
            emit!(out, "            let mut items = Vec::new();");
            emit!(out, "            if !list.items.is_null() {{");
            emit!(out, "                for index in 0..list.count as isize {{");
            emit!(out, "                    let ptr = *list.items.offset(index);");
            emit!(out, "                    items.push(if ptr.is_null() {{ String::new() }} else {{ CStr::from_ptr(ptr).to_string_lossy().into_owned() }});");
            emit!(out, "                }}");
            emit!(out, "            }}");
            emit!(out, "            cnativeapi::{STRING_LIST_FREE_FN}(&mut list);");
            emit!(out, "            items");
        }
        TypeRef::Vector { element } => {
            render_rust_list_return(out, element, prefix, ffi_fn, args);
        }
        TypeRef::Map { .. } => {
            emit!(out, "            let mut raw = {ffi_fn}({args});");
            emit!(out, "            let mut entries = std::collections::HashMap::new();");
            emit!(out, "            if !raw.keys.is_null() && !raw.values.is_null() {{");
            emit!(out, "                for index in 0..raw.count as isize {{");
            emit!(out, "                    let key = *raw.keys.offset(index);");
            emit!(out, "                    let value = *raw.values.offset(index);");
            emit!(out, "                    if key.is_null() {{");
            emit!(out, "                        continue;");
            emit!(out, "                    }}");
            emit!(out, "                    entries.insert(");
            emit!(out, "                        CStr::from_ptr(key).to_string_lossy().into_owned(),");
            emit!(out, "                        if value.is_null() {{ String::new() }} else {{ CStr::from_ptr(value).to_string_lossy().into_owned() }},");
            emit!(out, "                    );");
            emit!(out, "                }}");
            emit!(out, "            }}");
            emit!(out, "            cnativeapi::{STRING_MAP_FREE_FN}(&mut raw);");
            emit!(out, "            entries");
        }
        TypeRef::Optional { inner } => render_return(out, api, inner, ffi_fn, args, prefix),
        _ => {
            emit!(out, "            {ffi_fn}({args})");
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
        emit!(out, "            let mut list = {ffi_fn}({args});");
        emit!(out, "            let mut items = Vec::new();");
        emit!(out, "            if !list.values.is_null() {{");
        emit!(out, "                for index in 0..list.count as isize {{");
        emit!(out, "                    items.push({name}::from_raw(*list.values.offset(index)));");
        emit!(out, "                }}");
        emit!(out, "            }}");
        emit!(out, "            cnativeapi::{}(&mut list);", c_list_free_symbol(prefix, name));
        emit!(out, "            items");
        return;
    }
    let name = match element {
        TypeRef::Object { name, .. } => name,
        _ => return,
    };
    let field = c_list_field(name);
    emit!(out, "            let mut list = {ffi_fn}({args});");
    emit!(out, "            let mut items = Vec::new();");
    emit!(out, "            if !list.{field}.is_null() {{");
    emit!(out, "                for index in 0..list.count as isize {{");
    emit!(out, "                    if let Some(item) = {name}::from_raw(*list.{field}.offset(index)) {{");
    emit!(out, "                        items.push(item);");
    emit!(out, "                    }}");
    emit!(out, "                }}");
    emit!(out, "            }}");
    emit!(
        out,
        "            // Handles are now owned by `items`; drop just the array."
    );
    emit!(out, "            cnativeapi::{}(&mut list);", c_list_release_symbol(prefix, name));
    emit!(out, "            items");
}

fn callback_raw_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Optional { inner } => callback_raw_type(inner),
        TypeRef::String | TypeRef::CString => "*const std::os::raw::c_char".into(),
        TypeRef::Bytes => "cnativeapi::native_bytes_view_t".into(),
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
        TypeRef::Bytes => format!("crate::support::read_bytes_view({access})"),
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
