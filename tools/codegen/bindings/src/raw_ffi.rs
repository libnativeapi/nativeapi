//! Unified direct-IR raw C ABI emitters for Rust (`cnativeapi/src/bindings.rs`)
//! and Dart (`cnativeapi/lib/src/bindings_generated.dart`), replacing external
//! `bindgen` and `ffigen` runs.

use std::collections::{BTreeMap, BTreeSet};
use std::path::Path;

use heck::ToSnakeCase;

use codegen_shared::ir::{Api, EventGroup, Param, Struct, TypeRef};
use codegen_shared::naming::{
    c_add_listener_symbol, c_callback_type_name, c_constructor_symbol, c_enum_variant,
    c_event_callback_type, c_event_type_enum, c_event_variant, c_event_variant_field,
    c_free_symbol, c_invalid_handle_macro, c_list_field, c_list_free_symbol,
    c_list_release_symbol, c_list_type_name, c_method_symbol, c_native_object_symbol,
    c_release_user_data_param, c_remove_listener_symbol, c_self_param, c_struct_constant,
    c_struct_method_symbol, c_type_name, c_user_data_param, callback_has_payload,
    collect_callbacks, ctor_member_name, emitted_group, header_enum_lists, is_callback,
    listed_classes, struct_vector_element, TypeOrigins, BYTES_FREE_FN, BYTES_TYPE, BYTES_VIEW_TYPE,
    LISTENER_ID_TYPE, RELEASE_USER_DATA_TYPE, STRING_FREE_FN, STRING_LIST_FREE_FN,
    STRING_LIST_TYPE, STRING_MAP_FREE_FN, STRING_MAP_TYPE,
};
use codegen_shared::{emit, GeneratedFile};

#[derive(Clone)]
enum RawTy {
    Void,
    Bool,
    Int(String),
    Float(String),
    Size,
    U8,
    U64,
    CharPtr { mutable: bool },
    CharPtrPtr,
    VoidPtr,
    Named(String),
    Handle(String),
    Alias(String),
    Enum { c_name: String, signed: bool },
    Ptr { inner: Box<RawTy>, mutable: bool },
}

struct RawParam {
    name: String,
    ty: RawTy,
}

struct RawFn {
    symbol: String,
    params: Vec<RawParam>,
    ret: RawTy,
}

struct RawStruct {
    name: String,
    fields: Vec<(String, RawTy)>,
    is_union: bool,
    has_union_field: bool,
}

enum RawDecl {
    Alias { name: String, target: RawTy },
    Handle { name: String, invalid_const: String },
    Enum { name: String, variants: Vec<(String, i64)> },
    Callback { name: String, params: Vec<(String, RawTy)> },
    Struct(RawStruct),
}

struct RawSurface {
    decls: Vec<RawDecl>,
    statics: Vec<(String, String)>,
    fns: Vec<RawFn>,
}

fn c_ty(
    ty: &TypeRef,
    prefix: &str,
    signed_enums: &BTreeSet<String>,
    as_param: bool,
) -> RawTy {
    match ty {
        TypeRef::Void => RawTy::Void,
        TypeRef::Bool => RawTy::Bool,
        TypeRef::Int { name } => RawTy::Int(name.clone()),
        TypeRef::Float { name } => RawTy::Float(name.clone()),
        TypeRef::String => RawTy::CharPtr { mutable: !as_param },
        TypeRef::CString => RawTy::CharPtr { mutable: false },
        TypeRef::Bytes => RawTy::Named(if as_param { BYTES_VIEW_TYPE } else { BYTES_TYPE }.into()),
        TypeRef::Alias { name, .. } => RawTy::Alias(c_type_name(prefix, name)),
        TypeRef::Object { name, .. } => RawTy::Handle(c_type_name(prefix, name)),
        TypeRef::Enum { name, .. } => RawTy::Enum {
            c_name: c_type_name(prefix, name),
            signed: signed_enums.contains(name),
        },
        TypeRef::Struct { name, .. } => RawTy::Named(c_type_name(prefix, name)),
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Object { name, .. } | TypeRef::Enum { name, .. } => {
                RawTy::Named(c_list_type_name(prefix, name))
            }
            TypeRef::String => RawTy::Named(STRING_LIST_TYPE.into()),
            other => c_ty(other, prefix, signed_enums, as_param),
        },
        TypeRef::Map { .. } => RawTy::Named(STRING_MAP_TYPE.into()),
        TypeRef::Optional { inner } => {
            if as_param {
                if let TypeRef::Struct { name, .. } = inner.as_ref() {
                    return RawTy::Ptr {
                        inner: Box::new(RawTy::Named(c_type_name(prefix, name))),
                        mutable: false,
                    };
                }
            }
            c_ty(inner, prefix, signed_enums, as_param)
        }
        TypeRef::Callback { .. } | TypeRef::RawPointer | TypeRef::Unsupported { .. } => {
            RawTy::VoidPtr
        }
    }
}

