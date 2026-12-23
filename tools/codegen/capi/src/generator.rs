use std::collections::BTreeSet;
use std::fmt::Write;
use std::path::Path;

use heck::ToSnakeCase;

use codegen_shared::ir::{
    Api, Class, Constructor, Enum, EventGroup, Field, Header, Method, Param, Struct, TypeRef,
};
use codegen_shared::naming::{
    c_add_listener_symbol, c_call_args, c_callback_type_name, c_constructor_symbol, c_enum_variant,
    c_event_callback_type, c_event_type_enum, c_event_variant, c_event_variant_field, c_field_type,
    c_free_symbol, c_invalid_handle_macro, c_list_field, c_list_free_symbol, c_list_release_symbol,
    c_list_type_name, c_method_symbol, c_native_object_symbol, c_param_list, c_param_type,
    c_params, c_release_user_data_param, c_remove_listener_symbol, c_return_type, c_self_param,
    c_struct_constant, c_struct_method_symbol, c_to_cpp_fn, c_type_name, cpp_argument_expr,
    cpp_event_converter, cpp_event_releaser, cpp_to_c_fn, emitted_group, foreign_types,
    header_dependencies, is_callback, listed_classes, relative_include, struct_vector_element,
    TypeOrigins, COMMON_HEADER, LISTENER_ID_TYPE, RELEASE_USER_DATA_TYPE, STRING_DUP_FN,
    STRING_FREE_FN, STRING_LIST_DUP_FN, STRING_LIST_FREE_FN, STRING_LIST_TYPE, STRING_MAP_DUP_FN,
    STRING_MAP_TYPE, USER_DATA_HEADER,
};
use codegen_shared::naming::{c_callback_param_type, callback_has_payload};
use codegen_shared::GeneratedFile;

pub fn generate(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    capi_out: &Path,
    prefix: &str,
) -> Vec<GeneratedFile> {
    let h_name = format!("{}_c.h", header.stem);
    let cpp_name = format!("{}_c.cpp", header.stem);

    let listed = listed_classes(api);

    vec![
        GeneratedFile {
            path: capi_out.join(&h_name),
            contents: render_c_header(api, header, origins, &listed, capi_out, prefix),
        },
        GeneratedFile {
            path: capi_out.join(&cpp_name),
            contents: render_c_source(api, header, origins, &listed, capi_out, prefix, &h_name),
        },
    ]
}

/// The one header every generated header includes: the handful of definitions
/// that have no natural owner among the C++ headers.
pub fn generate_common(capi_out: &Path, prefix: &str) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "#pragma once").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "#include <stdbool.h>").unwrap();
    writeln!(out, "#include <stdint.h>").unwrap();
    writeln!(out).unwrap();
    write_export_macro(&mut out);
    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "extern \"C\" {{").unwrap();
    writeln!(out, "#endif").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "/// Identifies one registered event listener.").unwrap();
    writeln!(out, "typedef uint64_t {LISTENER_ID_TYPE};").unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "/// Returned by add_listener when registration failed."
    )
    .unwrap();
    writeln!(
        out,
        "#define {}INVALID_LISTENER_ID (({LISTENER_ID_TYPE})0)",
        prefix.to_uppercase()
    )
    .unwrap();
    writeln!(out).unwrap();
    for line in [
        "/// Takes back the `user_data` passed with a callback.",
        "///",
        "/// Every function taking a callback also takes one of these (may be NULL).",
        "/// The core calls it exactly once per call — including when the call fails",
        "/// or the callback is NULL — after the last time it can call that callback:",
        "/// when a listener is removed, a callback replaced, a registration ended, or",
        "/// its owner destroyed. It runs on the main thread, never inside the call",
        "/// that let the callback go.",
    ] {
        writeln!(out, "{line}").unwrap();
    }
    writeln!(
        out,
        "typedef void (*{RELEASE_USER_DATA_TYPE})(void* user_data);"
    )
    .unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "/// Owns an asynchronous event payload until acknowledged exactly once."
    )
    .unwrap();
    writeln!(out, "typedef uint64_t {prefix}event_delivery_t;").unwrap();
    writeln!(
        out,
        "/// Creates an independently owned reference; returns zero for invalid handles."
    )
    .unwrap();
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT uint64_t {prefix}handle_retain(uint64_t handle);"
    )
    .unwrap();
    writeln!(
        out,
        "/// Whether the originating listener is still registered. False for stale handles."
    )
    .unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT bool {prefix}event_delivery_is_active({prefix}event_delivery_t delivery);").unwrap();
    writeln!(out, "/// Releases the payload and its borrowed handles; accept resolves the implicit request vote.").unwrap();
    writeln!(
        out,
        "/// Pass false on failure. Returns false for duplicate, stale or type-confused handles."
    )
    .unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT bool {prefix}event_delivery_complete({prefix}event_delivery_t delivery, bool accept);").unwrap();
    writeln!(out).unwrap();
    for line in [
        "/// Releases a handle of any type for a garbage collector's native finalizer,",
        "/// such as Dart's NativeFinalizer, which runs it on an arbitrary thread and",
        "/// also when the runtime shuts down (a Flutter hot restart, for one). `handle`",
        "/// is the handle's value cast to a pointer; the release itself runs on the",
        "/// main thread. Stale or invalid handles are ignored.",
    ] {
        writeln!(out, "{line}").unwrap();
    }
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void {prefix}handle_finalize(void* handle);"
    )
    .unwrap();
    writeln!(out).unwrap();
    for line in [
        "/// 64-bit-safe variant of `handle_finalize` taking the handle value directly,",
        "/// avoiding pointer truncation on 32-bit targets.",
    ] {
        writeln!(out, "{line}").unwrap();
    }
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void {prefix}handle_finalize_u64(uint64_t handle);"
    )
    .unwrap();
    writeln!(out).unwrap();
    for line in [
        "/// Allocates a heap box holding a 64-bit handle for `void*`-only native",
        "/// finalizers on 32-bit targets. Release with `handle_box_free` when detached",
        "/// or let `handle_finalize_box` consume and finalize it.",
    ] {
        writeln!(out, "{line}").unwrap();
    }
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void* {prefix}handle_box(uint64_t handle);"
    )
    .unwrap();
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void {prefix}handle_box_free(void* boxed_handle);"
    )
    .unwrap();
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void {prefix}handle_finalize_box(void* boxed_handle);"
    )
    .unwrap();
    writeln!(out).unwrap();
    for line in [
        "/// Tells the core a binding's runtime is gone for this user_data, from a",
        "/// native finalizer like the one above: from now on it calls neither the",
        "/// callback that travels with it nor its release. Safe from any thread.",
        "/// A binding must not pass a revoked value again.",
    ] {
        writeln!(out, "{line}").unwrap();
    }
    writeln!(
        out,
        "FFI_PLUGIN_EXPORT void {prefix}user_data_revoke(void* user_data);"
    )
    .unwrap();
    writeln!(out).unwrap();
    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out, "#endif").unwrap();

    GeneratedFile {
        path: capi_out.join(COMMON_HEADER),
        contents: out,
    }
}

/// Uniform support functions shared by every asynchronous subscription.
pub fn generate_common_source(capi_out: &Path, prefix: &str) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    out.push_str("#include \"common_c.h\"\n#include <new>\n#include \"event_delivery.h\"\n#include \"../foundation/dispatcher.h\"\n#include \"../foundation/handle_table.h\"\n#include \"user_data.h\"\n\n");
    writeln!(out, "uint64_t {prefix}handle_retain(uint64_t handle) {{ try {{ return nativeapi::HandleTable::GetInstance().Retain(handle); }} catch (...) {{ return 0; }} }}").unwrap();
    writeln!(
        out,
        "bool {prefix}event_delivery_is_active({prefix}event_delivery_t delivery) {{"
    )
    .unwrap();
    out.push_str("  auto value = nativeapi::HandleTable::GetInstance().Resolve<nativeapi::capi::EventDelivery>(delivery);\n  return value && value->IsActive();\n}\n\n");
    writeln!(
        out,
        "bool {prefix}event_delivery_complete({prefix}event_delivery_t delivery, bool accept) {{"
    )
    .unwrap();
    out.push_str("  auto& table = nativeapi::HandleTable::GetInstance();\n  auto value = table.Resolve<nativeapi::capi::EventDelivery>(delivery);\n  if (!value || !value->Complete(accept)) return false;\n  table.Release(delivery);\n  return true;\n}\n");
    writeln!(out).unwrap();
    writeln!(out, "void {prefix}handle_finalize_u64(uint64_t handle) {{").unwrap();
    out.push_str(concat!(
        "  const auto value = static_cast<nativeapi::HandleValue>(handle);\n",
        "  // Always posted, even from the main thread: destroying a platform object\n",
        "  // off it is unsafe, and a runtime shutting down revokes its callbacks in\n",
        "  // its other finalizers first, which the destruction may otherwise call.\n",
        "  auto release = [value] { nativeapi::HandleTable::GetInstance().Release(value); };\n",
        "  if (!nativeapi::RunOnMainThread(release) && !nativeapi::IsMainThreadDispatchSupported()) release();\n",
        "}\n\n",
    ));
    writeln!(out, "void {prefix}handle_finalize(void* handle) {{").unwrap();
    writeln!(
        out,
        "  {prefix}handle_finalize_u64(static_cast<uint64_t>(reinterpret_cast<uintptr_t>(handle)));"
    )
    .unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "void* {prefix}handle_box(uint64_t handle) {{").unwrap();
    out.push_str("  return new (std::nothrow) uint64_t(handle);\n}\n\n");
    writeln!(out, "void {prefix}handle_box_free(void* boxed_handle) {{").unwrap();
    out.push_str("  delete static_cast<uint64_t*>(boxed_handle);\n}\n\n");
    writeln!(out, "void {prefix}handle_finalize_box(void* boxed_handle) {{").unwrap();
    writeln!(
        out,
        "  if (!boxed_handle) return;\n  auto* box = static_cast<uint64_t*>(boxed_handle);\n  const auto value = *box;\n  delete box;\n  {prefix}handle_finalize_u64(value);\n}}"
    )
    .unwrap();
    writeln!(out).unwrap();
    writeln!(out, "void {prefix}user_data_revoke(void* user_data) {{").unwrap();
    out.push_str("  nativeapi::capi::RevokedUserData::Revoke(user_data);\n}\n");
    GeneratedFile {
        path: capi_out.join("common_c.cpp"),
        contents: out,
    }
}

/// The public umbrella header: every C++ header in the generation set plus
/// every C header generated from it. Hand-maintaining this drifted every time a
/// module was added, which is exactly the sort of bookkeeping the generator
/// already has the information to do.
pub fn generate_umbrella(api: &Api, include_out: &Path, capi_dir: &Path) -> GeneratedFile {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "#pragma once").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "// C++ API").unwrap();
    let mut cpp: Vec<String> = api
        .headers
        .iter()
        .map(|header| relative_include(include_out, &header.path))
        .collect();
    cpp.sort();
    for include in cpp {
        writeln!(out, "#include \"{include}\"").unwrap();
    }
    writeln!(out, "#endif").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "// C API (usable from both C and C++)").unwrap();
    let capi_prefix = relative_include(include_out, capi_dir);
    let mut c: Vec<String> = api
        .headers
        .iter()
        .map(|header| format!("{capi_prefix}/{}_c.h", header.stem))
        .collect();
    c.push(format!("{capi_prefix}/{COMMON_HEADER}"));
    c.push(format!(
        "{capi_prefix}/{}",
        codegen_shared::naming::STRING_UTILS_HEADER
    ));
    c.sort();
    for include in c {
        writeln!(out, "#include \"{include}\"").unwrap();
    }

    GeneratedFile {
        path: include_out.join("nativeapi.h"),
        contents: out,
    }
}