fn ptr_ty(inner: RawTy, mutable: bool) -> RawTy {
    RawTy::Ptr {
        inner: Box::new(inner),
        mutable,
    }
}

fn expand_params(
    params: &[Param],
    prefix: &str,
    owner: &str,
    member: &str,
    signed_enums: &BTreeSet<String>,
) -> Vec<RawParam> {
    let mut out = Vec::new();
    for p in params {
        let name = p.name.to_snake_case();
        if is_callback(&p.ty) {
            out.push(RawParam { name, ty: RawTy::Named(c_callback_type_name(prefix, owner, member)) });
            out.push(RawParam { name: c_user_data_param(&p.name), ty: RawTy::VoidPtr });
            out.push(RawParam {
                name: c_release_user_data_param(&p.name),
                ty: RawTy::Named(RELEASE_USER_DATA_TYPE.into()),
            });
        } else if let Some(struct_name) = struct_vector_element(&p.ty) {
            out.push(RawParam {
                name: name.clone(),
                ty: ptr_ty(RawTy::Named(c_type_name(prefix, struct_name)), false),
            });
            out.push(RawParam { name: format!("{name}_count"), ty: RawTy::Size });
        } else {
            out.push(RawParam { name, ty: c_ty(&p.ty, prefix, signed_enums, true) });
        }
    }
    out
}

fn collect_surface(api: &Api, origins: &TypeOrigins, prefix: &str) -> RawSurface {
    let listed = listed_classes(api);
    let signed_enums: BTreeSet<String> = api
        .headers
        .iter()
        .flat_map(|h| h.enums.iter())
        .filter(|e| e.variants.iter().any(|v| v.value < 0))
        .map(|e| e.name.clone())
        .collect();

    let delivery_ty = format!("{prefix}event_delivery_t");
    let mut decls = Vec::new();
    let mut statics = Vec::new();
    let mut fns = Vec::new();
    let mut seen_types = BTreeSet::new();
    let mut seen_fns = BTreeSet::new();

    let mut push_fn = |symbol: String, params: Vec<RawParam>, ret: RawTy| {
        if seen_fns.insert(symbol.clone()) {
            fns.push(RawFn { symbol, params, ret });
        }
    };

    // common_c.h + string_utils_c.h
    decls.push(RawDecl::Handle {
        name: LISTENER_ID_TYPE.into(),
        invalid_const: format!("{}INVALID_LISTENER_ID", prefix.to_uppercase()),
    });
    decls.push(RawDecl::Callback {
        name: RELEASE_USER_DATA_TYPE.into(),
        params: vec![("user_data".into(), RawTy::VoidPtr)],
    });
    decls.push(RawDecl::Alias { name: delivery_ty.clone(), target: RawTy::U64 });
    decls.push(RawDecl::Struct(RawStruct {
        name: BYTES_VIEW_TYPE.into(),
        fields: vec![
            ("data".into(), ptr_ty(RawTy::U8, false)),
            ("length".into(), RawTy::Size),
        ],
        is_union: false,
        has_union_field: false,
    }));
    decls.push(RawDecl::Struct(RawStruct {
        name: BYTES_TYPE.into(),
        fields: vec![
            ("data".into(), ptr_ty(RawTy::U8, true)),
            ("length".into(), RawTy::Size),
        ],
        is_union: false,
        has_union_field: false,
    }));
    decls.push(RawDecl::Struct(RawStruct {
        name: STRING_LIST_TYPE.into(),
        fields: vec![
            ("items".into(), RawTy::CharPtrPtr),
            ("count".into(), RawTy::Int("long".into())),
        ],
        is_union: false,
        has_union_field: false,
    }));
    decls.push(RawDecl::Struct(RawStruct {
        name: STRING_MAP_TYPE.into(),
        fields: vec![
            ("keys".into(), RawTy::CharPtrPtr),
            ("values".into(), RawTy::CharPtrPtr),
            ("count".into(), RawTy::Int("long".into())),
        ],
        is_union: false,
        has_union_field: false,
    }));

    let rp = |name: &str, ty: RawTy| RawParam { name: name.into(), ty };
    let delivery = RawTy::Alias(delivery_ty.clone());
    push_fn(format!("{prefix}handle_retain"), vec![rp("handle", RawTy::U64)], RawTy::U64);
    push_fn(format!("{prefix}event_delivery_is_active"), vec![rp("delivery", delivery.clone())], RawTy::Bool);
    push_fn(
        format!("{prefix}event_delivery_complete"),
        vec![rp("delivery", delivery.clone()), rp("accept", RawTy::Bool)],
        RawTy::Bool,
    );
    push_fn(format!("{prefix}handle_finalize"), vec![rp("handle", RawTy::VoidPtr)], RawTy::Void);
    push_fn(format!("{prefix}handle_finalize_u64"), vec![rp("handle", RawTy::U64)], RawTy::Void);
    push_fn(format!("{prefix}handle_box"), vec![rp("handle", RawTy::U64)], RawTy::VoidPtr);
    push_fn(format!("{prefix}handle_box_free"), vec![rp("boxed_handle", RawTy::VoidPtr)], RawTy::Void);
    push_fn(format!("{prefix}handle_finalize_box"), vec![rp("boxed_handle", RawTy::VoidPtr)], RawTy::Void);
    push_fn(format!("{prefix}user_data_revoke"), vec![rp("user_data", RawTy::VoidPtr)], RawTy::Void);
    push_fn(BYTES_FREE_FN.into(), vec![rp("bytes", RawTy::Named(BYTES_TYPE.into()))], RawTy::Void);
    push_fn(STRING_FREE_FN.into(), vec![rp("str", RawTy::CharPtr { mutable: true })], RawTy::Void);
    push_fn(
        STRING_LIST_FREE_FN.into(),
        vec![rp("list", ptr_ty(RawTy::Named(STRING_LIST_TYPE.into()), true))],
        RawTy::Void,
    );
    push_fn(
        STRING_MAP_FREE_FN.into(),
        vec![rp("map", ptr_ty(RawTy::Named(STRING_MAP_TYPE.into()), true))],
        RawTy::Void,
    );

    for header in &api.headers {
        let enum_lists = header_enum_lists(header);

        for alias in &header.aliases {
            if origins.get(&alias.name).map(String::as_str) != Some(header.stem.as_str()) {
                continue;
            }
            let name = c_type_name(prefix, &alias.name);
            if seen_types.insert(name.clone()) {
                decls.push(RawDecl::Alias {
                    name,
                    target: c_ty(&alias.underlying, prefix, &signed_enums, false),
                });
            }
        }

        for item in &header.enums {
            let name = c_type_name(prefix, &item.name);
            let signed = signed_enums.contains(&item.name);
            if seen_types.insert(name.clone()) {
                decls.push(RawDecl::Enum {
                    name: name.clone(),
                    variants: item
                        .variants
                        .iter()
                        .map(|v| (c_enum_variant(prefix, item, &v.name), v.value))
                        .collect(),
                });
            }
            if enum_lists.contains(&item.name) {
                let list = c_list_type_name(prefix, &item.name);
                if seen_types.insert(list.clone()) {
                    decls.push(RawDecl::Struct(RawStruct {
                        name: list.clone(),
                        fields: vec![
                            ("values".into(), ptr_ty(RawTy::Enum { c_name: name, signed }, true)),
                            ("count".into(), RawTy::Int("long".into())),
                        ],
                        is_union: false,
                        has_union_field: false,
                    }));
                }
                push_fn(
                    c_list_free_symbol(prefix, &item.name),
                    vec![rp("list", ptr_ty(RawTy::Named(list), true))],
                    RawTy::Void,
                );
            }
        }

        for cb in collect_callbacks(header, prefix) {
            if !seen_types.insert(cb.name.clone()) {
                continue;
            }
            let has_payload = callback_has_payload(&cb.params);
            let mut params: Vec<(String, RawTy)> = cb
                .params
                .iter()
                .enumerate()
                .map(|(i, ty)| {
                    let raw = if has_payload
                        && matches!(
                            ty,
                            TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
                        ) {
                        ptr_ty(c_ty(ty, prefix, &signed_enums, false), false)
                    } else {
                        c_ty(ty, prefix, &signed_enums, true)
                    };
                    (format!("arg{i}"), raw)
                })
                .collect();
            if has_payload {
                params.push(("delivery".into(), delivery.clone()));
            }
            params.push(("user_data".into(), RawTy::VoidPtr));
            decls.push(RawDecl::Callback { name: cb.name, params });
        }

        for item in &header.structs {
            collect_struct(
                item,
                prefix,
                &signed_enums,
                &mut seen_types,
                &mut decls,
                &mut statics,
                &mut push_fn,
            );
        }

        for class in header.classes.iter().filter(|c| c.is_instance()) {
            let handle = c_type_name(prefix, &class.name);
            if seen_types.insert(handle.clone()) {
                decls.push(RawDecl::Handle {
                    name: handle.clone(),
                    invalid_const: c_invalid_handle_macro(prefix, &class.name),
                });
            }
            if listed.contains(&class.name) {
                let list = c_list_type_name(prefix, &class.name);
                if seen_types.insert(list.clone()) {
                    decls.push(RawDecl::Struct(RawStruct {
                        name: list,
                        fields: vec![
                            (c_list_field(&class.name), ptr_ty(RawTy::Handle(handle), true)),
                            ("count".into(), RawTy::Int("long".into())),
                        ],
                        is_union: false,
                        has_union_field: false,
                    }));
                }
            }
        }

        for group in &header.events {
            collect_event(group, prefix, &delivery, &signed_enums, &mut seen_types, &mut decls);
        }

        for class in &header.classes {
            let handle = c_type_name(prefix, &class.name);
            let self_name = c_self_param(class);
            for ctor in &class.constructors {
                push_fn(
                    c_constructor_symbol(prefix, class, ctor),
                    expand_params(&ctor.params, prefix, &class.name, &ctor_member_name(class, ctor), &signed_enums),
                    RawTy::Handle(handle.clone()),
                );
            }
            for method in &class.methods {
                let mut params = Vec::new();
                if class.is_instance() && !method.is_static {
                    params.push(rp(&self_name, RawTy::Handle(handle.clone())));
                }
                params.extend(expand_params(&method.params, prefix, &class.name, &method.name, &signed_enums));
                push_fn(
                    c_method_symbol(prefix, class, method),
                    params,
                    c_ty(&method.return_type, prefix, &signed_enums, false),
                );
            }
            if class.is_instance() {
                if class.native_object {
                    push_fn(
                        c_native_object_symbol(prefix, &class.name),
                        vec![rp(&self_name, RawTy::Handle(handle.clone()))],
                        RawTy::VoidPtr,
                    );
                }
                push_fn(
                    c_free_symbol(prefix, &class.name),
                    vec![rp(&self_name, RawTy::Handle(handle.clone()))],
                    RawTy::Void,
                );
                if listed.contains(&class.name) {
                    let lp = ptr_ty(RawTy::Named(c_list_type_name(prefix, &class.name)), true);
                    push_fn(c_list_free_symbol(prefix, &class.name), vec![rp("list", lp.clone())], RawTy::Void);
                    push_fn(c_list_release_symbol(prefix, &class.name), vec![rp("list", lp)], RawTy::Void);
                }
            }
            if let Some(group) = emitted_group(api, class) {
                let cb = c_event_callback_type(prefix, &group.name);
                let recv = || class.is_instance().then(|| rp(&self_name, RawTy::Handle(handle.clone())));
                let add_sym = c_add_listener_symbol(prefix, &class.name);
                let mut p_sync: Vec<_> = recv().into_iter().collect();
                p_sync.extend([
                    rp("callback", RawTy::Named(cb.clone())),
                    rp("user_data", RawTy::VoidPtr),
                    rp("release_user_data", RawTy::Named(RELEASE_USER_DATA_TYPE.into())),
                ]);
                push_fn(add_sym.clone(), p_sync, RawTy::Alias(LISTENER_ID_TYPE.into()));
                let mut p_async: Vec<_> = recv().into_iter().collect();
                p_async.extend([
                    rp("callback", RawTy::Named(format!("{cb}_async"))),
                    rp("user_data", RawTy::VoidPtr),
                    rp("release_user_data", RawTy::Named(RELEASE_USER_DATA_TYPE.into())),
                ]);
                push_fn(format!("{add_sym}_async"), p_async, RawTy::Alias(LISTENER_ID_TYPE.into()));
                let mut p_rem: Vec<_> = recv().into_iter().collect();
                p_rem.push(rp("listener_id", RawTy::Alias(LISTENER_ID_TYPE.into())));
                push_fn(c_remove_listener_symbol(prefix, &class.name), p_rem, RawTy::Bool);
            }
        }
    }

    RawSurface { decls, statics, fns }
}