/// Structs and enums this header uses that are declared elsewhere. Their
/// C++ <-> C converters are emitted into this translation unit as well, since
/// converters are file-local by design.
fn imported_types<'a>(
    api: &'a Api,
    header: &Header,
    origins: &TypeOrigins,
) -> (Vec<&'a Enum>, Vec<&'a Struct>, Vec<&'a Header>) {
    // Converters are file-local, so pulling in a struct also means pulling in
    // the converters its own fields need — transitively.
    let mut names: BTreeSet<String> = foreign_types(header, origins).into_iter().collect();
    loop {
        let mut added = false;
        for other in &api.headers {
            for item in &other.structs {
                if !names.contains(&item.name) {
                    continue;
                }
                for field in &item.fields {
                    for referenced in field.ty.named_types() {
                        if referenced != header.stem && names.insert(referenced.to_string()) {
                            added = true;
                        }
                    }
                }
            }
        }
        if !added {
            break;
        }
    }

    let mut enums = Vec::new();
    let mut structs = Vec::new();
    let mut headers: Vec<&Header> = Vec::new();

    for other in &api.headers {
        if other.stem == header.stem {
            continue;
        }
        let mut used = false;
        for item in &other.enums {
            if names.contains(&item.name) {
                enums.push(item);
                used = true;
            }
        }
        for item in &other.structs {
            if names.contains(&item.name) {
                structs.push(item);
                used = true;
            }
        }
        for item in &other.classes {
            if names.contains(&item.name) {
                used = true;
            }
        }
        for group in &other.events {
            if names.contains(&group.name) {
                used = true;
            }
        }
        if used {
            headers.push(other);
        }
    }
    (enums, structs, headers)
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

fn render_c_header(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    listed: &BTreeSet<String>,
    capi_out: &Path,
    prefix: &str,
) -> String {
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "#pragma once").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "#include <stdbool.h>").unwrap();
    if header_uses_struct_vector_params(header) {
        writeln!(out, "#include <stddef.h>").unwrap();
    }
    writeln!(out, "#include <stdint.h>").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "#include \"{COMMON_HEADER}\"").unwrap();
    if header_uses_string_containers(header) {
        writeln!(
            out,
            "#include \"{}\"",
            codegen_shared::naming::STRING_UTILS_HEADER
        )
        .unwrap();
    }
    // Handles are all uint64_t, so a foreign class can be forward-declared
    // before its header is included. That is what lets two headers refer to
    // each other's handles (view.h <-> window.h): the second one in the
    // include chain sees the typedef before the first has finished.
    let foreign_handles: Vec<String> = foreign_types(header, origins)
        .into_iter()
        .filter(|name| {
            api.headers
                .iter()
                .flat_map(|other| other.classes.iter())
                .any(|class| class.is_instance() && &class.name == name)
        })
        .collect();
    for name in &foreign_handles {
        writeln!(out, "typedef uint64_t {};", c_type_name(prefix, name)).unwrap();
    }
    if !foreign_handles.is_empty() {
        writeln!(out).unwrap();
    }
    for dep in header_dependencies(header, origins) {
        writeln!(out, "#include \"{dep}_c.h\"").unwrap();
    }
    writeln!(out).unwrap();

    write_export_macro(&mut out);
    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "extern \"C\" {{").unwrap();
    writeln!(out, "#endif").unwrap();
    writeln!(out).unwrap();

    for alias in &header.aliases {
        // Only the owning header declares it; the rest include that header, so
        // the typedef is never defined twice in one translation unit.
        if origins.get(&alias.name).map(String::as_str) != Some(header.stem.as_str()) {
            continue;
        }
        writeln!(
            out,
            "typedef {} {};",
            c_field_type(&alias.underlying, prefix),
            c_type_name(prefix, &alias.name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for item in &header.enums {
        render_c_enum(&mut out, item, prefix);
        if header_enum_lists(header).contains(&item.name) {
            let ty = c_type_name(prefix, &item.name);
            let list = c_list_type_name(prefix, &item.name);
            writeln!(
                out,
                "typedef struct {{ {ty}* values; long count; }} {list};"
            )
            .unwrap();
        }
    }

    let callback_structs: BTreeSet<String> = collect_callbacks(header, prefix)
        .iter()
        .flat_map(|callback| &callback.params)
        .filter_map(|ty| match ty.unwrap_optional() {
            TypeRef::Struct { name, .. } => Some(name.clone()),
            _ => None,
        })
        .collect();
    for item in header
        .structs
        .iter()
        .filter(|item| callback_structs.contains(&item.name))
    {
        let name = c_type_name(prefix, &item.name);
        writeln!(out, "typedef struct {name} {name};").unwrap();
    }
    // Function-pointer typedefs come before anything that names them.
    for callback in collect_callbacks(header, prefix) {
        render_callback_typedef(&mut out, &callback, prefix);
    }

    for item in &header.structs {
        render_c_struct(
            &mut out,
            item,
            prefix,
            callback_structs.contains(&item.name),
        );
    }

    // Opaque handle for every instance class; list types only where some API
    // actually returns a vector of them.
    for class in header.classes.iter().filter(|class| class.is_instance()) {
        render_c_handle_types(&mut out, class, listed.contains(&class.name), prefix);
    }

    for group in &header.events {
        render_c_event_types(&mut out, group, prefix);
    }

    for item in &header.structs {
        render_struct_api_decl(&mut out, item, prefix);
    }

    for name in header_enum_lists(header) {
        let list = c_list_type_name(prefix, &name);
        writeln!(out, "/// Frees the array owned by @p list.").unwrap();
        writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
        writeln!(
            out,
            "void {}({list}* list);",
            c_list_free_symbol(prefix, &name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for class in &header.classes {
        for ctor in &class.constructors {
            writeln!(
                out,
                "/// Creates a {} instance; release it with {}().",
                class.name,
                c_free_symbol(prefix, &class.name)
            )
            .unwrap();
            writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
            writeln!(
                out,
                "{} {}({});",
                c_type_name(prefix, &class.name),
                c_constructor_symbol(prefix, class, ctor),
                c_ctor_params(class, ctor, prefix)
            )
            .unwrap();
            writeln!(out).unwrap();
        }

        for method in &class.methods {
            write_ownership_note(&mut out, &method.return_type, prefix);
            writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
            writeln!(
                out,
                "{} {}({});",
                c_return_type(&method.return_type, prefix),
                c_method_symbol(prefix, class, method),
                c_params(method, Some(class), prefix)
            )
            .unwrap();
            writeln!(out).unwrap();
        }

        if class.is_instance() {
            render_c_handle_functions_decl(&mut out, class, listed.contains(&class.name), prefix);
        }
        render_listener_decl(&mut out, api, class, prefix);
    }

    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out, "#endif").unwrap();

    render_cpp_bridge_decl(&mut out, header, prefix);
    render_cpp_converters(&mut out, header, capi_out, prefix);
    out
}

/// The C++ <-> C converters for the types this header declares, defined inline
/// in the header that owns them.
///
/// They cannot be emitted per `.cpp`: the macOS/iOS SwiftPM plugin `#include`s
/// every generated `*_c.cpp` into one translation unit, where copies of the
/// same helper are a redefinition (`inline` allows one definition per TU, not
/// several within one). Living in the owning header gives every consumer the
/// single definition through the include it already has.
fn render_cpp_converters(out: &mut String, header: &Header, capi_out: &Path, prefix: &str) {
    if header.enums.is_empty() && header.structs.is_empty() {
        return;
    }

    writeln!(out).unwrap();
    writeln!(out, "#ifdef __cplusplus").unwrap();
    // The C++ original of these types, plus the string/container primitives the
    // converters hand their owned members to.
    writeln!(
        out,
        "#include \"{}\"",
        relative_include(capi_out, &header.path)
    )
    .unwrap();
    writeln!(
        out,
        "#include \"{}\"",
        codegen_shared::naming::STRING_UTILS_HEADER
    )
    .unwrap();
    writeln!(out, "#include \"{USER_DATA_HEADER}\"").unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "// Conversion helpers between these C types and their C++ originals."
    )
    .unwrap();
    writeln!(out).unwrap();

    let complex_fields = header
        .structs
        .iter()
        .flat_map(|item| &item.fields)
        .any(|field| {
            matches!(
                &field.ty,
                TypeRef::Optional { .. } | TypeRef::Object { .. } | TypeRef::Vector { .. }
            )
        });
    if complex_fields || !header_enum_lists(header).is_empty() {
        writeln!(
            out,
            "#include <cstdlib>\n#include <stdexcept>\n#include \"../foundation/handle_table.h\""
        )
        .unwrap();
    }
    // Declared up front so a converter can call one defined further down.
    for item in &header.enums {
        writeln!(
            out,
            "inline {} {}({} value);",
            c_type_name(prefix, &item.name),
            cpp_to_c_fn(&item.name),
            item.qualified_name
        )
        .unwrap();
        writeln!(
            out,
            "inline {} {}({} value);",
            item.qualified_name,
            c_to_cpp_fn(&item.name),
            c_type_name(prefix, &item.name)
        )
        .unwrap();
    }
    for item in &header.structs {
        writeln!(
            out,
            "inline {} {}(const {}& value);",
            c_type_name(prefix, &item.name),
            cpp_to_c_fn(&item.name),
            item.qualified_name
        )
        .unwrap();
        writeln!(
            out,
            "inline {} {}(const {}& value);",
            item.qualified_name,
            c_to_cpp_fn(&item.name),
            c_type_name(prefix, &item.name)
        )
        .unwrap();
    }
    writeln!(out).unwrap();

    for item in &header.enums {
        render_c_enum_converter(out, item, prefix);
        render_cpp_enum_converter(out, item, prefix);
    }
    for name in header_enum_lists(header) {
        let ty = c_type_name(prefix, &name);
        let list = c_list_type_name(prefix, &name);
        writeln!(out, "inline {list} to_c_{name}_list(const std::vector<nativeapi::{name}>& value) {{\n  {list} result{{}};\n  if (!value.empty()) {{\n    result.values = static_cast<{ty}*>(std::calloc(value.size(), sizeof({ty})));\n    if (!result.values) return result;\n    result.count = static_cast<long>(value.size());\n    for (size_t i = 0; i < value.size(); ++i) result.values[i] = {}(value[i]);\n  }}\n  return result;\n}}", cpp_to_c_fn(&name)).unwrap();
    }
    for item in &header.structs {
        render_c_struct_converter(out, item, prefix);
        render_cpp_struct_converter(out, item, prefix);
    }

    writeln!(out, "#endif  // __cplusplus").unwrap();
}

fn write_export_macro(out: &mut String) {
    writeln!(out, "#if _WIN32").unwrap();
    writeln!(out, "#define FFI_PLUGIN_EXPORT __declspec(dllexport)").unwrap();
    writeln!(out, "#elif defined(__GNUC__) || defined(__clang__)").unwrap();
    writeln!(
        out,
        "#define FFI_PLUGIN_EXPORT __attribute__((visibility(\"default\")))"
    )
    .unwrap();
    writeln!(out, "#else").unwrap();
    writeln!(out, "#define FFI_PLUGIN_EXPORT").unwrap();
    writeln!(out, "#endif").unwrap();
    writeln!(out).unwrap();
}

fn write_ownership_note(out: &mut String, ty: &TypeRef, prefix: &str) {
    match ty.unwrap_optional() {
        TypeRef::String => writeln!(
            out,
            "/// Caller owns the returned string; free it with {STRING_FREE_FN}()."
        )
        .unwrap(),
        TypeRef::Object { name, .. } => writeln!(
            out,
            "/// Caller owns the returned handle; release it with {}().",
            c_free_symbol(prefix, name)
        )
        .unwrap(),
        _ => {}
    }
}

/// `typedef uint64_t native_window_t;` plus the sentinel that stands in for
/// "no window" — handles are table indices, so NULL has no meaning here.
fn render_c_handle_types(out: &mut String, class: &Class, listed: bool, prefix: &str) {
    let handle = c_type_name(prefix, &class.name);
    writeln!(out, "/// Opaque {} handle.", class.name).unwrap();
    writeln!(out, "///").unwrap();
    writeln!(
        out,
        "/// A generational index into the library's handle table, NOT a pointer:"
    )
    .unwrap();
    writeln!(
        out,
        "/// never dereference it, and compare it against {} rather than NULL.",
        c_invalid_handle_macro(prefix, &class.name)
    )
    .unwrap();
    writeln!(
        out,
        "/// Releasing a handle invalidates it; later calls fail safely instead of"
    )
    .unwrap();
    writeln!(out, "/// touching freed memory.").unwrap();
    if let Some(base) = &class.base {
        writeln!(out, "///").unwrap();
        writeln!(
            out,
            "/// A {} is a {base}: this handle is accepted wherever a {} is,",
            class.name,
            c_type_name(prefix, base)
        )
        .unwrap();
        writeln!(out, "/// including its listener registration.").unwrap();
    }
    writeln!(out, "typedef uint64_t {handle};").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "/// Never refers to a live {}.", class.name).unwrap();
    writeln!(
        out,
        "#define {} (({handle})0)",
        c_invalid_handle_macro(prefix, &class.name)
    )
    .unwrap();
    writeln!(out).unwrap();
    if !listed {
        return;
    }
    writeln!(out, "/// Owning list of {} handles.", class.name).unwrap();
    writeln!(out, "typedef struct {{").unwrap();
    writeln!(out, "  {handle}* {};", c_list_field(&class.name)).unwrap();
    writeln!(out, "  long count;").unwrap();
    writeln!(out, "}} {};", c_list_type_name(prefix, &class.name)).unwrap();
    writeln!(out).unwrap();
}

fn render_c_handle_functions_decl(out: &mut String, class: &Class, listed: bool, prefix: &str) {
    let handle = c_type_name(prefix, &class.name);
    let self_param = c_self_param(class);
    let list_type = c_list_type_name(prefix, &class.name);

    if class.native_object {
        writeln!(
            out,
            "/// Platform-specific native object (NSScreen*, HMONITOR, ...)."
        )
        .unwrap();
        writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
        writeln!(
            out,
            "void* {}({handle} {self_param});",
            c_native_object_symbol(prefix, &class.name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    writeln!(
        out,
        "/// Releases the caller's reference. Safe to call with an invalid or"
    )
    .unwrap();
    writeln!(out, "/// already-released handle.").unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(
        out,
        "void {}({handle} {self_param});",
        c_free_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out).unwrap();

    if !listed {
        return;
    }

    writeln!(
        out,
        "/// Frees the array and releases every handle it contains."
    )
    .unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(
        out,
        "void {}({list_type}* list);",
        c_list_free_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "/// Frees only the array; the caller takes over the handles."
    )
    .unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(
        out,
        "void {}({list_type}* list);",
        c_list_release_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out).unwrap();
}

/// Listener registration for a class deriving from `EventEmitter<T>`.
fn render_listener_decl(out: &mut String, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let callback = c_event_callback_type(prefix, &group.name);
    let receiver = listener_receiver_param(class, prefix);

    writeln!(
        out,
        "/// Registers @p callback for every {} this {} emits.",
        group.name, class.name
    )
    .unwrap();
    writeln!(
        out,
        "/// @return the listener id, or {}INVALID_LISTENER_ID on failure.",
        prefix.to_uppercase()
    )
    .unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(
        out,
        "{LISTENER_ID_TYPE} {}({}{callback} callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data);",
        c_add_listener_symbol(prefix, &class.name),
        receiver
    )
    .unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "/// Registers an asynchronous callback. Its event, borrowed handles and user_data"
    )
    .unwrap();
    writeln!(
        out,
        "/// remain valid until event_delivery_complete is called, including after removal."
    )
    .unwrap();
    writeln!(out, "/// Every delivered payload must be acknowledged. Check is_active before invoking a queued callback.").unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(out, "{LISTENER_ID_TYPE} {}_async({}{callback}_async callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data);", c_add_listener_symbol(prefix, &class.name), receiver).unwrap();
    writeln!(out).unwrap();

    writeln!(out, "/// Unregisters a listener. Returns false if unknown.").unwrap();
    writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
    writeln!(
        out,
        "bool {}({}{LISTENER_ID_TYPE} listener_id);",
        c_remove_listener_symbol(prefix, &class.name),
        receiver
    )
    .unwrap();
    writeln!(out).unwrap();
}

/// `native_menu_t menu, ` for instance emitters, empty for singletons.
fn listener_receiver_param(class: &Class, prefix: &str) -> String {
    if class.is_instance() {
        format!(
            "{} {}, ",
            c_type_name(prefix, &class.name),
            c_self_param(class)
        )
    } else {
        String::new()
    }
}

// ---------------------------------------------------------------------------
// Enums, structs, callbacks
// ---------------------------------------------------------------------------

fn render_c_enum(out: &mut String, item: &Enum, prefix: &str) {
    writeln!(out, "typedef enum {{").unwrap();
    for variant in &item.variants {
        writeln!(
            out,
            "  {} = {},",
            c_enum_variant(prefix, item, &variant.name),
            variant.value
        )
        .unwrap();
    }
    writeln!(out, "}} {};", c_type_name(prefix, &item.name)).unwrap();
    writeln!(out).unwrap();
}

fn render_c_struct(out: &mut String, item: &Struct, prefix: &str, tagged: bool) {
    if tagged {
        writeln!(out, "struct {} {{", c_type_name(prefix, &item.name)).unwrap();
    } else {
        writeln!(out, "typedef struct {{").unwrap();
    }
    for field in &item.fields {
        let name = field.name.to_snake_case();
        if is_callback(&field.ty) {
            writeln!(
                out,
                "  {} {name};",
                c_callback_type_name(prefix, &item.name, &field.name)
            )
            .unwrap();
            writeln!(
                out,
                "  void* {};",
                codegen_shared::naming::c_user_data_param(&field.name)
            )
            .unwrap();
            writeln!(
                out,
                "  {RELEASE_USER_DATA_TYPE} {};",
                c_release_user_data_param(&field.name)
            )
            .unwrap();
            continue;
        }
        writeln!(out, "  {} {name};", c_field_type(&field.ty, prefix)).unwrap();
    }
    if tagged {
        writeln!(out, "}};").unwrap();
    } else {
        writeln!(out, "}} {};", c_type_name(prefix, &item.name)).unwrap();
    }
    writeln!(out).unwrap();
}

/// Free function declarations attached to a struct: static factories, const
/// accessors, exported constants, and the field releaser.
fn render_struct_api_decl(out: &mut String, item: &Struct, prefix: &str) {
    let c_name = c_type_name(prefix, &item.name);

    for constant in &item.constants {
        writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
        writeln!(
            out,
            "extern const {c_name} {};",
            c_struct_constant(prefix, &item.name, constant)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for method in &item.methods {
        write_ownership_note(out, &method.return_type, prefix);
        writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
        writeln!(
            out,
            "{} {}({});",
            c_return_type(&method.return_type, prefix),
            c_struct_method_symbol(prefix, item, method),
            c_struct_method_params(item, method, prefix)
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    // Every value struct has a releaser, including PODs (a no-op). Nested
    // structs and callback payloads can then compose cleanup without needing
    // the definition of a struct owned by another header at the call site.
    {
        writeln!(out, "/// Frees everything the struct owns.").unwrap();
        writeln!(out, "FFI_PLUGIN_EXPORT").unwrap();
        writeln!(
            out,
            "void {}({c_name}* value);",
            c_free_symbol(prefix, &item.name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }
}

/// Struct methods take the value itself, not a handle: a struct is a value type
/// on both sides of the ABI.
fn c_struct_method_params(item: &Struct, method: &Method, prefix: &str) -> String {
    let mut params = Vec::new();
    if !method.is_static {
        params.push(format!(
            "{} {}",
            c_type_name(prefix, &item.name),
            item.name.to_snake_case()
        ));
    }
    params.extend(c_param_list(
        &method.params,
        prefix,
        &item.name,
        &method.name,
    ));
    if params.is_empty() {
        return "void".to_string();
    }
    params.join(", ")
}

/// Every callback typedef this header needs, in declaration order.
struct CallbackDecl {
    name: String,
    params: Vec<TypeRef>,
}

fn collect_callbacks(header: &Header, prefix: &str) -> Vec<CallbackDecl> {
    let mut seen = BTreeSet::new();
    let mut out = Vec::new();
    let mut push = |owner: &str, member: &str, ty: &TypeRef, out: &mut Vec<CallbackDecl>| {
        let TypeRef::Callback { params } = ty.unwrap_optional() else {
            return;
        };
        let name = c_callback_type_name(prefix, owner, member);
        if seen.insert(name.clone()) {
            out.push(CallbackDecl {
                name,
                params: params.clone(),
            });
        }
    };

    for item in &header.structs {
        for field in &item.fields {
            push(&item.name, &field.name, &field.ty, &mut out);
        }
        for method in &item.methods {
            for param in &method.params {
                push(&item.name, &method.name, &param.ty, &mut out);
            }
        }
    }
    for class in &header.classes {
        for ctor in &class.constructors {
            for param in &ctor.params {
                push(
                    &class.name,
                    &ctor_member_name(class, ctor),
                    &param.ty,
                    &mut out,
                );
            }
        }
        for method in &class.methods {
            for param in &method.params {
                push(&class.name, &method.name, &param.ty, &mut out);
            }
        }
    }
    out
}

/// Callback typedefs for constructor parameters are named after the C symbol
/// the constructor produces, so overloads do not collide.
fn ctor_member_name(class: &Class, ctor: &Constructor) -> String {
    match codegen_shared::naming::constructor_suffix(class, ctor) {
        Some(suffix) => format!("create_{}", suffix.to_snake_case()),
        None => "create".to_string(),
    }
}

fn render_callback_typedef(out: &mut String, decl: &CallbackDecl, prefix: &str) {
    let mut params: Vec<String> = decl
        .params
        .iter()
        .enumerate()
        .map(|(index, ty)| {
            format!(
                "{} arg{index}",
                if callback_has_payload(&decl.params) {
                    c_callback_param_type(ty, prefix)
                } else {
                    c_param_type(ty, prefix)
                }
            )
        })
        .collect();
    if callback_has_payload(&decl.params) {
        writeln!(out, "/// Arguments are borrowed until event_delivery_complete(delivery, ...), which is required exactly once.").unwrap();
        params.push(format!("{prefix}event_delivery_t delivery"));
    }
    params.push("void* user_data".to_string());
    writeln!(out, "typedef void (*{})({});", decl.name, params.join(", ")).unwrap();
    writeln!(out).unwrap();
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_c_event_types(out: &mut String, group: &EventGroup, prefix: &str) {
    let type_enum = c_event_type_enum(prefix, &group.name);
    writeln!(out, "/// Which concrete {} arrived.", group.name).unwrap();
    writeln!(out, "typedef enum {{").unwrap();
    for (index, variant) in group.variants.iter().enumerate() {
        writeln!(
            out,
            "  {} = {index},",
            c_event_variant(prefix, &group.name, &variant.discriminant)
        )
        .unwrap();
    }
    writeln!(out, "}} {type_enum};").unwrap();
    writeln!(out).unwrap();

    writeln!(out, "/// One {}, tagged by its concrete type.", group.name).unwrap();
    writeln!(out, "///").unwrap();
    writeln!(
        out,
        "/// Synchronous callbacks borrow this payload until they return. Async callbacks"
    )
    .unwrap();
    writeln!(
        out,
        "/// borrow it until event_delivery_complete. Copy anything needed after that."
    )
    .unwrap();
    writeln!(out, "typedef struct {{").unwrap();
    writeln!(out, "  {type_enum} type;").unwrap();
    for field in &group.common {
        writeln!(
            out,
            "  {} {};",
            c_field_type(&field.ty, prefix),
            field.name.to_snake_case()
        )
        .unwrap();
    }
    let payloads: Vec<_> = group
        .variants
        .iter()
        .filter(|variant| !variant.fields.is_empty())
        .collect();
    if !payloads.is_empty() {
        writeln!(out, "  union {{").unwrap();
        for variant in payloads {
            writeln!(out, "    struct {{").unwrap();
            for field in &variant.fields {
                writeln!(
                    out,
                    "      {} {};",
                    c_field_type(&field.ty, prefix),
                    field.name.to_snake_case()
                )
                .unwrap();
            }
            writeln!(
                out,
                "    }} {};",
                c_event_variant_field(&variant.discriminant)
            )
            .unwrap();
        }
        writeln!(out, "  }} data;").unwrap();
    }
    writeln!(out, "}} {};", c_type_name(prefix, &group.name)).unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "typedef void (*{})(const {}* event, void* user_data);",
        c_event_callback_type(prefix, &group.name),
        c_type_name(prefix, &group.name)
    )
    .unwrap();
    writeln!(out, "typedef void (*{}_async)(const {}* event, {prefix}event_delivery_t delivery, void* user_data);", c_event_callback_type(prefix, &group.name), c_type_name(prefix, &group.name)).unwrap();
    writeln!(out).unwrap();
}

/// C++-only declarations that let another translation unit turn a live C++
/// event into the C struct. Kept out of `extern "C"` on purpose: they take C++
/// references and are never called from C.
fn render_cpp_bridge_decl(out: &mut String, header: &Header, prefix: &str) {
    if header.events.is_empty() {
        return;
    }
    writeln!(out).unwrap();
    writeln!(out, "#ifdef __cplusplus").unwrap();
    writeln!(out, "namespace nativeapi {{").unwrap();
    for group in &header.events {
        writeln!(out, "class {};", group.name).unwrap();
    }
    writeln!(out, "}}  // namespace nativeapi").unwrap();
    writeln!(out).unwrap();
    for group in &header.events {
        writeln!(
            out,
            "/// Fills @p out from @p event. Returns false when the event is not one"
        )
        .unwrap();
        writeln!(out, "/// of the concrete types the C ABI knows about.").unwrap();
        writeln!(
            out,
            "bool {}(const {}& event, {}* out);",
            cpp_event_converter(&group.name),
            group.qualified_name,
            c_type_name(prefix, &group.name)
        )
        .unwrap();
        writeln!(
            out,
            "/// Releases everything {}() allocated.",
            cpp_event_converter(&group.name)
        )
        .unwrap();
        writeln!(
            out,
            "void {}({}* value);",
            cpp_event_releaser(&group.name),
            c_type_name(prefix, &group.name)
        )
        .unwrap();
        writeln!(out).unwrap();
    }
    writeln!(out, "#endif").unwrap();
}

// ---------------------------------------------------------------------------
// Source
// ---------------------------------------------------------------------------

fn render_c_source(
    api: &Api,
    header: &Header,
    origins: &TypeOrigins,
    listed: &BTreeSet<String>,
    capi_out: &Path,
    prefix: &str,
    c_header_name: &str,
) -> String {
    // Converters now live in the shared header; only the C++ declarations of
    // borrowed types still have to be pulled in here.
    let (_, _, imported_headers) = imported_types(api, header, origins);
    let source_include = relative_include(capi_out, &header.path);
    let mut out = String::new();
    write_banner(&mut out);
    writeln!(out, "#include \"{}\"", c_header_name).unwrap();
    writeln!(out).unwrap();

    writeln!(out, "#include <cstdio>").unwrap();
    writeln!(out, "#include <exception>").unwrap();
    writeln!(out, "#include <memory>").unwrap();
    writeln!(out, "#include <new>").unwrap();
    writeln!(out, "#include <optional>").unwrap();
    writeln!(out, "#include <string>").unwrap();
    writeln!(out, "#include <utility>").unwrap();
    writeln!(out, "#include <vector>").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "#include \"{}\"",
        codegen_shared::naming::STRING_UTILS_HEADER
    )
    .unwrap();
    writeln!(out, "#include \"{USER_DATA_HEADER}\"").unwrap();
    writeln!(out, "#include \"../foundation/log.h\"").unwrap();
    if header.classes.iter().any(|class| class.event.is_some())
        || collect_callbacks(header, prefix)
            .iter()
            .any(|cb| callback_has_payload(&cb.params))
    {
        writeln!(out, "#include \"event_delivery.h\"").unwrap();
    }

    writeln!(
        out,
        "#include \"{}\"",
        relative_include(capi_out, &handle_table_path(&header.path))
    )
    .unwrap();
    // C++ declarations of types owned by other headers.
    for other in &imported_headers {
        writeln!(
            out,
            "#include \"{}\"",
            relative_include(capi_out, &other.path)
        )
        .unwrap();
        writeln!(out, "#include \"{}_c.h\"", other.stem).unwrap();
    }
    writeln!(out, "#include \"{}\"", source_include).unwrap();
    writeln!(out).unwrap();

    for item in &header.structs {
        render_struct_api(&mut out, item, prefix);
    }

    for name in header_enum_lists(header) {
        let list = c_list_type_name(prefix, &name);
        writeln!(
            out,
            "void {}({list}* list) {{",
            c_list_free_symbol(prefix, &name)
        )
        .unwrap();
        writeln!(out, "  if (!list) {{").unwrap();
        writeln!(out, "    return;").unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out, "  std::free(list->values);").unwrap();
        writeln!(out, "  list->values = nullptr;").unwrap();
        writeln!(out, "  list->count = 0;").unwrap();
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }

    for class in &header.classes {
        for ctor in &class.constructors {
            render_c_constructor(&mut out, class, ctor, prefix);
        }
        for method in &class.methods {
            render_c_method(&mut out, header, class, method, prefix);
        }
        if class.is_instance() {
            render_c_handle_functions(&mut out, class, listed.contains(&class.name), prefix);
        }
        render_listener_impl(&mut out, api, class, prefix);
    }

    for group in &header.events {
        render_event_bridge(&mut out, group, prefix);
    }

    out
}

/// `src/foundation/handle_table.h`, derived from the header being generated for
/// so the include stays relative to `src/capi/`.
fn handle_table_path(header: &Path) -> std::path::PathBuf {
    let mut dir = header.parent().unwrap_or(Path::new(".")).to_path_buf();
    // Headers live either in `src/` or `src/foundation/`.
    if dir.file_name().and_then(|name| name.to_str()) == Some("foundation") {
        dir.pop();
    }
    dir.join("foundation").join("handle_table.h")
}

/// Stand-in for the enclosing header when rendering something that cannot name
/// enum fallbacks anyway (constructors, struct helpers).
fn empty_header() -> Header {
    Header {
        path: Default::default(),
        stem: String::new(),
        namespace: String::new(),
        enums: Vec::new(),
        structs: Vec::new(),
        classes: Vec::new(),
        aliases: Vec::new(),
        events: Vec::new(),
    }
}

/// Where a module's C++ <-> C converters live.
fn write_banner(out: &mut String) {
    writeln!(out, "// AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out).unwrap();
}

fn render_c_enum_converter(out: &mut String, item: &Enum, prefix: &str) {
    writeln!(
        out,
        "inline {} {}({} value) {{",
        c_type_name(prefix, &item.name),
        cpp_to_c_fn(&item.name),
        item.qualified_name
    )
    .unwrap();
    writeln!(out, "  switch (value) {{").unwrap();
    for variant in &item.variants {
        writeln!(out, "    case {}::{}:", item.qualified_name, variant.name).unwrap();
        writeln!(
            out,
            "      return {};",
            c_enum_variant(prefix, item, &variant.name)
        )
        .unwrap();
    }
    writeln!(out, "    default:").unwrap();
    let fallback = item
        .variants
        .first()
        .map(|variant| c_enum_variant(prefix, item, &variant.name))
        .unwrap_or_else(|| "0".to_string());
    // A flags enum also has valid combinations without a named variant.
    // Mirror the binding generators' power-of-two test, preserving every bit.
    let is_flags = item
        .variants
        .iter()
        .all(|v| v.value == 0 || (v.value > 0 && v.value & (v.value - 1) == 0))
        && item.variants.iter().any(|v| v.value >= 4);
    if is_flags {
        writeln!(
            out,
            "      return static_cast<{}>(value);",
            c_type_name(prefix, &item.name)
        )
        .unwrap();
    } else {
        writeln!(out, "      return {};", fallback).unwrap();
    }
    writeln!(out, "  }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_cpp_enum_converter(out: &mut String, item: &Enum, prefix: &str) {
    writeln!(
        out,
        "inline {} {}({} value) {{",
        item.qualified_name,
        c_to_cpp_fn(&item.name),
        c_type_name(prefix, &item.name)
    )
    .unwrap();
    writeln!(out, "  switch (value) {{").unwrap();
    for variant in &item.variants {
        writeln!(
            out,
            "    case {}:",
            c_enum_variant(prefix, item, &variant.name)
        )
        .unwrap();
        writeln!(
            out,
            "      return {}::{};",
            item.qualified_name, variant.name
        )
        .unwrap();
    }
    writeln!(out, "    default:").unwrap();
    // Keep unknown input values so the C++ API can reject them. Substituting
    // the first variant turns an invalid setter into a successful reset.
    writeln!(
        out,
        "      return static_cast<{}>(value);",
        item.qualified_name
    )
    .unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_c_struct_converter(out: &mut String, item: &Struct, prefix: &str) {
    writeln!(
        out,
        "inline {} {}(const {}& value) {{",
        c_type_name(prefix, &item.name),
        cpp_to_c_fn(&item.name),
        item.qualified_name
    )
    .unwrap();
    writeln!(out, "  {} result = {{}};", c_type_name(prefix, &item.name)).unwrap();
    for field in &item.fields {
        let c_name = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String => {
                writeln!(
                    out,
                    "  result.{c_name} = {STRING_DUP_FN}(value.{});",
                    field.name
                )
                .unwrap();
            }
            TypeRef::Enum { name, .. } => {
                writeln!(
                    out,
                    "  result.{c_name} = {}(value.{});",
                    cpp_to_c_fn(name),
                    field.name
                )
                .unwrap();
            }
            TypeRef::Struct { name, .. } => {
                writeln!(
                    out,
                    "  result.{c_name} = {}(value.{});",
                    cpp_to_c_fn(name),
                    field.name
                )
                .unwrap();
            }
            // A callback field has no meaningful C++ -> C direction: the C side
            // supplies it, never receives it.
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                writeln!(out, "  result.{c_name} = value.{} ? (value.{}->empty() ? new char[1]{{0}} : {STRING_DUP_FN}(*value.{})) : nullptr;", field.name, field.name, field.name).unwrap();
            }
            TypeRef::Object { .. } => {
                writeln!(
                    out,
                    "  result.{c_name} = nativeapi::HandleTable::GetInstance().Insert(value.{});",
                    field.name
                )
                .unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(
                    out,
                    "  result.{c_name} = {STRING_LIST_DUP_FN}(value.{});",
                    field.name
                )
                .unwrap();
            }
            TypeRef::Callback { .. } | TypeRef::Optional { .. } => {}
            _ => {
                writeln!(out, "  result.{c_name} = value.{};", field.name).unwrap();
            }
        }
    }
    writeln!(out, "  return result;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_cpp_struct_converter(out: &mut String, item: &Struct, prefix: &str) {
    writeln!(
        out,
        "inline bool try_{}(const {}& value, {}& result) {{",
        c_to_cpp_fn(&item.name),
        c_type_name(prefix, &item.name),
        item.qualified_name
    )
    .unwrap();
    writeln!(out, "  result = {{}};").unwrap();
    for field in &item.fields {
        let c_name = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String => {
                writeln!(
                    out,
                    "  result.{} = value.{c_name} ? value.{c_name} : \"\";",
                    field.name
                )
                .unwrap();
            }
            TypeRef::Enum { name, .. } => {
                writeln!(
                    out,
                    "  result.{} = {}(value.{c_name});",
                    field.name,
                    c_to_cpp_fn(name)
                )
                .unwrap();
            }
            TypeRef::Struct { name, .. } => {
                writeln!(
                    out,
                    "  if (!try_{}(value.{c_name}, result.{})) return false;",
                    c_to_cpp_fn(name),
                    field.name
                )
                .unwrap();
            }
            TypeRef::Callback { .. } => {
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = c_release_user_data_param(&field.name);
                // Created unconditionally, so a NULL callback still releases.
                writeln!(
                    out,
                    "  auto {c_name}_holder = nativeapi::capi::UserData::Make(value.{user_data}, value.{release});"
                )
                .unwrap();
                writeln!(out, "  if (value.{c_name}) {{").unwrap();
                writeln!(out, "    auto callback = value.{c_name};").unwrap();
                writeln!(
                    out,
                    "    result.{} = [callback, holder = {c_name}_holder]() {{ if (!holder->revoked()) callback(holder->get()); }};",
                    field.name
                )
                .unwrap();
                writeln!(out, "  }}").unwrap();
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                writeln!(
                    out,
                    "  if (value.{c_name}) result.{} = std::string(value.{c_name});",
                    field.name
                )
                .unwrap();
            }
            TypeRef::Object { qualified_name, .. } => {
                writeln!(out, "  result.{} = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>(value.{c_name});\n  if (value.{c_name} && !result.{}) return false;", field.name, field.name).unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(out, "  if (value.{c_name}.count < 0 || (value.{c_name}.count && !value.{c_name}.items)) return false;\n  for (long i = 0; i < value.{c_name}.count; ++i) {{\n    if (!value.{c_name}.items[i]) return false;\n    result.{}.emplace_back(value.{c_name}.items[i]);\n  }}", field.name).unwrap();
            }
            TypeRef::Optional { .. } => {}
            _ => {
                writeln!(out, "  result.{} = value.{c_name};", field.name).unwrap();
            }
        }
    }
    writeln!(out, "  return true;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
    writeln!(
        out,
        "inline {} {}(const {}& value) {{",
        item.qualified_name,
        c_to_cpp_fn(&item.name),
        c_type_name(prefix, &item.name)
    )
    .unwrap();
    writeln!(out, "  {} result = {{}};", item.qualified_name).unwrap();
    writeln!(out, "  (void)try_{}(value, result);", c_to_cpp_fn(&item.name)).unwrap();
    writeln!(out, "  return result;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

// ---------------------------------------------------------------------------
// Method bodies
// ---------------------------------------------------------------------------

/// Locals the call site needs: resolved handles, converted containers, wrapped
/// callbacks. Returns false out of the function when a required handle is
/// stale, which is what makes an invalid handle safe rather than fatal.
fn render_param_bindings(
    out: &mut String,
    header: &Header,
    params: &[Param],
    prefix: &str,
    fail_return: &dyn Fn(&mut String, &str),
    indent: &str,
) {
    for param in params {
        let name = param.name.to_snake_case();
        match &param.ty {
            TypeRef::Object {
                name: type_name,
                qualified_name,
                shared,
            } => {
                writeln!(
                    out,
                    "{indent}auto {name}_cpp = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>({name});"
                )
                .unwrap();
                if header.stem == "clipboard" && *shared {
                    writeln!(out, "{indent}if ({name} && !{name}_cpp) {{").unwrap();
                    fail_return(out, &format!("{indent}  "));
                    writeln!(out, "{indent}}}").unwrap();
                }
                // A shared parameter may legitimately be null (clearing an icon,
                // for instance); a by-value one is about to be dereferenced.
                if !shared {
                    writeln!(out, "{indent}if (!{name}_cpp) {{").unwrap();
                    let _ = type_name;
                    fail_return(out, indent);
                    writeln!(out, "{indent}}}").unwrap();
                }
            }
            TypeRef::Struct {
                name: type_name,
                qualified_name,
            } => {
                writeln!(out, "{indent}{qualified_name} {name}_cpp = {{}};").unwrap();
                writeln!(
                    out,
                    "{indent}if (!try_{}({name}, {name}_cpp)) {{",
                    c_to_cpp_fn(type_name)
                )
                .unwrap();
                fail_return(out, &format!("{indent}  "));
                writeln!(out, "{indent}}}").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct {
                    name: type_name,
                    qualified_name,
                } = element.as_ref()
                else {
                    unreachable!()
                };
                writeln!(out, "{indent}if ({name}_count > 0 && !{name}) {{").unwrap();
                fail_return(out, &format!("{indent}  "));
                writeln!(out, "{indent}}}").unwrap();
                writeln!(out, "{indent}std::vector<{qualified_name}> {name}_cpp;").unwrap();
                writeln!(out, "{indent}{name}_cpp.reserve({name}_count);").unwrap();
                writeln!(out, "{indent}for (size_t i = 0; i < {name}_count; ++i) {{").unwrap();
                writeln!(out, "{indent}  {name}_cpp.emplace_back();").unwrap();
                writeln!(
                    out,
                    "{indent}  if (!try_{}({name}[i], {name}_cpp.back())) {{",
                    c_to_cpp_fn(type_name)
                )
                .unwrap();
                fail_return(out, &format!("{indent}    "));
                writeln!(out, "{indent}  }}").unwrap();
                writeln!(out, "{indent}}}").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                if header.stem == "clipboard" {
                    writeln!(
                        out,
                        "{indent}if ({name}.count < 0 || ({name}.count > 0 && !{name}.items)) {{"
                    )
                    .unwrap();
                    fail_return(out, &format!("{indent}  "));
                    writeln!(out, "{indent}}}").unwrap();
                    writeln!(out, "{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  if (!{name}.items[i]) {{").unwrap();
                    fail_return(out, &format!("{indent}    "));
                    writeln!(out, "{indent}  }}\n{indent}}}").unwrap();
                }
                writeln!(
                    out,
                    "{indent}std::vector<std::string> {name}_cpp;\n{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  {name}_cpp.emplace_back({name}.items[i] ? {name}.items[i] : \"\");\n{indent}}}"
                )
                .unwrap();
            }
            TypeRef::Map { .. } => {
                writeln!(
                    out,
                    "{indent}std::map<std::string, std::string> {name}_cpp;\n{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  {name}_cpp[{name}.entries[i].key ? {name}.entries[i].key : \"\"] =\n{indent}      {name}.entries[i].value ? {name}.entries[i].value : \"\";\n{indent}}}"
                )
                .unwrap();
            }
            TypeRef::Optional { inner } => {
                render_optional_binding(out, &name, inner, fail_return, indent)
            }
            TypeRef::Callback { params: args } => {
                render_callback_binding(out, &name, args, indent, /* optional */ false);
            }
            _ => {}
        }
    }
    let _ = (header, prefix);
}

fn render_optional_binding(
    out: &mut String,
    name: &str,
    inner: &TypeRef,
    fail_return: &dyn Fn(&mut String, &str),
    indent: &str,
) {
    match inner {
        TypeRef::String => {
            writeln!(
                out,
                "{indent}std::optional<std::string> {name}_cpp;\n{indent}if ({name}) {{\n{indent}  {name}_cpp = std::string({name});\n{indent}}}"
            )
            .unwrap();
        }
        TypeRef::Object { qualified_name, .. } => {
            writeln!(
                out,
                "{indent}auto {name}_cpp = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>({name});"
            )
            .unwrap();
        }
        TypeRef::Struct {
            name: type_name,
            qualified_name,
        } => {
            writeln!(out, "{indent}std::optional<{qualified_name}> {name}_cpp;").unwrap();
            writeln!(out, "{indent}if ({name}) {{").unwrap();
            writeln!(out, "{indent}  {qualified_name} {name}_value = {{}};").unwrap();
            writeln!(
                out,
                "{indent}  if (!try_{}(*{name}, {name}_value)) {{",
                c_to_cpp_fn(type_name)
            )
            .unwrap();
            fail_return(out, &format!("{indent}    "));
            writeln!(out, "{indent}  }}").unwrap();
            writeln!(out, "{indent}  {name}_cpp = std::move({name}_value);").unwrap();
            writeln!(out, "{indent}}}").unwrap();
        }
        TypeRef::Callback { params } => {
            render_callback_binding(out, name, params, indent, /* optional */ true);
        }
        _ => {}
    }
}

/// Takes ownership of each callback's `user_data` before anything can fail, so
/// every early return still releases it (see `user_data.h`).
fn render_user_data_holders(out: &mut String, params: &[Param]) {
    for param in params.iter().filter(|param| is_callback(&param.ty)) {
        let name = param.name.to_snake_case();
        writeln!(
            out,
            "  auto {name}_holder = nativeapi::capi::UserData::Make({}, {});",
            codegen_shared::naming::c_user_data_param(&param.name),
            c_release_user_data_param(&param.name)
        )
        .unwrap();
    }
}

/// Wraps a C function pointer plus its `user_data` holder into the
/// `std::function` the C++ API expects.
fn render_callback_binding(
    out: &mut String,
    name: &str,
    params: &[TypeRef],
    indent: &str,
    optional: bool,
) {
    if callback_has_payload(params) {
        render_payload_callback(out, name, params, indent);
        return;
    }
    let user_data = format!("{name}_holder->get()");
    let holder = format!("{name}_holder");
    let args: Vec<String> = params
        .iter()
        .enumerate()
        .map(|(index, _)| format!("arg{index}"))
        .collect();
    let lambda_params: Vec<String> = params
        .iter()
        .enumerate()
        .map(|(index, ty)| format!("{} arg{index}", cpp_lambda_param(ty)))
        .collect();

    if optional {
        writeln!(
            out,
            "{indent}std::optional<std::function<void({})>> {name}_cpp;",
            params
                .iter()
                .map(cpp_lambda_param)
                .collect::<Vec<_>>()
                .join(", ")
        )
        .unwrap();
        writeln!(out, "{indent}if ({name}) {{").unwrap();
        writeln!(
            out,
            "{indent}  {name}_cpp = [{name}, {holder}]({}) {{ if (!{holder}->revoked()) {name}({}); }};",
            lambda_params.join(", "),
            args.iter()
                .cloned()
                .chain(std::iter::once(user_data.clone()))
                .collect::<Vec<_>>()
                .join(", ")
        )
        .unwrap();
        writeln!(out, "{indent}}}").unwrap();
        return;
    }

    writeln!(
        out,
        "{indent}std::function<void({})> {name}_cpp;",
        params
            .iter()
            .map(cpp_lambda_param)
            .collect::<Vec<_>>()
            .join(", ")
    )
    .unwrap();
    writeln!(out, "{indent}if ({name}) {{").unwrap();
    writeln!(
        out,
        "{indent}  {name}_cpp = [{name}, {holder}]({}) {{ if (!{holder}->revoked()) {name}({}); }};",
        lambda_params.join(", "),
        args.iter()
            .cloned()
            .chain(std::iter::once(user_data.clone()))
            .collect::<Vec<_>>()
            .join(", ")
    )
    .unwrap();
    writeln!(out, "{indent}}}").unwrap();
}

/// C++ spelling of a callback argument. The callback receives the same C types
/// the function pointer declares, so no conversion happens at the boundary.
fn cpp_lambda_param(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Bool => "bool".to_string(),
        TypeRef::Int { name } => name.clone(),
        TypeRef::Float { name } => name.clone(),
        _ => "int".to_string(),
    }
}

fn render_c_method(
    out: &mut String,
    header: &Header,
    class: &Class,
    method: &Method,
    prefix: &str,
) {
    let symbol = c_method_symbol(prefix, class, method);
    let instance = class.is_instance() && !method.is_static;

    writeln!(
        out,
        "{} {}({}) {{",
        c_return_type(&method.return_type, prefix),
        symbol,
        c_params(method, Some(class), prefix)
    )
    .unwrap();

    let return_type = method.return_type.clone();
    let header_ref = header;
    let fail = move |out: &mut String, indent: &str| {
        render_c_default_return(out, header_ref, &return_type, prefix, indent);
    };

    render_user_data_holders(out, &method.params);
    if instance {
        let self_param = c_self_param(class);
        writeln!(
            out,
            "  auto self = nativeapi::HandleTable::GetInstance().Resolve<{}>({self_param});",
            class.qualified_name
        )
        .unwrap();
        writeln!(out, "  if (!self) {{").unwrap();
        fail(out, "  ");
        writeln!(out, "  }}").unwrap();
    }

    writeln!(out, "  try {{").unwrap();
    render_param_bindings(out, header, &method.params, prefix, &fail, "    ");

    let receiver = if instance {
        "self->".to_string()
    } else if class.is_singleton() {
        format!("{}::GetInstance().", class.qualified_name)
    } else {
        format!("{}::", class.qualified_name)
    };
    let call = format!("{receiver}{}({})", method.name, c_call_args(method));

    render_return(out, &method.return_type, &call, prefix, "    ");

    render_catch(out, &symbol, &fail);
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// Emits the `return` for one call, converting the C++ result to its C form.
fn render_return(out: &mut String, ty: &TypeRef, call: &str, prefix: &str, indent: &str) {
    match ty {
        TypeRef::Void => {
            writeln!(out, "{indent}{call};").unwrap();
            writeln!(out, "{indent}return;").unwrap();
        }
        TypeRef::String => {
            writeln!(out, "{indent}return {STRING_DUP_FN}({call});").unwrap();
        }
        TypeRef::Struct { name, .. } => {
            writeln!(out, "{indent}const auto cpp_result = {call};").unwrap();
            writeln!(out, "{indent}return {}(cpp_result);", cpp_to_c_fn(name)).unwrap();
        }
        TypeRef::Enum { name, .. } => {
            writeln!(out, "{indent}return {}({call});", cpp_to_c_fn(name)).unwrap();
        }
        // Both shapes end up owning a `shared_ptr` in the handle table; a
        // by-value result just has to be moved into one first.
        TypeRef::Object {
            qualified_name,
            shared,
            ..
        } => {
            if *shared {
                writeln!(
                    out,
                    "{indent}return nativeapi::HandleTable::GetInstance().Insert({call});"
                )
                .unwrap();
            } else {
                writeln!(
                    out,
                    "{indent}return nativeapi::HandleTable::GetInstance().Insert(\n{indent}    std::make_shared<{qualified_name}>({call}));"
                )
                .unwrap();
            }
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(out, "{indent}return {STRING_LIST_DUP_FN}({call});").unwrap();
        }
        TypeRef::Vector { element } => {
            render_c_list_return(out, element, prefix, call, indent);
        }
        TypeRef::Map { .. } => {
            writeln!(out, "{indent}return {STRING_MAP_DUP_FN}({call});").unwrap();
        }
        TypeRef::Optional { inner } => match inner.as_ref() {
            TypeRef::String => {
                writeln!(out, "{indent}const auto cpp_result = {call};").unwrap();
                writeln!(
                    out,
                    "{indent}return cpp_result ? (cpp_result->empty() ? new char[1]{{0}} : {STRING_DUP_FN}(*cpp_result)) : nullptr;"
                )
                .unwrap();
            }
            TypeRef::Object { .. } => {
                writeln!(out, "{indent}const auto cpp_result = {call};").unwrap();
                writeln!(
                    out,
                    "{indent}return cpp_result\n{indent}    ? nativeapi::HandleTable::GetInstance().Insert(*cpp_result)\n{indent}    : 0;"
                )
                .unwrap();
            }
            _ => writeln!(out, "{indent}return {call};").unwrap(),
        },
        _ => {
            writeln!(out, "{indent}return {call};").unwrap();
        }
    }
}

/// `std::vector<Display>` -> `native_display_list_t` of fresh handles.
fn render_c_list_return(
    out: &mut String,
    element: &TypeRef,
    prefix: &str,
    call: &str,
    indent: &str,
) {
    if let TypeRef::Enum { name, .. } = element {
        writeln!(out, "{indent}const auto items = {call};").unwrap();
        writeln!(out, "{indent}return to_c_{name}_list(items);").unwrap();
        return;
    }
    let (name, qualified_name, shared) = match element {
        TypeRef::Object {
            name,
            qualified_name,
            shared,
        } => (name, qualified_name, *shared),
        _ => return,
    };
    let list_type = c_list_type_name(prefix, name);
    let handle = c_type_name(prefix, name);
    let field = c_list_field(name);

    writeln!(out, "{indent}const auto items = {call};").unwrap();
    writeln!(out, "{indent}{list_type} list = {{}};").unwrap();
    writeln!(out, "{indent}if (items.empty()) {{").unwrap();
    writeln!(out, "{indent}  return list;").unwrap();
    writeln!(out, "{indent}}}").unwrap();
    writeln!(
        out,
        "{indent}list.{field} = new (std::nothrow) {handle}[items.size()]();"
    )
    .unwrap();
    writeln!(out, "{indent}if (!list.{field}) {{").unwrap();
    writeln!(out, "{indent}  return list;").unwrap();
    writeln!(out, "{indent}}}").unwrap();
    writeln!(out, "{indent}size_t inserted = 0;").unwrap();
    writeln!(out, "{indent}try {{").unwrap();
    writeln!(out, "{indent}  for (size_t i = 0; i < items.size(); ++i) {{").unwrap();
    if shared {
        writeln!(
            out,
            "{indent}    list.{field}[i] = nativeapi::HandleTable::GetInstance().Insert(items[i]);"
        )
        .unwrap();
    } else {
        writeln!(
            out,
            "{indent}    list.{field}[i] = nativeapi::HandleTable::GetInstance().Insert(\n{indent}        std::make_shared<{qualified_name}>(items[i]));"
        )
        .unwrap();
    }
    writeln!(out, "{indent}    ++inserted;").unwrap();
    writeln!(out, "{indent}  }}").unwrap();
    writeln!(out, "{indent}}} catch (...) {{").unwrap();
    writeln!(out, "{indent}  for (size_t i = 0; i < inserted; ++i) {{").unwrap();
    writeln!(
        out,
        "{indent}    nativeapi::HandleTable::GetInstance().Release(list.{field}[i]);"
    )
    .unwrap();
    writeln!(out, "{indent}  }}").unwrap();
    writeln!(out, "{indent}  delete[] list.{field};").unwrap();
    writeln!(out, "{indent}  list.{field} = nullptr;").unwrap();
    writeln!(out, "{indent}  list.count = 0;").unwrap();
    writeln!(out, "{indent}  throw;").unwrap();
    writeln!(out, "{indent}}}").unwrap();
    writeln!(out, "{indent}list.count = static_cast<long>(items.size());").unwrap();
    writeln!(out, "{indent}return list;").unwrap();
}

/// Closes a `try` block: logs the escaped exception through the internal
/// logger (off unless NATIVEAPI_LOG is set) and returns the failure value.
fn render_catch(out: &mut String, symbol: &str, fail: &dyn Fn(&mut String, &str)) {
    writeln!(out, "  }} catch (const std::exception& e) {{").unwrap();
    writeln!(
        out,
        "    NATIVEAPI_LOG_ERROR(\"CApi\", \"{symbol}: unexpected exception: \" << e.what());"
    )
    .unwrap();
    fail(out, "  ");
    writeln!(out, "  }} catch (...) {{").unwrap();
    writeln!(
        out,
        "    NATIVEAPI_LOG_ERROR(\"CApi\", \"{symbol}: unexpected exception\");"
    )
    .unwrap();
    fail(out, "  ");
    writeln!(out, "  }}").unwrap();
}

fn render_c_default_return(
    out: &mut String,
    header: &Header,
    ty: &TypeRef,
    prefix: &str,
    indent: &str,
) {
    match ty {
        TypeRef::Void => writeln!(out, "{indent}  return;").unwrap(),
        TypeRef::Bool => writeln!(out, "{indent}  return false;").unwrap(),
        TypeRef::Int { .. } | TypeRef::Float { .. } => {
            writeln!(out, "{indent}  return 0;").unwrap()
        }
        TypeRef::Object { .. } => writeln!(out, "{indent}  return 0;").unwrap(),
        TypeRef::Enum { name, .. } => {
            let fallback = header
                .enums
                .iter()
                .find(|item| item.name == *name)
                .and_then(|item| {
                    item.variants
                        .first()
                        .map(|variant| c_enum_variant(prefix, item, &variant.name))
                })
                .unwrap_or_else(|| "0".to_string());
            writeln!(
                out,
                "{indent}  return ({}){};",
                c_type_name(prefix, name),
                fallback
            )
            .unwrap();
        }
        TypeRef::Struct { name, .. } => {
            writeln!(
                out,
                "{indent}  {} result = {{}};",
                c_type_name(prefix, name)
            )
            .unwrap();
            if let Some(item) = header.structs.iter().find(|item| item.name == *name) {
                for field in &item.fields {
                    match field.name.as_str() {
                        "success" if matches!(field.ty, TypeRef::Bool) => {
                            writeln!(out, "{indent}  result.success = false;").unwrap();
                        }
                        _ => {}
                    }
                }
            }
            writeln!(out, "{indent}  return result;").unwrap();
        }
        TypeRef::Vector { element } => {
            let list_type = match element.as_ref() {
                TypeRef::Object { name, .. } | TypeRef::Enum { name, .. } => {
                    c_list_type_name(prefix, name)
                }
                TypeRef::String => STRING_LIST_TYPE.to_string(),
                _ => "void*".to_string(),
            };
            writeln!(out, "{indent}  {list_type} empty = {{}};").unwrap();
            writeln!(out, "{indent}  return empty;").unwrap();
        }
        TypeRef::Map { .. } => {
            writeln!(out, "{indent}  {STRING_MAP_TYPE} empty = {{}};").unwrap();
            writeln!(out, "{indent}  return empty;").unwrap();
        }
        TypeRef::Optional { inner } => render_c_default_return(out, header, inner, prefix, indent),
        TypeRef::Alias { underlying, .. } => {
            render_c_default_return(out, header, underlying, prefix, indent)
        }
        TypeRef::String | TypeRef::CString | TypeRef::RawPointer | TypeRef::Callback { .. } => {
            writeln!(out, "{indent}  return nullptr;").unwrap()
        }
        TypeRef::Unsupported { .. } => writeln!(out, "{indent}  return {{}};").unwrap(),
    }
}

fn c_ctor_params(class: &Class, ctor: &Constructor, prefix: &str) -> String {
    let params = c_param_list(
        &ctor.params,
        prefix,
        &class.name,
        &ctor_member_name(class, ctor),
    );
    if params.is_empty() {
        return "void".to_string();
    }
    params.join(", ")
}

fn render_c_constructor(out: &mut String, class: &Class, ctor: &Constructor, prefix: &str) {
    let symbol = c_constructor_symbol(prefix, class, ctor);
    writeln!(
        out,
        "{} {symbol}({}) {{",
        c_type_name(prefix, &class.name),
        c_ctor_params(class, ctor, prefix)
    )
    .unwrap();
    render_user_data_holders(out, &ctor.params);
    writeln!(out, "  try {{").unwrap();
    let fail = |out: &mut String, indent: &str| {
        writeln!(out, "{indent}  return 0;").unwrap();
    };
    render_param_bindings(out, &empty_header(), &ctor.params, prefix, &fail, "    ");
    writeln!(
        out,
        "    return nativeapi::HandleTable::GetInstance().Insert(\n        std::make_shared<{}>({}));",
        class.qualified_name,
        ctor_call_args(ctor)
    )
    .unwrap();
    render_catch(out, &symbol, &|out: &mut String, indent: &str| {
        writeln!(out, "{indent}  return 0;").unwrap();
    });
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn ctor_call_args(ctor: &Constructor) -> String {
    ctor.params
        .iter()
        .map(|param| cpp_argument_expr(&param.ty, &param.name))
        .collect::<Vec<_>>()
        .join(", ")
}

fn render_c_handle_functions(out: &mut String, class: &Class, listed: bool, prefix: &str) {
    let handle = c_type_name(prefix, &class.name);
    let self_param = c_self_param(class);
    let cpp = &class.qualified_name;
    let list_type = c_list_type_name(prefix, &class.name);
    let field = c_list_field(&class.name);

    if class.native_object {
        writeln!(
            out,
            "void* {}({handle} {self_param}) {{",
            c_native_object_symbol(prefix, &class.name)
        )
        .unwrap();
        writeln!(
            out,
            "  auto self = nativeapi::HandleTable::GetInstance().Resolve<{cpp}>({self_param});"
        )
        .unwrap();
        writeln!(out, "  if (!self) {{").unwrap();
        writeln!(out, "    return nullptr;").unwrap();
        writeln!(out, "  }}").unwrap();
        writeln!(out, "  return self->GetNativeObject();").unwrap();
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }

    writeln!(
        out,
        "void {}({handle} {self_param}) {{",
        c_free_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(
        out,
        "  // The table invalidates the handle itself, so releasing an unknown or"
    )
    .unwrap();
    writeln!(
        out,
        "  // already-released one is a no-op rather than a double free."
    )
    .unwrap();
    writeln!(
        out,
        "  nativeapi::HandleTable::GetInstance().Release({self_param});"
    )
    .unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    if !listed {
        return;
    }

    writeln!(
        out,
        "void {}({list_type}* list) {{",
        c_list_free_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "  if (!list || !list->{field}) {{").unwrap();
    writeln!(out, "    return;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "  for (long i = 0; i < list->count; ++i) {{").unwrap();
    writeln!(
        out,
        "    nativeapi::HandleTable::GetInstance().Release(list->{field}[i]);"
    )
    .unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "  delete[] list->{field};").unwrap();
    writeln!(out, "  list->{field} = nullptr;").unwrap();
    writeln!(out, "  list->count = 0;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "void {}({list_type}* list) {{",
        c_list_release_symbol(prefix, &class.name)
    )
    .unwrap();
    writeln!(out, "  if (!list) {{").unwrap();
    writeln!(out, "    return;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "  delete[] list->{field};").unwrap();
    writeln!(out, "  list->{field} = nullptr;").unwrap();
    writeln!(out, "  list->count = 0;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// Struct constants, static factories and const accessors.
fn render_struct_api(out: &mut String, item: &Struct, prefix: &str) {
    let c_name = c_type_name(prefix, &item.name);

    for constant in &item.constants {
        writeln!(
            out,
            "const {c_name} {} = {}({}::{constant});",
            c_struct_constant(prefix, &item.name, constant),
            cpp_to_c_fn(&item.name),
            item.qualified_name
        )
        .unwrap();
        writeln!(out).unwrap();
    }

    for method in &item.methods {
        let symbol = c_struct_method_symbol(prefix, item, method);
        writeln!(
            out,
            "{} {symbol}({}) {{",
            c_return_type(&method.return_type, prefix),
            c_struct_method_params(item, method, prefix)
        )
        .unwrap();
        writeln!(out, "  try {{").unwrap();
        let receiver = if method.is_static {
            format!("{}::", item.qualified_name)
        } else {
            writeln!(
                out,
                "    const auto self = {}({});",
                c_to_cpp_fn(&item.name),
                item.name.to_snake_case()
            )
            .unwrap();
            "self.".to_string()
        };
        let scratch = empty_header();
        let return_type = method.return_type.clone();
        let fail = |out: &mut String, indent: &str| {
            render_c_default_return(out, &scratch, &return_type, prefix, indent);
        };
        render_param_bindings(out, &scratch, &method.params, prefix, &fail, "    ");
        let call = format!("{receiver}{}({})", method.name, c_call_args(method));
        render_return(out, &method.return_type, &call, prefix, "    ");
        render_catch(out, &symbol, &fail);
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }

    render_c_free(out, item, prefix);
}

fn render_c_free(out: &mut String, item: &Struct, prefix: &str) {
    writeln!(
        out,
        "void {}({}* value) {{",
        c_free_symbol(prefix, &item.name),
        c_type_name(prefix, &item.name)
    )
    .unwrap();
    writeln!(out, "  if (!value) {{").unwrap();
    writeln!(out, "    return;").unwrap();
    writeln!(out, "  }}").unwrap();
    for field in &item.fields {
        release_value(
            out,
            &field.ty,
            &format!("value->{}", field.name.to_snake_case()),
            "  ",
            prefix,
        );
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

// ---------------------------------------------------------------------------
// Event bridging
// ---------------------------------------------------------------------------

fn render_listener_impl(out: &mut String, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let callback_type = c_event_callback_type(prefix, &group.name);
    let event_type = c_type_name(prefix, &group.name);
    let receiver_param = listener_receiver_param(class, prefix);
    let instance = class.is_instance();

    // add_listener
    writeln!(
        out,
        "{LISTENER_ID_TYPE} {}({receiver_param}{callback_type} callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data) {{",
        c_add_listener_symbol(prefix, &class.name)
    )
    .unwrap();
    // First, so every failure below still releases user_data.
    writeln!(
        out,
        "  auto holder = nativeapi::capi::UserData::Make(user_data, release_user_data);"
    )
    .unwrap();
    writeln!(out, "  if (!callback) {{").unwrap();
    writeln!(out, "    return 0;").unwrap();
    writeln!(out, "  }}").unwrap();
    let receiver = render_emitter_receiver(out, class, instance, "  ", "0");
    writeln!(out, "  try {{").unwrap();
    writeln!(
        out,
        "    return static_cast<{LISTENER_ID_TYPE}>({receiver}AddListener<{}>(",
        group.qualified_name
    )
    .unwrap();
    writeln!(
        out,
        "        [callback, holder](const {}& event) {{",
        group.qualified_name
    )
    .unwrap();
    writeln!(out, "          if (holder->revoked()) return;").unwrap();
    writeln!(out, "          {event_type} c_event = {{}};").unwrap();
    writeln!(out, "          struct EventGuard {{").unwrap();
    writeln!(out, "            {event_type}* value;").unwrap();
    writeln!(
        out,
        "            ~EventGuard() {{ {}(value); }}",
        cpp_event_releaser(&group.name)
    )
    .unwrap();
    writeln!(out, "          }} guard{{&c_event}};").unwrap();
    writeln!(
        out,
        "          if (!{}(event, &c_event)) {{",
        cpp_event_converter(&group.name)
    )
    .unwrap();
    writeln!(out, "            return;").unwrap();
    writeln!(out, "          }}").unwrap();
    writeln!(out, "          callback(&c_event, holder->get());").unwrap();
    writeln!(out, "        }}));").unwrap();
    writeln!(out, "  }} catch (...) {{").unwrap();
    writeln!(out, "    return 0;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    render_async_listener_impl(out, group, class, prefix);

    // remove_listener
    writeln!(
        out,
        "bool {}({receiver_param}{LISTENER_ID_TYPE} listener_id) {{",
        c_remove_listener_symbol(prefix, &class.name)
    )
    .unwrap();
    let receiver = render_emitter_receiver(out, class, instance, "  ", "false");
    writeln!(out, "  try {{").unwrap();
    writeln!(
        out,
        "    return {receiver}RemoveListener(static_cast<size_t>(listener_id));"
    )
    .unwrap();
    writeln!(out, "  }} catch (...) {{").unwrap();
    writeln!(out, "    return false;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_async_listener_impl(out: &mut String, group: &EventGroup, class: &Class, prefix: &str) {
    let callback = c_event_callback_type(prefix, &group.name);
    let event_type = c_type_name(prefix, &group.name);
    let receiver_param = listener_receiver_param(class, prefix);
    writeln!(out, "{LISTENER_ID_TYPE} {}_async({receiver_param}{callback}_async callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data) {{", c_add_listener_symbol(prefix, &class.name)).unwrap();
    out.push_str("  auto holder = nativeapi::capi::UserData::Make(user_data, release_user_data);\n  if (!callback) return 0;\n");
    let receiver = render_emitter_receiver(out, class, class.is_instance(), "  ", "0");
    out.push_str("  try {\n    auto registration = std::make_shared<nativeapi::capi::EventDeliveryRegistration>(holder);\n");
    writeln!(
        out,
        "    return static_cast<{LISTENER_ID_TYPE}>(nativeapi::detail::EventListenerDispatch::AddListener<{}>({},",
        group.qualified_name,
        if class.is_instance() { "*self".to_string() } else { receiver.trim_end_matches('.').to_string() }
    )
    .unwrap();
    writeln!(
        out,
        "        [callback, registration](const {}& event) {{",
        group.qualified_name
    )
    .unwrap();
    // A revoked listener casts no vote: its runtime can no longer answer one.
    out.push_str("          if (registration->context->holder->revoked()) return;\n");
    out.push_str("          std::shared_ptr<nativeapi::EventRequest> request;\n");
    // Requests are discovered from the IR, rather than hard-coded emitter names.
    for field in &group.common {
        if matches!(&field.ty, TypeRef::Object { name, shared: true, .. } if name == "EventRequest")
        {
            writeln!(out, "          request = event.Get{}();", field.name).unwrap();
        }
    }
    for variant in &group.variants {
        for field in &variant.fields {
            if matches!(&field.ty, TypeRef::Object { name, shared: true, .. } if name == "EventRequest")
            {
                writeln!(out, "          if (const auto* typed = dynamic_cast<const {}*>(&event)) request = typed->Get{}();", variant.qualified_name, field.name).unwrap();
            }
        }
    }
    out.push_str(
        "          auto vote = request && request->IsCancelable() ? request->Defer() : nullptr;\n",
    );
    writeln!(out, "          {prefix}event_delivery_t delivery = 0;").unwrap();
    out.push_str("          try {\n");
    writeln!(out, "            auto payload = std::shared_ptr<{event_type}>(new {event_type}{{}}, []({event_type}* value) {{ {}(value); delete value; }});", cpp_event_releaser(&group.name)).unwrap();
    writeln!(
        out,
        "            if (!{}(event, payload.get())) {{ if (request) request->Cancel(); return; }}",
        cpp_event_converter(&group.name)
    )
    .unwrap();
    out.push_str("            auto* event_pointer = payload.get();\n            auto lease = std::make_shared<nativeapi::capi::EventDelivery>(registration->context, std::move(payload), std::move(vote));\n            delivery = nativeapi::HandleTable::GetInstance().Insert(lease);\n            callback(event_pointer, delivery, registration->context->holder->get());\n          } catch (...) {\n            if (request) request->Cancel();\n");
    writeln!(
        out,
        "            if (delivery) {prefix}event_delivery_complete(delivery, false);"
    )
    .unwrap();
    out.push_str("          }\n        }, registration->context->active));\n  } catch (...) {\n    return 0;\n  }\n}\n\n");
}

/// Emits the lines that produce the emitter and returns the receiver prefix.
fn render_emitter_receiver(
    out: &mut String,
    class: &Class,
    instance: bool,
    indent: &str,
    fail_value: &str,
) -> String {
    if !instance {
        return format!("{}::GetInstance().", class.qualified_name);
    }
    let self_param = c_self_param(class);
    writeln!(
        out,
        "{indent}auto self = nativeapi::HandleTable::GetInstance().Resolve<{}>({self_param});",
        class.qualified_name
    )
    .unwrap();
    writeln!(out, "{indent}if (!self) {{").unwrap();
    writeln!(out, "{indent}  return {fail_value};").unwrap();
    writeln!(out, "{indent}}}").unwrap();
    "self->".to_string()
}

/// The C++ -> C converter for an event hierarchy, plus its releaser.
fn render_event_bridge(out: &mut String, group: &EventGroup, prefix: &str) {
    let c_name = c_type_name(prefix, &group.name);

    writeln!(
        out,
        "bool {}(const {}& event, {c_name}* out) {{",
        cpp_event_converter(&group.name),
        group.qualified_name
    )
    .unwrap();
    writeln!(out, "  if (!out) {{").unwrap();
    writeln!(out, "    return false;").unwrap();
    writeln!(out, "  }}").unwrap();
    writeln!(out, "  *out = {c_name}{{}};").unwrap();
    for field in &group.common {
        render_event_field_assign(out, "out->", "event.", field, "  ");
    }
    for variant in &group.variants {
        writeln!(
            out,
            "  if (const auto* typed = dynamic_cast<const {}*>(&event)) {{",
            variant.qualified_name
        )
        .unwrap();
        writeln!(
            out,
            "    out->type = {};",
            c_event_variant(prefix, &group.name, &variant.discriminant)
        )
        .unwrap();
        let target = format!(
            "out->data.{}.",
            c_event_variant_field(&variant.discriminant)
        );
        for field in &variant.fields {
            render_event_field_assign(out, &target, "typed->", field, "    ");
        }
        if variant.fields.is_empty() {
            writeln!(out, "    (void)typed;").unwrap();
        }
        writeln!(out, "    return true;").unwrap();
        writeln!(out, "  }}").unwrap();
    }
    writeln!(out, "  return false;").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "void {}({c_name}* value) {{",
        cpp_event_releaser(&group.name)
    )
    .unwrap();
    writeln!(out, "  if (!value) {{").unwrap();
    writeln!(out, "    return;").unwrap();
    writeln!(out, "  }}").unwrap();
    for field in &group.common {
        render_event_field_release(out, "value->", field, "  ");
    }
    for variant in &group.variants {
        if variant.fields.iter().all(|field| !event_field_owns(field)) {
            continue;
        }
        writeln!(
            out,
            "  if (value->type == {}) {{",
            c_event_variant(prefix, &group.name, &variant.discriminant)
        )
        .unwrap();
        let target = format!(
            "value->data.{}.",
            c_event_variant_field(&variant.discriminant)
        );
        for field in &variant.fields {
            render_event_field_release(out, &target, field, "    ");
        }
        writeln!(out, "  }}").unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn render_event_field_assign(
    out: &mut String,
    target: &str,
    source: &str,
    field: &Field,
    indent: &str,
) {
    let name = field.name.to_snake_case();
    let getter = format!("{source}Get{}()", field.name);
    match &field.ty {
        TypeRef::String => {
            writeln!(out, "{indent}{target}{name} = {STRING_DUP_FN}({getter});").unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(
                out,
                "{indent}{target}{name} = {STRING_LIST_DUP_FN}({getter});"
            )
            .unwrap();
        }
        TypeRef::Enum {
            name: type_name, ..
        }
        | TypeRef::Struct {
            name: type_name, ..
        } => {
            writeln!(
                out,
                "{indent}{target}{name} = {}({getter});",
                cpp_to_c_fn(type_name)
            )
            .unwrap();
        }
        TypeRef::Object {
            qualified_name,
            shared,
            ..
        } => {
            // The handle lives only as long as the callback; the releaser drops
            // it right after, so a listener that wants to keep it must resolve
            // and re-insert on its own.
            if *shared {
                writeln!(
                    out,
                    "{indent}{target}{name} = nativeapi::HandleTable::GetInstance().Insert({getter});"
                )
                .unwrap();
            } else {
                writeln!(
                    out,
                    "{indent}{target}{name} = nativeapi::HandleTable::GetInstance().Insert(\n{indent}    std::make_shared<{qualified_name}>({getter}));"
                )
                .unwrap();
            }
        }
        _ => {
            writeln!(out, "{indent}{target}{name} = {getter};").unwrap();
        }
    }
}

fn render_event_field_release(out: &mut String, target: &str, field: &Field, indent: &str) {
    let name = field.name.to_snake_case();
    match &field.ty {
        TypeRef::String => {
            writeln!(out, "{indent}{STRING_FREE_FN}({target}{name});").unwrap();
            writeln!(out, "{indent}{target}{name} = nullptr;").unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(out, "{indent}{STRING_LIST_FREE_FN}(&{target}{name});").unwrap();
        }
        TypeRef::Object { .. } => {
            writeln!(
                out,
                "{indent}nativeapi::HandleTable::GetInstance().Release({target}{name});"
            )
            .unwrap();
            writeln!(out, "{indent}{target}{name} = 0;").unwrap();
        }
        _ => {}
    }
}

fn event_field_owns(field: &Field) -> bool {
    match &field.ty {
        TypeRef::String | TypeRef::Object { .. } => true,
        TypeRef::Vector { element } => matches!(element.as_ref(), TypeRef::String),
        _ => false,
    }
}

/// Returns true if any signature uses the shared string containers.
fn header_uses_string_containers(header: &Header) -> bool {
    let is_container = |ty: &TypeRef| {
        matches!(ty, TypeRef::Map { .. })
            || matches!(ty, TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String))
    };
    header.classes.iter().any(|class| {
        class.methods.iter().any(|method| {
            is_container(&method.return_type) || method.params.iter().any(|p| is_container(&p.ty))
        }) || class
            .constructors
            .iter()
            .any(|ctor| ctor.params.iter().any(|p| is_container(&p.ty)))
    })
}

/// Returns true if any signature takes a `std::vector<Struct>` input parameter
/// (which expands to `(const T* items, size_t count)` and requires `<stddef.h>`).
fn header_uses_struct_vector_params(header: &Header) -> bool {
    let has_param = |params: &[Param]| params.iter().any(|p| struct_vector_element(&p.ty).is_some());
    header.classes.iter().any(|class| {
        class.methods.iter().any(|method| has_param(&method.params))
            || class.constructors.iter().any(|ctor| has_param(&ctor.params))
    }) || header
        .structs
        .iter()
        .any(|item| item.methods.iter().any(|method| has_param(&method.params)))
}

#[cfg(test)]
mod tests {
    use super::*;
    use codegen_shared::ir::EnumVariant;

    #[test]
    fn nested_pod_cleanup_has_a_declared_noop_releaser() {
        let rectangle = Struct {
            name: "Rectangle".into(), qualified_name: "nativeapi::Rectangle".into(),
            fields: vec![Field { name: "width".into(), ty: TypeRef::Float { name: "double".into() } }],
            methods: vec![], constants: vec![],
        };
        let options = Struct {
            name: "CaptureOptions".into(), qualified_name: "nativeapi::CaptureOptions".into(),
            fields: vec![Field { name: "crop".into(), ty: TypeRef::Struct {
                name: "Rectangle".into(), qualified_name: "nativeapi::Rectangle".into(),
            } }], methods: vec![], constants: vec![],
        };
        let mut declaration = String::new();
        render_struct_api_decl(&mut declaration, &rectangle, "native_");
        assert!(declaration.contains("void native_rectangle_free(native_rectangle_t* value)"));
        let mut implementation = String::new();
        render_struct_api(&mut implementation, &rectangle, "native_");
        render_struct_api(&mut implementation, &options, "native_");
        assert!(implementation.contains("void native_rectangle_free(native_rectangle_t* value)"));
        assert!(implementation.contains("native_rectangle_free(&value->crop)"));
    }

    #[test]
    fn complex_callbacks_lease_copied_payload_and_preserve_empty_optional_strings() {
        let params = vec![
            TypeRef::Bool,
            TypeRef::Optional {
                inner: Box::new(TypeRef::String),
            },
        ];
        let mut out = String::new();
        render_payload_callback(&mut out, "callback", &params, "");
        assert!(out.contains("std::optional<std::string>"));
        assert!(out.contains("new char[1]{0}"));
        assert!(out.contains("EventDeliveryContext>(holder)"));
        assert!(out.contains("holder->revoked()"));
        assert!(out.contains("delivery, holder->get()"));
        assert!(out.contains("free_c_str(value->arg1)"));
        let image = TypeRef::Object {
            name: "Image".into(),
            shared: true,
            qualified_name: "nativeapi::Image".into(),
        };
        assert_eq!(
            cpp_payload_type(&image),
            "std::shared_ptr<nativeapi::Image>"
        );
    }

    #[test]
    fn clipboard_struct_conversion_preserves_absence_and_owned_fields() {
        let item = Struct {
            name: "ClipboardData".into(),
            qualified_name: "nativeapi::ClipboardData".into(),
            fields: vec![
                Field {
                    name: "text".into(),
                    ty: TypeRef::Optional {
                        inner: Box::new(TypeRef::String),
                    },
                },
                Field {
                    name: "image".into(),
                    ty: TypeRef::Object {
                        name: "Image".into(),
                        qualified_name: "nativeapi::Image".into(),
                        shared: true,
                    },
                },
                Field {
                    name: "file_paths".into(),
                    ty: TypeRef::Vector {
                        element: Box::new(TypeRef::String),
                    },
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        assert!(codegen_shared::naming::struct_has_owned_fields(&item));
        let mut out = String::new();
        render_c_struct_converter(&mut out, &item, "native_");
        render_cpp_struct_converter(&mut out, &item, "native_");
        assert!(out.contains("new char[1]{0}"));
        assert!(out.contains("if (value.text) result.text"));
        assert!(out.contains("Insert(value.image)"));
        assert!(out.contains("try_to_cpp_clipboard_data"));
        assert!(out.contains("Resolve<nativeapi::Image>(value.image)"));
        assert!(out.contains("if (value.image && !result.image) return false;"));
        assert!(out.contains("to_c_string_list(value.file_paths)"));
        assert!(out.contains("if (!value.file_paths.items[i]) return false;"));
        let mut callback = String::new();
        render_payload_callback(
            &mut callback,
            "read",
            &[
                TypeRef::Bool,
                TypeRef::Struct {
                    name: item.name,
                    qualified_name: item.qualified_name,
                },
            ],
            "",
        );
        assert!(callback.contains("native_clipboard_data_free(&value->arg1)"));
        assert!(callback.contains("&payload->arg1, delivery"));
    }

    #[test]
    fn enum_lists_are_typed_and_passed_by_pointer_in_callbacks() {
        let list = TypeRef::Vector {
            element: Box::new(TypeRef::Enum {
                name: "Format".into(),
                qualified_name: "nativeapi::Format".into(),
            }),
        };
        assert_eq!(c_field_type(&list, "native_"), "native_format_list_t");
        assert_eq!(
            c_callback_param_type(&list, "native_"),
            "const native_format_list_t*"
        );
        assert_eq!(cpp_payload_type(&list), "std::vector<nativeapi::Format>");
    }

    #[test]
    fn flags_output_conversion_keeps_combinations_without_changing_plain_enum_fallback() {
        let mut item = Enum {
            name: "ModifierKey".into(),
            qualified_name: "nativeapi::ModifierKey".into(),
            variants: vec![
                EnumVariant {
                    name: "None".into(),
                    value: 0,
                },
                EnumVariant {
                    name: "Shift".into(),
                    value: 1,
                },
                EnumVariant {
                    name: "Ctrl".into(),
                    value: 2,
                },
                EnumVariant {
                    name: "Alt".into(),
                    value: 4,
                },
            ],
        };
        let mut out = String::new();
        render_c_enum_converter(&mut out, &item, "native_");
        assert!(out.contains("return static_cast<native_modifier_key_t>(value);"));
        item.variants.push(EnumVariant {
            name: "PlainThird".into(),
            value: 3,
        });
        out.clear();
        render_c_enum_converter(&mut out, &item, "native_");
        assert!(!out.contains("static_cast<native_modifier_key_t>"));
        assert!(out.contains("default:\n      return NATIVE_MODIFIER_KEY_NONE;"));
    }

    #[test]
    fn enum_input_conversion_preserves_invalid_values_for_cpp_validation() {
        let item = Enum {
            name: "WindowCornerPreference".into(),
            qualified_name: "nativeapi::WindowCornerPreference".into(),
            variants: vec![EnumVariant {
                name: "Default".into(),
                value: 0,
            }],
        };
        let mut out = String::new();
        render_cpp_enum_converter(&mut out, &item, "native");
        assert!(out.contains("case NATIVE_WINDOW_CORNER_PREFERENCE_DEFAULT:"));
        assert!(out.contains(
            "default:\n      return static_cast<nativeapi::WindowCornerPreference>(value);"
        ));
        assert!(!out.contains("default:\n      return nativeapi::WindowCornerPreference::Default;"));
    }

    #[test]
    fn struct_vector_input_params_expand_to_pointer_and_size_t_count() {
        use codegen_shared::ir::{ClassKind, Constructor};
        use std::path::PathBuf;

        let rectangle = Struct {
            name: "Rectangle".into(),
            qualified_name: "nativeapi::Rectangle".into(),
            fields: vec![
                Field {
                    name: "x".into(),
                    ty: TypeRef::Float {
                        name: "double".into(),
                    },
                },
                Field {
                    name: "y".into(),
                    ty: TypeRef::Float {
                        name: "double".into(),
                    },
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        let frame_update = Struct {
            name: "ViewFrameUpdate".into(),
            qualified_name: "nativeapi::ViewFrameUpdate".into(),
            fields: vec![
                Field {
                    name: "view_id".into(),
                    ty: TypeRef::Int {
                        name: "unsigned long long".into(),
                    },
                },
                Field {
                    name: "frame".into(),
                    ty: TypeRef::Struct {
                        name: "Rectangle".into(),
                        qualified_name: "nativeapi::Rectangle".into(),
                    },
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        let text_run = Struct {
            name: "TextRun".into(),
            qualified_name: "nativeapi::TextRun".into(),
            fields: vec![
                Field {
                    name: "text".into(),
                    ty: TypeRef::String,
                },
                Field {
                    name: "font_size".into(),
                    ty: TypeRef::Float {
                        name: "double".into(),
                    },
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        let class = Class {
            name: "BatchSurface".into(),
            qualified_name: "nativeapi::BatchSurface".into(),
            kind: ClassKind::Instance,
            native_object: false,
            base: None,
            constructors: vec![Constructor { params: vec![] }],
            methods: vec![
                Method {
                    name: "SetFrames".into(),
                    return_type: TypeRef::Void,
                    params: vec![Param {
                        name: "updates".into(),
                        ty: TypeRef::Vector {
                            element: Box::new(TypeRef::Struct {
                                name: "ViewFrameUpdate".into(),
                                qualified_name: "nativeapi::ViewFrameUpdate".into(),
                            }),
                        },
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: true,
                },
                Method {
                    name: "SetTextRuns".into(),
                    return_type: TypeRef::Bool,
                    params: vec![Param {
                        name: "runs".into(),
                        ty: TypeRef::Vector {
                            element: Box::new(TypeRef::Struct {
                                name: "TextRun".into(),
                                qualified_name: "nativeapi::TextRun".into(),
                            }),
                        },
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: false,
                },
            ],
            event: None,
        };
        let header = Header {
            path: PathBuf::from("src/batch_surface.h"),
            stem: "batch_surface".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![rectangle, frame_update, text_run],
            classes: vec![class],
            events: vec![],
        };
        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = codegen_shared::naming::type_origins(&api);
        let files = generate(&api, &header, &origins, Path::new("src/capi"), "native_");
        let h = &files[0].contents;
        let cpp = &files[1].contents;

        assert!(h.contains("#include <stddef.h>"));
        assert!(h.contains(
            "void native_batch_surface_set_frames(const native_view_frame_update_t* updates, size_t updates_count);"
        ));
        assert!(h.contains(
            "bool native_batch_surface_set_text_runs(native_batch_surface_t batch_surface, const native_text_run_t* runs, size_t runs_count);"
        ));
        assert!(cpp.contains("if (updates_count > 0 && !updates)"));
        assert!(cpp.contains("std::vector<nativeapi::ViewFrameUpdate> updates_cpp;"));
        assert!(cpp.contains("try_to_cpp_view_frame_update(updates[i], updates_cpp.back())"));
        assert!(cpp.contains("nativeapi::BatchSurface::SetFrames(updates_cpp);"));
        assert!(cpp.contains("if (runs_count > 0 && !runs)"));
        assert!(cpp.contains("std::vector<nativeapi::TextRun> runs_cpp;"));
        assert!(cpp.contains("try_to_cpp_text_run(runs[i], runs_cpp.back())"));
        assert!(cpp.contains("return self->SetTextRuns(runs_cpp);"));
    }
}

fn header_enum_lists(header: &Header) -> BTreeSet<String> {
    fn walk(ty: &TypeRef, found: &mut BTreeSet<String>) {
        match ty {
            TypeRef::Vector { element } => {
                if let TypeRef::Enum { name, .. } = element.as_ref() {
                    found.insert(name.clone());
                }
            }
            TypeRef::Callback { params } => {
                for ty in params {
                    walk(ty, found);
                }
            }
            TypeRef::Optional { inner } => walk(inner, found),
            _ => {}
        }
    }
    let mut found = BTreeSet::new();
    for class in &header.classes {
        for method in &class.methods {
            walk(&method.return_type, &mut found);
            for param in &method.params {
                walk(&param.ty, &mut found);
            }
        }
    }
    found
}

fn release_value(out: &mut String, ty: &TypeRef, value: &str, indent: &str, prefix: &str) {
    match ty {
        TypeRef::String => {
            writeln!(out, "{indent}{STRING_FREE_FN}({value});").unwrap();
            writeln!(out, "{indent}{value} = nullptr;").unwrap();
        }
        TypeRef::Optional { inner } => release_value(out, inner, value, indent, prefix),
        TypeRef::Object { .. } => {
            writeln!(
                out,
                "{indent}nativeapi::HandleTable::GetInstance().Release({value}); {value} = 0;"
            )
            .unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            writeln!(out, "{indent}{STRING_LIST_FREE_FN}(&{value});").unwrap();
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Enum { .. }) => {
            writeln!(out, "{indent}std::free({value}.values); {value} = {{}};").unwrap();
        }
        TypeRef::Struct { name, .. } => {
            writeln!(out, "{indent}{}(&{value});", c_free_symbol(prefix, name)).unwrap();
        }
        _ => {}
    }
}

fn assign_value(
    out: &mut String,
    ty: &TypeRef,
    target: &str,
    value: &str,
    indent: &str,
    _prefix: &str,
) {
    let expr = match ty {
        TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => format!(
            "{value} ? ({value}->empty() ? new char[1]{{0}} : {STRING_DUP_FN}(*{value})) : nullptr"
        ),
        TypeRef::String => format!("{STRING_DUP_FN}({value})"),
        TypeRef::Struct { name, .. } | TypeRef::Enum { name, .. } => {
            format!("{}({value})", cpp_to_c_fn(name))
        }
        TypeRef::Object { .. } => format!("nativeapi::HandleTable::GetInstance().Insert({value})"),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("{STRING_LIST_DUP_FN}({value})")
        }
        TypeRef::Vector { element } => {
            format!("to_c_{}_list({value})", element.named_type().unwrap())
        }
        _ => value.to_owned(),
    };
    writeln!(out, "{indent}{target} = {expr};").unwrap();
}

fn render_payload_callback(out: &mut String, name: &str, params: &[TypeRef], indent: &str) {
    let prefix = "native_";
    let signature = params
        .iter()
        .enumerate()
        .map(|(i, ty)| format!("{} arg{i}", cpp_payload_type(ty)))
        .collect::<Vec<_>>()
        .join(", ");
    writeln!(
        out,
        "{indent}std::function<void({})> {name}_cpp;",
        params
            .iter()
            .map(cpp_payload_type)
            .collect::<Vec<_>>()
            .join(", ")
    )
    .unwrap();
    writeln!(out, "{indent}if ({name}) {{\n{indent}  {name}_cpp = [{name}, holder = {name}_holder]({signature}) {{\n{indent}    if (holder->revoked()) return;\n{indent}    {prefix}event_delivery_t delivery = 0;\n{indent}    try {{\n{indent}      struct Payload {{").unwrap();
    for (i, ty) in params.iter().enumerate() {
        writeln!(
            out,
            "{indent}        {} arg{i}{{}};",
            c_field_type(ty, prefix)
        )
        .unwrap();
    }
    writeln!(out, "{indent}      }};\n{indent}      auto payload = std::shared_ptr<Payload>(new Payload{{}}, [](Payload* value) {{").unwrap();
    for (i, ty) in params.iter().enumerate() {
        release_value(
            out,
            ty,
            &format!("value->arg{i}"),
            &format!("{indent}        "),
            prefix,
        );
    }
    writeln!(out, "{indent}        delete value;\n{indent}      }});").unwrap();
    for (i, ty) in params.iter().enumerate() {
        assign_value(
            out,
            ty,
            &format!("payload->arg{i}"),
            &format!("arg{i}"),
            &format!("{indent}      "),
            prefix,
        );
    }
    writeln!(out, "{indent}      auto context = std::make_shared<nativeapi::capi::EventDeliveryContext>(holder);\n{indent}      auto lease = std::make_shared<nativeapi::capi::EventDelivery>(context, payload, nullptr);\n{indent}      delivery = nativeapi::HandleTable::GetInstance().Insert(lease);").unwrap();
    let forwarded = params
        .iter()
        .enumerate()
        .map(|(i, ty)| {
            if matches!(
                ty,
                TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
            ) {
                format!("&payload->arg{i}")
            } else {
                format!("payload->arg{i}")
            }
        })
        .chain(["delivery".to_owned(), "holder->get()".to_owned()])
        .collect::<Vec<_>>()
        .join(", ");
    writeln!(
        out,
        "{indent}      {name}({forwarded});\n{indent}    }} catch (...) {{\n{indent}      if (delivery) {prefix}event_delivery_complete(delivery, false);\n{indent}    }}\n{indent}  }};\n{indent}}}"
    )
    .unwrap();
}

fn cpp_payload_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Object { name, shared, .. } => {
            if *shared {
                format!("std::shared_ptr<nativeapi::{name}>")
            } else {
                format!("nativeapi::{name}*")
            }
        }
        TypeRef::Struct { name, .. } | TypeRef::Enum { name, .. } | TypeRef::Alias { name, .. } => {
            format!("nativeapi::{name}")
        }
        TypeRef::Vector { element } => format!("std::vector<{}>", cpp_payload_type(element)),
        TypeRef::Optional { inner } => format!("std::optional<{}>", cpp_payload_type(inner)),
        _ => ty.display_name(),
    }
}