fn collect_struct(
    item: &Struct,
    prefix: &str,
    signed_enums: &BTreeSet<String>,
    seen_types: &mut BTreeSet<String>,
    decls: &mut Vec<RawDecl>,
    statics: &mut Vec<(String, String)>,
    push_fn: &mut impl FnMut(String, Vec<RawParam>, RawTy),
) {
    let c_name = c_type_name(prefix, &item.name);
    if seen_types.insert(c_name.clone()) {
        let mut fields = Vec::new();
        for f in &item.fields {
            let fname = f.name.to_snake_case();
            if is_callback(&f.ty) {
                fields.push((fname, RawTy::Named(c_callback_type_name(prefix, &item.name, &f.name))));
                fields.push((c_user_data_param(&f.name), RawTy::VoidPtr));
                fields.push((c_release_user_data_param(&f.name), RawTy::Named(RELEASE_USER_DATA_TYPE.into())));
            } else {
                fields.push((fname, c_ty(&f.ty, prefix, signed_enums, false)));
            }
        }
        decls.push(RawDecl::Struct(RawStruct {
            name: c_name.clone(),
            fields,
            is_union: false,
            has_union_field: false,
        }));
    }
    for constant in &item.constants {
        statics.push((c_struct_constant(prefix, &item.name, constant), c_name.clone()));
    }
    for method in &item.methods {
        let mut params = Vec::new();
        if !method.is_static {
            params.push(RawParam { name: item.name.to_snake_case(), ty: RawTy::Named(c_name.clone()) });
        }
        params.extend(expand_params(&method.params, prefix, &item.name, &method.name, signed_enums));
        push_fn(
            c_struct_method_symbol(prefix, item, method),
            params,
            c_ty(&method.return_type, prefix, signed_enums, false),
        );
    }
    push_fn(
        c_free_symbol(prefix, &item.name),
        vec![RawParam { name: "value".into(), ty: ptr_ty(RawTy::Named(c_name), true) }],
        RawTy::Void,
    );
}

fn collect_event(
    group: &EventGroup,
    prefix: &str,
    delivery: &RawTy,
    signed_enums: &BTreeSet<String>,
    seen_types: &mut BTreeSet<String>,
    decls: &mut Vec<RawDecl>,
) {
    let type_enum = c_event_type_enum(prefix, &group.name);
    if seen_types.insert(type_enum.clone()) {
        decls.push(RawDecl::Enum {
            name: type_enum.clone(),
            variants: group
                .variants
                .iter()
                .enumerate()
                .map(|(i, v)| (c_event_variant(prefix, &group.name, &v.discriminant), i as i64))
                .collect(),
        });
    }
    let c_name = c_type_name(prefix, &group.name);
    let stem = c_name.trim_end_matches("_t");
    let payloads: Vec<_> = group.variants.iter().filter(|v| !v.fields.is_empty()).collect();
    if seen_types.insert(c_name.clone()) {
        let union_name = format!("{stem}_data_t");
        let mut fields = vec![("type".into(), RawTy::Enum { c_name: type_enum, signed: false })];
        for f in &group.common {
            fields.push((f.name.to_snake_case(), c_ty(&f.ty, prefix, signed_enums, false)));
        }
        if !payloads.is_empty() {
            fields.push(("data".into(), RawTy::Named(union_name.clone())));
        }
        decls.push(RawDecl::Struct(RawStruct {
            name: c_name.clone(),
            fields,
            is_union: false,
            has_union_field: !payloads.is_empty(),
        }));
        if !payloads.is_empty() {
            let mut ufields = Vec::new();
            let mut vstructs = Vec::new();
            for v in &payloads {
                let field = c_event_variant_field(&v.discriminant);
                let vname = format!("{stem}_{field}_t");
                ufields.push((field, RawTy::Named(vname.clone())));
                vstructs.push(RawStruct {
                    name: vname,
                    fields: v
                        .fields
                        .iter()
                        .map(|f| (f.name.to_snake_case(), c_ty(&f.ty, prefix, signed_enums, false)))
                        .collect(),
                    is_union: false,
                    has_union_field: false,
                });
            }
            decls.push(RawDecl::Struct(RawStruct {
                name: union_name,
                fields: ufields,
                is_union: true,
                has_union_field: false,
            }));
            for vs in vstructs {
                decls.push(RawDecl::Struct(vs));
            }
        }
    }
    let cb = c_event_callback_type(prefix, &group.name);
    if seen_types.insert(cb.clone()) {
        let ev_ptr = ptr_ty(RawTy::Named(c_name), false);
        decls.push(RawDecl::Callback {
            name: cb.clone(),
            params: vec![("event".into(), ev_ptr.clone()), ("user_data".into(), RawTy::VoidPtr)],
        });
        decls.push(RawDecl::Callback {
            name: format!("{cb}_async"),
            params: vec![
                ("event".into(), ev_ptr),
                ("delivery".into(), delivery.clone()),
                ("user_data".into(), RawTy::VoidPtr),
            ],
        });
    }
}

// ---------------------------------------------------------------------------
// Rust renderer (bindings/rust/cnativeapi/src/bindings.rs)
// ---------------------------------------------------------------------------

const RUST_KW: &[&str] = &[
    "as", "break", "const", "continue", "crate", "else", "enum", "extern", "false", "fn", "for",
    "if", "impl", "in", "let", "loop", "match", "mod", "move", "mut", "pub", "ref", "return",
    "self", "Self", "static", "struct", "super", "trait", "true", "type", "unsafe", "use", "where",
    "while", "async", "await", "dyn", "abstract", "become", "box", "do", "final", "macro",
    "override", "priv", "typeof", "unsized", "virtual", "yield", "try",
];

fn rs_ident(name: &str) -> String {
    if RUST_KW.contains(&name) { format!("{name}_") } else { name.into() }
}

fn rs_ty(ty: &RawTy) -> String {
    match ty {
        RawTy::Void => "()".into(),
        RawTy::Bool => "bool".into(),
        RawTy::Size => "usize".into(),
        RawTy::U8 => "u8".into(),
        RawTy::U64 => "u64".into(),
        RawTy::Int(s) => match s.as_str() {
            "char" => "c_char",
            "signed char" => "c_schar",
            "unsigned char" => "c_uchar",
            "short" => "c_short",
            "unsigned short" => "c_ushort",
            "int" => "c_int",
            "unsigned int" => "c_uint",
            "long" => "c_long",
            "unsigned long" => "c_ulong",
            "long long" => "c_longlong",
            "unsigned long long" => "c_ulonglong",
            _ => "c_int",
        }
        .into(),
        RawTy::Float(s) => if s == "float" { "f32" } else { "f64" }.into(),
        RawTy::CharPtr { mutable: true } => "*mut c_char".into(),
        RawTy::CharPtr { mutable: false } => "*const c_char".into(),
        RawTy::CharPtrPtr => "*mut *mut c_char".into(),
        RawTy::VoidPtr => "*mut c_void".into(),
        RawTy::Named(n) | RawTy::Handle(n) | RawTy::Alias(n) => n.clone(),
        RawTy::Enum { c_name, .. } => c_name.clone(),
        RawTy::Ptr { inner, mutable } => {
            format!("*{} {}", if *mutable { "mut" } else { "const" }, rs_ty(inner))
        }
    }
}

pub fn generate_rust(api: &Api, origins: &TypeOrigins, cnativeapi_src: &Path, prefix: &str) -> GeneratedFile {
    let surface = collect_surface(api, origins, prefix);
    let mut out = String::from(concat!(
        "// AUTO-GENERATED. DO NOT EDIT.\n",
        "// Any manual changes WILL BE LOST when this file is regenerated.\n\n",
        "#![allow(non_upper_case_globals, non_camel_case_types, non_snake_case, dead_code, unused_imports)]\n\n",
        "use std::os::raw::{c_char, c_int, c_long, c_longlong, c_schar, c_short, c_uchar, c_uint, c_ulong, c_ulonglong, c_ushort, c_void};\n\n",
        "macro_rules! zero_default {\n    ($($t:ty),* $(,)?) => {\n        $(impl Default for $t { fn default() -> Self { unsafe { std::mem::zeroed() } } })*\n    };\n}\n\n",
    ));
    let mut defaults = Vec::new();

    for decl in &surface.decls {
        match decl {
            RawDecl::Alias { name, target } => emit!(out, "pub type {name} = {};", rs_ty(target)),
            RawDecl::Handle { name, .. } => emit!(out, "pub type {name} = u64;"),
            RawDecl::Enum { name, variants, .. } => {
                emit!(out, "pub type {name} = c_int;");
                for (v, val) in variants {
                    emit!(out, "pub const {v}: {name} = {val};");
                }
            }
            RawDecl::Callback { name, params } => {
                let ps: Vec<String> = params.iter().map(|(n, t)| format!("{}: {}", rs_ident(n), rs_ty(t))).collect();
                emit!(out, "pub type {name} = Option<unsafe extern \"C\" fn({})>;", ps.join(", "));
            }
            RawDecl::Struct(st) => {
                let kw = if st.is_union { "union" } else { "struct" };
                let derive = if st.is_union || st.has_union_field { "Copy, Clone" } else { "Debug, Copy, Clone" };
                let fields: Vec<String> = st.fields.iter().map(|(n, t)| format!("pub {}: {}", rs_ident(n), rs_ty(t))).collect();
                emit!(out, "#[repr(C)] #[derive({derive})] pub {kw} {} {{ {} }}", st.name, fields.join(", "));
                defaults.push(st.name.clone());
            }
        }
    }

    emit!(out, "\nzero_default!({});\n\nunsafe extern \"C\" {{", defaults.join(", "));
    for (sym, ty) in &surface.statics {
        emit!(out, "    pub static {sym}: {ty};");
    }
    for f in &surface.fns {
        let ps: Vec<String> = f.params.iter().map(|p| format!("{}: {}", rs_ident(&p.name), rs_ty(&p.ty))).collect();
        let ret = if matches!(f.ret, RawTy::Void) { String::new() } else { format!(" -> {}", rs_ty(&f.ret)) };
        emit!(out, "    pub fn {}({}){ret};", f.symbol, ps.join(", "));
    }
    emit!(out, "}}");

    GeneratedFile { path: cnativeapi_src.join("bindings.rs"), contents: out }
}

// ---------------------------------------------------------------------------
// Dart renderer (bindings/dart/cnativeapi/lib/src/bindings_generated.dart)
// ---------------------------------------------------------------------------

const DART_KW: &[&str] = &[
    "assert", "break", "case", "catch", "class", "const", "continue", "default", "do", "else",
    "enum", "extends", "false", "final", "finally", "for", "if", "in", "is", "new", "null",
    "rethrow", "return", "super", "switch", "this", "throw", "true", "try", "var", "void",
    "while", "with",
];

fn dart_ident(name: &str) -> String {
    if DART_KW.contains(&name) { format!("{name}_") } else { name.into() }
}

/// Returns `(ffi_native_type, dart_raw_type, needs_struct_annot)`.
fn dart_ty(ty: &RawTy, private_structs: &BTreeMap<String, String>) -> (String, String, bool) {
    match ty {
        RawTy::Void => ("Void".into(), "void".into(), false),
        RawTy::Bool => ("Bool".into(), "bool".into(), true),
        RawTy::Size => ("Size".into(), "int".into(), true),
        RawTy::U8 => ("Uint8".into(), "int".into(), true),
        RawTy::U64 => ("Uint64".into(), "int".into(), true),
        RawTy::Int(s) => (
            match s.as_str() {
                "char" => "Char",
                "signed char" => "SignedChar",
                "unsigned char" => "UnsignedChar",
                "short" => "Short",
                "unsigned short" => "UnsignedShort",
                "int" => "Int",
                "unsigned int" => "UnsignedInt",
                "long" => "Long",
                "unsigned long" => "UnsignedLong",
                "long long" => "LongLong",
                "unsigned long long" => "UnsignedLongLong",
                _ => "Int",
            }
            .into(),
            "int".into(),
            true,
        ),
        RawTy::Float(s) => (if s == "float" { "Float" } else { "Double" }.into(), "double".into(), true),
        RawTy::CharPtr { .. } => ("Pointer<Char>".into(), "Pointer<Char>".into(), false),
        RawTy::CharPtrPtr => ("Pointer<Pointer<Char>>".into(), "Pointer<Pointer<Char>>".into(), false),
        RawTy::VoidPtr => ("Pointer<Void>".into(), "Pointer<Void>".into(), false),
        RawTy::Handle(n) | RawTy::Alias(n) => (n.clone(), "int".into(), true),
        RawTy::Enum { signed, .. } => (if *signed { "Int" } else { "UnsignedInt" }.into(), "int".into(), true),
        RawTy::Named(n) => {
            let resolved = private_structs.get(n).unwrap_or(n);
            (resolved.clone(), resolved.clone(), false)
        }
        RawTy::Ptr { inner, .. } => {
            let (inner_n, _, _) = dart_ty(inner, private_structs);
            let p = format!("Pointer<{inner_n}>");
            (p.clone(), p, false)
        }
    }
}

pub fn generate_dart(api: &Api, origins: &TypeOrigins, cnativeapi_lib_src: &Path, prefix: &str) -> GeneratedFile {
    let surface = collect_surface(api, origins, prefix);
    // Keep internal event union/variant payload helper classes library-private.
    let mut private_structs = BTreeMap::new();
    for d in &surface.decls {
        if let RawDecl::Struct(st) = d {
            if st.is_union || (st.name.contains("_event_") && !st.name.ends_with("_event_t")) {
                private_structs.insert(st.name.clone(), format!("_{}", st.name));
            }
        }
    }

    let mut out = String::from(concat!(
        "// AUTO-GENERATED. DO NOT EDIT.\n",
        "// Any manual changes WILL BE LOST when this file is regenerated.\n",
        "// ignore_for_file: always_specify_types, camel_case_types, non_constant_identifier_names, type=lint, unused_import, unused_element, deprecated_member_use_from_same_package\n",
        "@DefaultAsset('package:cnativeapi/cnativeapi.dart')\nlibrary;\n\nimport 'dart:ffi';\n\n",
    ));

    for decl in &surface.decls {
        match decl {
            RawDecl::Alias { name, target } => {
                let (t, _, _) = dart_ty(target, &private_structs);
                emit!(out, "typedef {name} = {t};");
            }
            RawDecl::Handle { name, invalid_const } => {
                emit!(out, "typedef {name} = Uint64;\nconst int {invalid_const} = 0;");
            }
            RawDecl::Enum { name, variants, .. } => {
                let items: Vec<String> = variants.iter().map(|(v, val)| format!("{v}({val})")).collect();
                emit!(
                    out,
                    "enum {name} {{\n  {};\n  final int value;\n  const {name}(this.value);\n  static {name} fromValue(int value) => values.firstWhere((e) => e.value == value, orElse: () => throw ArgumentError('Unknown value for {name}: $value'));\n}}",
                    items.join(", ")
                );
            }
            RawDecl::Callback { name, params } => {
                let ps: Vec<String> = params.iter().map(|(_, t)| dart_ty(t, &private_structs).0).collect();
                emit!(out, "typedef {name} = Pointer<NativeFunction<Void Function({})>>;", ps.join(", "));
            }
            RawDecl::Struct(st) => {
                let cname = private_structs.get(&st.name).unwrap_or(&st.name);
                let base = if st.is_union { "Union" } else { "Struct" };
                emit!(out, "final class {cname} extends {base} {{");
                for (fname, fty) in &st.fields {
                    let f = dart_ident(fname);
                    if let RawTy::Enum { c_name, signed } = fty {
                        let ann = if *signed { "Int" } else { "UnsignedInt" };
                        emit!(out, "  @{ann}() external int {f}AsInt;\n  {c_name} get {f} => {c_name}.fromValue({f}AsInt);\n  set {f}({c_name} value) => {f}AsInt = value.value;");
                    } else {
                        let (nt, dt, annot) = dart_ty(fty, &private_structs);
                        if annot {
                            emit!(out, "  @{nt}() external {dt} {f};");
                        } else {
                            emit!(out, "  external {dt} {f};");
                        }
                    }
                }
                emit!(out, "}}");
            }
        }
    }

    for (sym, ty) in &surface.statics {
        emit!(out, "@Native<{ty}>() external final {ty} {sym};");
    }

    for f in &surface.fns {
        let native_ps: Vec<String> = f.params.iter().map(|p| dart_ty(&p.ty, &private_structs).0).collect();
        let (ret_n, ret_d, _) = dart_ty(&f.ret, &private_structs);
        let ret_enum = match &f.ret { RawTy::Enum { c_name, .. } => Some(c_name.as_str()), _ => None };
        let has_enum = ret_enum.is_some() || f.params.iter().any(|p| matches!(p.ty, RawTy::Enum { .. }));
        let raw_ps: Vec<String> = f.params.iter().map(|p| format!("{} {}", dart_ty(&p.ty, &private_structs).1, dart_ident(&p.name))).collect();
        if !has_enum {
            emit!(out, "@Native<{ret_n} Function({})>() external {ret_d} {}({});", native_ps.join(", "), f.symbol, raw_ps.join(", "));
        } else {
            let pub_ps: Vec<String> = f.params.iter().map(|p| {
                let ty = match &p.ty {
                    RawTy::Enum { c_name, .. } => c_name.clone(),
                    _ => dart_ty(&p.ty, &private_structs).1,
                };
                format!("{ty} {}", dart_ident(&p.name))
            }).collect();
            let call_ps: Vec<String> = f.params.iter().map(|p| {
                let n = dart_ident(&p.name);
                if matches!(p.ty, RawTy::Enum { .. }) { format!("{n}.value") } else { n }
            }).collect();
            let pub_ret = ret_enum.unwrap_or(&ret_d);
            let call = format!("_{}({})", f.symbol, call_ps.join(", "));
            let body = match ret_enum { Some(e) => format!("{e}.fromValue({call})"), None => call };
            emit!(
                out,
                "@Native<{ret_n} Function({})>(symbol: '{}') external {ret_d} _{}({});\n{pub_ret} {}({}) => {body};",
                native_ps.join(", "), f.symbol, f.symbol, raw_ps.join(", "), f.symbol, pub_ps.join(", ")
            );
        }
    }

    GeneratedFile { path: cnativeapi_lib_src.join("bindings_generated.dart"), contents: out }
}
