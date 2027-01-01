use std::collections::BTreeSet;
use std::path::Path;

use heck::ToSnakeCase;

use codegen_shared::ir::{
    Api, Class, Constructor, Enum, EventGroup, Field, Header, Method, Param, Struct, TypeRef,
};
use codegen_shared::naming::{
    c_add_listener_symbol, c_call_args, c_callback_param_type, c_callback_type_name,
    c_constructor_symbol, c_enum_variant, c_event_callback_type, c_event_type_enum,
    c_event_variant, c_event_variant_field, c_field_type, c_free_symbol, c_invalid_handle_macro,
    c_list_field, c_list_free_symbol, c_list_release_symbol, c_list_type_name, c_method_symbol,
    c_native_object_symbol, c_param_list, c_param_type, c_params, c_release_user_data_param,
    c_remove_listener_symbol, c_return_type, c_self_param, c_struct_constant,
    c_struct_method_symbol, c_to_cpp_fn, c_type_name, callback_has_payload, collect_callbacks,
    cpp_argument_expr, cpp_event_converter, cpp_event_releaser, cpp_to_c_fn, ctor_member_name,
    emitted_group, foreign_types, header_dependencies, header_enum_lists, is_callback,
    is_flags_enum, listed_classes, relative_include, struct_vector_element, CallbackDecl,
    TypeOrigins, BYTES_DUP_FN, BYTES_FREE_FN, BYTES_TYPE, BYTES_VIEW_TYPE, COMMON_HEADER,
    LISTENER_ID_TYPE, RELEASE_USER_DATA_TYPE, STRING_DUP_FN, STRING_FREE_FN, STRING_LIST_DUP_FN,
    STRING_LIST_FREE_FN, STRING_LIST_TYPE, STRING_MAP_DUP_FN, STRING_MAP_FREE_FN, STRING_MAP_TYPE,
    USER_DATA_HEADER,
};
use codegen_shared::{emit, GeneratedFile};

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
    let upper = prefix.to_uppercase();
    let contents = format!(
        r#"// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#pragma once

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#if _WIN32
#define FFI_PLUGIN_EXPORT __declspec(dllexport)
#elif defined(__GNUC__) || defined(__clang__)
#define FFI_PLUGIN_EXPORT __attribute__((visibility("default")))
#else
#define FFI_PLUGIN_EXPORT
#endif

#ifdef __cplusplus
extern "C" {{
#endif

/// Identifies one registered event listener.
typedef uint64_t {LISTENER_ID_TYPE};

/// Returned by add_listener when registration failed.
#define {upper}INVALID_LISTENER_ID (({LISTENER_ID_TYPE})0)

/// Takes back the `user_data` passed with a callback.
///
/// Every function taking a callback also takes one of these (may be NULL).
/// The core calls it exactly once per call — including when the call fails
/// or the callback is NULL — after the last time it can call that callback:
/// when a listener is removed, a callback replaced, a registration ended, or
/// its owner destroyed. It runs on the main thread, never inside the call
/// that let the callback go.
typedef void (*{RELEASE_USER_DATA_TYPE})(void* user_data);

/// Owns an asynchronous event payload until acknowledged exactly once.
typedef uint64_t {prefix}event_delivery_t;
/// Creates an independently owned reference; returns zero for invalid handles.
FFI_PLUGIN_EXPORT uint64_t {prefix}handle_retain(uint64_t handle);
/// Whether the originating listener is still registered. False for stale handles.
FFI_PLUGIN_EXPORT bool {prefix}event_delivery_is_active({prefix}event_delivery_t delivery);
/// Releases the payload and its borrowed handles; accept resolves the implicit request vote.
/// Pass false on failure. Returns false for duplicate, stale or type-confused handles.
FFI_PLUGIN_EXPORT bool {prefix}event_delivery_complete({prefix}event_delivery_t delivery, bool accept);

/// Releases a handle of any type for a garbage collector's native finalizer,
/// such as Dart's NativeFinalizer, which runs it on an arbitrary thread and
/// also when the runtime shuts down (a Flutter hot restart, for one). `handle`
/// is the handle's value cast to a pointer; the release itself runs on the
/// main thread. Stale or invalid handles are ignored.
FFI_PLUGIN_EXPORT void {prefix}handle_finalize(void* handle);

/// 64-bit-safe variant of `handle_finalize` taking the handle value directly,
/// avoiding pointer truncation on 32-bit targets.
FFI_PLUGIN_EXPORT void {prefix}handle_finalize_u64(uint64_t handle);

/// Allocates a heap box holding a 64-bit handle for `void*`-only native
/// finalizers on 32-bit targets. Release with `handle_box_free` when detached
/// or let `handle_finalize_box` consume and finalize it.
FFI_PLUGIN_EXPORT void* {prefix}handle_box(uint64_t handle);
FFI_PLUGIN_EXPORT void {prefix}handle_box_free(void* boxed_handle);
FFI_PLUGIN_EXPORT void {prefix}handle_finalize_box(void* boxed_handle);

/// Tells the core a binding's runtime is gone for this user_data, from a
/// native finalizer like the one above: from now on it calls neither the
/// callback that travels with it nor its release. Safe from any thread.
/// A binding must not pass a revoked value again.
FFI_PLUGIN_EXPORT void {prefix}user_data_revoke(void* user_data);

/// Borrowed read-only binary buffer passed into the C ABI or callbacks.
/// `data` may be NULL when `length == 0`.
typedef struct {{
  const uint8_t* data;
  size_t length;
}} {BYTES_VIEW_TYPE};

/// Owned heap-allocated binary buffer returned by the C ABI or stored in structs.
/// Free with {BYTES_FREE_FN}(). `data` may be NULL when `length == 0`.
typedef struct {{
  uint8_t* data;
  size_t length;
}} {BYTES_TYPE};

/// Frees a buffer returned by the C ABI. Safe when `bytes.data` is NULL.
FFI_PLUGIN_EXPORT void {BYTES_FREE_FN}({BYTES_TYPE} bytes);

#ifdef __cplusplus
}}

#include <vector>

/// Copies a C++ byte vector into an owning `{BYTES_TYPE}` buffer.
/// Caller must free the result with `{BYTES_FREE_FN}()`.
{BYTES_TYPE} {BYTES_DUP_FN}(const std::vector<uint8_t>& value);

/// Copies a borrowed `{BYTES_VIEW_TYPE}` into a C++ byte vector.
/// Returns false when `length > 0` and `data == nullptr`.
inline bool try_to_cpp_bytes({BYTES_VIEW_TYPE} view, std::vector<uint8_t>& out) {{
  if (view.length > 0 && !view.data) return false;
  if (view.length == 0) {{
    out.clear();
  }} else {{
    out.assign(view.data, view.data + view.length);
  }}
  return true;
}}

/// Copies a `{BYTES_TYPE}` buffer into a C++ byte vector.
/// Returns false when `length > 0` and `data == nullptr`.
inline bool try_to_cpp_bytes({BYTES_TYPE} bytes, std::vector<uint8_t>& out) {{
  return try_to_cpp_bytes({BYTES_VIEW_TYPE}{{bytes.data, bytes.length}}, out);
}}
#endif
"#
    );
    GeneratedFile {
        path: capi_out.join(COMMON_HEADER),
        contents,
    }
}

/// Uniform support functions shared by every asynchronous subscription.
pub fn generate_common_source(capi_out: &Path, prefix: &str) -> GeneratedFile {
    let contents = format!(
        r#"// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "common_c.h"
#include <cstring>
#include <new>
#include "event_delivery.h"
#include "../foundation/dispatcher.h"
#include "../foundation/handle_table.h"
#include "user_data.h"

uint64_t {prefix}handle_retain(uint64_t handle) {{ try {{ return nativeapi::HandleTable::GetInstance().Retain(handle); }} catch (...) {{ return 0; }} }}
bool {prefix}event_delivery_is_active({prefix}event_delivery_t delivery) {{
  auto value = nativeapi::HandleTable::GetInstance().Resolve<nativeapi::capi::EventDelivery>(delivery);
  return value && value->IsActive();
}}

bool {prefix}event_delivery_complete({prefix}event_delivery_t delivery, bool accept) {{
  auto& table = nativeapi::HandleTable::GetInstance();
  auto value = table.Resolve<nativeapi::capi::EventDelivery>(delivery);
  if (!value || !value->Complete(accept)) return false;
  table.Release(delivery);
  return true;
}}

void {prefix}handle_finalize_u64(uint64_t handle) {{
  const auto value = static_cast<nativeapi::HandleValue>(handle);
  // Always posted, even from the main thread: destroying a platform object
  // off it is unsafe, and a runtime shutting down revokes its callbacks in
  // its other finalizers first, which the destruction may otherwise call.
  auto release = [value] {{ nativeapi::HandleTable::GetInstance().Release(value); }};
  if (!nativeapi::RunOnMainThread(release) && !nativeapi::IsMainThreadDispatchSupported()) release();
}}

void {prefix}handle_finalize(void* handle) {{
  {prefix}handle_finalize_u64(static_cast<uint64_t>(reinterpret_cast<uintptr_t>(handle)));
}}

void* {prefix}handle_box(uint64_t handle) {{
  return new (std::nothrow) uint64_t(handle);
}}

void {prefix}handle_box_free(void* boxed_handle) {{
  delete static_cast<uint64_t*>(boxed_handle);
}}

void {prefix}handle_finalize_box(void* boxed_handle) {{
  if (!boxed_handle) return;
  auto* box = static_cast<uint64_t*>(boxed_handle);
  const auto value = *box;
  delete box;
  {prefix}handle_finalize_u64(value);
}}

void {prefix}user_data_revoke(void* user_data) {{
  nativeapi::capi::RevokedUserData::Revoke(user_data);
}}

{BYTES_TYPE} {BYTES_DUP_FN}(const std::vector<uint8_t>& value) {{
  {BYTES_TYPE} result = {{nullptr, 0}};
  if (value.empty()) return result;
  result.data = new (std::nothrow) uint8_t[value.size()];
  if (!result.data) return result;
  std::memcpy(result.data, value.data(), value.size());
  result.length = value.size();
  return result;
}}

void {BYTES_FREE_FN}({BYTES_TYPE} bytes) {{
  delete[] bytes.data;
}}
"#
    );
    GeneratedFile {
        path: capi_out.join("common_c.cpp"),
        contents,
    }
}

/// Generates `capi_helpers.h`, the private C++17 template helper header shared
/// by every generated `*_c.cpp` implementation file.
pub fn generate_helpers(capi_out: &Path, prefix: &str) -> GeneratedFile {
    let out = format!(
        r#"// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#pragma once

#include <cstdio>
#include <cstdlib>
#include <exception>
#include <memory>
#include <new>
#include <optional>
#include <string>
#include <type_traits>
#include <utility>
#include <vector>

#include "common_c.h"
#include "string_utils_c.h"
#include "user_data.h"
#include "../foundation/handle_table.h"
#include "../foundation/log.h"

namespace nativeapi::capi {{

template <typename Ret, typename Fn>
inline Ret Call(const char* fn, Ret fallback, Fn&& body) {{
  try {{
    return body();
  }} catch (const std::exception& e) {{
    NATIVEAPI_LOG_ERROR("CApi", fn << ": unexpected exception: " << e.what());
    return fallback;
  }} catch (...) {{
    NATIVEAPI_LOG_ERROR("CApi", fn << ": unexpected exception");
    return fallback;
  }}
}}

template <typename Fn>
inline void CallVoid(const char* fn, Fn&& body) {{
  try {{
    body();
  }} catch (const std::exception& e) {{
    NATIVEAPI_LOG_ERROR("CApi", fn << ": unexpected exception: " << e.what());
  }} catch (...) {{
    NATIVEAPI_LOG_ERROR("CApi", fn << ": unexpected exception");
  }}
}}

template <typename T, typename Ret, typename Fn>
inline Ret WithHandle(uint64_t handle, const char* fn, Ret fallback, Fn&& body) {{
  auto self = nativeapi::HandleTable::GetInstance().Resolve<T>(handle);
  if (!self) return fallback;
  return Call<Ret>(fn, std::move(fallback), [&]() -> Ret {{ return body(self); }});
}}

template <typename T, typename Fn>
inline void WithHandleVoid(uint64_t handle, const char* fn, Fn&& body) {{
  auto self = nativeapi::HandleTable::GetInstance().Resolve<T>(handle);
  if (!self) return;
  CallVoid(fn, [&] {{ body(self); }});
}}

template <typename T>
inline uint64_t Insert(std::shared_ptr<T> obj) {{
  return nativeapi::HandleTable::GetInstance().Insert(std::move(obj));
}}

template <typename T>
inline uint64_t InsertValue(T value) {{
  return nativeapi::HandleTable::GetInstance().Insert(std::make_shared<T>(std::move(value)));
}}

template <typename T>
inline uint64_t InsertOptional(const std::optional<std::shared_ptr<T>>& value) {{
  return value ? nativeapi::HandleTable::GetInstance().Insert(*value) : 0;
}}

inline char* OptionalToCStr(const std::optional<std::string>& value) {{
  return value ? (value->empty() ? new char[1]{{0}} : {STRING_DUP_FN}(*value)) : nullptr;
}}

inline void Release(uint64_t handle) {{
  nativeapi::HandleTable::GetInstance().Release(handle);
}}

template <typename T>
inline void* GetNativeObject(uint64_t handle) {{
  auto self = nativeapi::HandleTable::GetInstance().Resolve<T>(handle);
  return self ? self->GetNativeObject() : nullptr;
}}

template <typename ListT, typename ElemT, ElemT* ListT::*Field, typename T>
inline ListT MakeSharedHandleList(const std::vector<std::shared_ptr<T>>& items) {{
  ListT list = {{}};
  if (items.empty()) return list;
  list.*Field = new (std::nothrow) ElemT[items.size()]();
  if (!(list.*Field)) return list;
  size_t inserted = 0;
  try {{
    for (size_t i = 0; i < items.size(); ++i) {{
      (list.*Field)[i] = Insert(items[i]);
      ++inserted;
    }}
  }} catch (...) {{
    for (size_t i = 0; i < inserted; ++i) Release((list.*Field)[i]);
    delete[] (list.*Field);
    list.*Field = nullptr;
    list.count = 0;
    throw;
  }}
  list.count = static_cast<long>(items.size());
  return list;
}}

template <typename ListT, typename ElemT, ElemT* ListT::*Field, typename T>
inline ListT MakeValueHandleList(const std::vector<T>& items) {{
  ListT list = {{}};
  if (items.empty()) return list;
  list.*Field = new (std::nothrow) ElemT[items.size()]();
  if (!(list.*Field)) return list;
  size_t inserted = 0;
  try {{
    for (size_t i = 0; i < items.size(); ++i) {{
      (list.*Field)[i] = InsertValue(items[i]);
      ++inserted;
    }}
  }} catch (...) {{
    for (size_t i = 0; i < inserted; ++i) Release((list.*Field)[i]);
    delete[] (list.*Field);
    list.*Field = nullptr;
    list.count = 0;
    throw;
  }}
  list.count = static_cast<long>(items.size());
  return list;
}}

template <typename ListT, typename ElemT, ElemT* ListT::*Field>
inline void FreeHandleList(ListT* list) {{
  if (!list || !(list->*Field)) return;
  for (long i = 0; i < list->count; ++i) Release((list->*Field)[i]);
  delete[] (list->*Field);
  list->*Field = nullptr;
  list->count = 0;
}}

template <typename ListT, typename ElemT, ElemT* ListT::*Field>
inline void ReleaseHandleList(ListT* list) {{
  if (!list) return;
  delete[] (list->*Field);
  list->*Field = nullptr;
  list->count = 0;
}}

template <typename ListT>
inline void FreeEnumList(ListT* list) {{
  if (!list) return;
  std::free(list->values);
  list->values = nullptr;
  list->count = 0;
}}

template <typename T, void (*FreeFn)(T*)>
struct EventGuard {{
  T* value;
  ~EventGuard() {{ FreeFn(value); }}
}};

template <typename EventT, typename CEventT, bool (*ConvertFn)(const EventT&, CEventT*),
          void (*FreeFn)(CEventT*), typename EmitterT, typename CallbackT>
inline {LISTENER_ID_TYPE} AddSyncListener(EmitterT& emitter, CallbackT callback,
                                          std::shared_ptr<UserData> holder) {{
  if (!callback) return 0;
  try {{
    return static_cast<{LISTENER_ID_TYPE}>(emitter.template AddListener<EventT>(
        [callback, holder = std::move(holder)](const EventT& event) {{
          if (holder->revoked()) return;
          CEventT c_event = {{}};
          EventGuard<CEventT, FreeFn> guard{{&c_event}};
          if (!ConvertFn(event, &c_event)) return;
          callback(&c_event, holder->get());
        }}));
  }} catch (...) {{
    return 0;
  }}
}}

#ifdef NATIVEAPI_CAPI_HAS_EVENT_DELIVERY
template <typename EventT, typename CEventT, bool (*ConvertFn)(const EventT&, CEventT*),
          void (*FreeFn)(CEventT*), typename EmitterT, typename CallbackT, typename ExtractReqFn>
inline {LISTENER_ID_TYPE} AddAsyncListener(EmitterT& emitter, CallbackT callback,
                                           std::shared_ptr<UserData> holder,
                                           ExtractReqFn&& extract_req) {{
  if (!callback) return 0;
  try {{
    auto registration = std::make_shared<EventDeliveryRegistration>(std::move(holder));
    return static_cast<{LISTENER_ID_TYPE}>(
        nativeapi::detail::EventListenerDispatch::AddListener<EventT>(
            emitter,
            [callback, registration, extract = std::forward<ExtractReqFn>(extract_req)](
                const EventT& event) {{
              if (registration->context->holder->revoked()) return;
              std::shared_ptr<nativeapi::EventRequest> request = extract(event);
              auto vote = request && request->IsCancelable() ? request->Defer() : nullptr;
              {prefix}event_delivery_t delivery = 0;
              try {{
                auto payload = std::shared_ptr<CEventT>(
                    new CEventT{{}}, [](CEventT* value) {{ FreeFn(value); delete value; }});
                if (!ConvertFn(event, payload.get())) {{
                  if (request) request->Cancel();
                  return;
                }}
                auto* event_pointer = payload.get();
                auto lease = std::make_shared<EventDelivery>(
                    registration->context, std::move(payload), std::move(vote));
                delivery = Insert(lease);
                callback(event_pointer, delivery, registration->context->holder->get());
              }} catch (...) {{
                if (request) request->Cancel();
                if (delivery) {prefix}event_delivery_complete(delivery, false);
              }}
            }},
            registration->context->active));
  }} catch (...) {{
    return 0;
  }}
}}
#endif

template <typename EmitterT>
inline bool RemoveListener(EmitterT& emitter, {LISTENER_ID_TYPE} listener_id) {{
  try {{
    return emitter.RemoveListener(static_cast<size_t>(listener_id));
  }} catch (...) {{
    return false;
  }}
}}

}}  // namespace nativeapi::capi
"#
    );

    GeneratedFile {
        path: capi_out.join("capi_helpers.h"),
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
    emit!(out, "#pragma once");
    emit!(out);
    emit!(out, "#ifdef __cplusplus");
    emit!(out, "// C++ API");
    let mut cpp: Vec<String> = api
        .headers
        .iter()
        .map(|header| relative_include(include_out, &header.path))
        .collect();
    cpp.sort();
    for include in cpp {
        emit!(out, "#include \"{include}\"");
    }
    emit!(out, "#endif");
    emit!(out);
    emit!(out, "// C API (usable from both C and C++)");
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
        emit!(out, "#include \"{include}\"");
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
    emit!(out, "#pragma once");
    emit!(out);
    emit!(out, "#include <stdbool.h>");
    if header_uses_struct_vector_params(header) {
        emit!(out, "#include <stddef.h>");
    }
    emit!(out, "#include <stdint.h>");
    emit!(out);
    emit!(out, "#include \"{COMMON_HEADER}\"");
    if header_uses_string_containers(header) {
        emit!(out, "#include \"{}\"", codegen_shared::naming::STRING_UTILS_HEADER);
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
        emit!(out, "typedef uint64_t {};", c_type_name(prefix, name));
    }
    if !foreign_handles.is_empty() {
        emit!(out);
    }
    for dep in header_dependencies(header, origins) {
        emit!(out, "#include \"{dep}_c.h\"");
    }
    emit!(out);

    write_export_macro(&mut out);
    emit!(out, "#ifdef __cplusplus");
    emit!(out, "extern \"C\" {{");
    emit!(out, "#endif");
    emit!(out);

    for alias in &header.aliases {
        // Only the owning header declares it; the rest include that header, so
        // the typedef is never defined twice in one translation unit.
        if origins.get(&alias.name).map(String::as_str) != Some(header.stem.as_str()) {
            continue;
        }
        emit!(out, "typedef {} {};", c_field_type(&alias.underlying, prefix), c_type_name(prefix, &alias.name));
        emit!(out);
    }

    for item in &header.enums {
        render_c_enum(&mut out, item, prefix);
        if header_enum_lists(header).contains(&item.name) {
            let ty = c_type_name(prefix, &item.name);
            let list = c_list_type_name(prefix, &item.name);
            emit!(out, "typedef struct {{ {ty}* values; long count; }} {list};");
        }
    }

    let callbacks = collect_callbacks(header, prefix);
    let mut early_handles: BTreeSet<String> = callbacks
        .iter()
        .flat_map(|callback| &callback.params)
        .filter_map(|ty| match ty.unwrap_optional() {
            TypeRef::Object { name, .. } => Some(name.clone()),
            TypeRef::Vector { element } => match element.as_ref() {
                TypeRef::Object { name, .. } => Some(name.clone()),
                _ => None,
            },
            _ => None,
        })
        .collect();
    for item in &header.structs {
        for field in &item.fields {
            match field.ty.unwrap_optional() {
                TypeRef::Object { name, .. } => {
                    early_handles.insert(name.clone());
                }
                TypeRef::Vector { element } => {
                    if let TypeRef::Object { name, .. } = element.as_ref() {
                        early_handles.insert(name.clone());
                    }
                }
                _ => {}
            }
        }
    }
    for class in header
        .classes
        .iter()
        .filter(|class| class.is_instance() && early_handles.contains(&class.name))
    {
        render_c_handle_types(&mut out, class, listed.contains(&class.name), prefix);
    }

    let callback_structs: BTreeSet<String> = callbacks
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
        emit!(out, "typedef struct {name} {name};");
    }
    // Function-pointer typedefs come before anything that names them.
    for callback in callbacks {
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
    for class in header
        .classes
        .iter()
        .filter(|class| class.is_instance() && !early_handles.contains(&class.name))
    {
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
        emit!(out, "/// Frees the array owned by @p list.");
        emit!(out, "FFI_PLUGIN_EXPORT");
        emit!(out, "void {}({list}* list);", c_list_free_symbol(prefix, &name));
        emit!(out);
    }

    for class in &header.classes {
        for ctor in &class.constructors {
            emit!(
                out,
                "/// Creates a {} instance; release it with {}().",
                class.name,
                c_free_symbol(prefix, &class.name)
            );
            emit!(out, "FFI_PLUGIN_EXPORT");
            emit!(out, "{} {}({});", c_type_name(prefix, &class.name), c_constructor_symbol(prefix, class, ctor), c_ctor_params(class, ctor, prefix));
            emit!(out);
        }

        for method in &class.methods {
            write_ownership_note(&mut out, &method.return_type, prefix);
            emit!(out, "FFI_PLUGIN_EXPORT");
            emit!(out, "{} {}({});", c_return_type(&method.return_type, prefix), c_method_symbol(prefix, class, method), c_params(method, Some(class), prefix));
            emit!(out);
        }

        if class.is_instance() {
            render_c_handle_functions_decl(&mut out, class, listed.contains(&class.name), prefix);
        }
        render_listener_decl(&mut out, api, class, prefix);
    }

    emit!(out, "#ifdef __cplusplus");
    emit!(out, "}}");
    emit!(out, "#endif");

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

    emit!(out);
    emit!(out, "#ifdef __cplusplus");
    // The C++ original of these types, plus the string/container primitives the
    // converters hand their owned members to.
    emit!(out, "#include \"{}\"", relative_include(capi_out, &header.path));
    emit!(out, "#include \"{}\"", codegen_shared::naming::STRING_UTILS_HEADER);
    emit!(out, "#include \"{USER_DATA_HEADER}\"");
    emit!(out);
    emit!(
        out,
        "// Conversion helpers between these C types and their C++ originals."
    );
    emit!(out);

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
        emit!(out, "#include <cstdlib>\n#include <stdexcept>\n#include \"../foundation/handle_table.h\"");
    }
    // Declared up front so a converter can call one defined further down.
    for item in &header.enums {
        emit!(out, "inline {} {}({} value);", c_type_name(prefix, &item.name), cpp_to_c_fn(&item.name), item.qualified_name);
        emit!(out, "inline {} {}({} value);", item.qualified_name, c_to_cpp_fn(&item.name), c_type_name(prefix, &item.name));
    }
    for item in &header.structs {
        emit!(out, "inline {} {}(const {}& value);", c_type_name(prefix, &item.name), cpp_to_c_fn(&item.name), item.qualified_name);
        emit!(out, "inline {} {}(const {}& value);", item.qualified_name, c_to_cpp_fn(&item.name), c_type_name(prefix, &item.name));
    }
    emit!(out);

    for item in &header.enums {
        render_c_enum_converter(out, item, prefix);
        render_cpp_enum_converter(out, item, prefix);
    }
    for name in header_enum_lists(header) {
        let ty = c_type_name(prefix, &name);
        let list = c_list_type_name(prefix, &name);
        emit!(out, "inline {list} to_c_{name}_list(const std::vector<nativeapi::{name}>& value) {{\n  {list} result{{}};\n  if (!value.empty()) {{\n    result.values = static_cast<{ty}*>(std::calloc(value.size(), sizeof({ty})));\n    if (!result.values) return result;\n    result.count = static_cast<long>(value.size());\n    for (size_t i = 0; i < value.size(); ++i) result.values[i] = {}(value[i]);\n  }}\n  return result;\n}}", cpp_to_c_fn(&name));
    }
    for item in &header.structs {
        render_c_struct_converter(out, item, prefix);
        render_cpp_struct_converter(out, item, prefix);
    }

    emit!(out, "#endif  // __cplusplus");
}

fn write_export_macro(out: &mut String) {
    emit!(out, "#if _WIN32");
    emit!(out, "#define FFI_PLUGIN_EXPORT __declspec(dllexport)");
    emit!(out, "#elif defined(__GNUC__) || defined(__clang__)");
    emit!(out, "#define FFI_PLUGIN_EXPORT __attribute__((visibility(\"default\")))");
    emit!(out, "#else");
    emit!(out, "#define FFI_PLUGIN_EXPORT");
    emit!(out, "#endif");
    emit!(out);
}

fn write_ownership_note(out: &mut String, ty: &TypeRef, prefix: &str) {
    match ty.unwrap_optional() {
        TypeRef::String => emit!(
            out,
            "/// Caller owns the returned string; free it with {STRING_FREE_FN}()."
        ),
        TypeRef::Bytes => emit!(
            out,
            "/// Caller owns the returned bytes; free them with {BYTES_FREE_FN}()."
        ),
        TypeRef::Object { name, .. } => emit!(
            out,
            "/// Caller owns the returned handle; release it with {}().",
            c_free_symbol(prefix, name)
        ),
        _ => {}
    }
}

/// `typedef uint64_t native_window_t;` plus the sentinel that stands in for
/// "no window" — handles are table indices, so NULL has no meaning here.
fn render_c_handle_types(out: &mut String, class: &Class, listed: bool, prefix: &str) {
    let handle = c_type_name(prefix, &class.name);
    emit!(out, "/// Opaque {} handle.", class.name);
    emit!(out, "///");
    emit!(
        out,
        "/// A generational index into the library's handle table, NOT a pointer:"
    );
    emit!(
        out,
        "/// never dereference it, and compare it against {} rather than NULL.",
        c_invalid_handle_macro(prefix, &class.name)
    );
    emit!(
        out,
        "/// Releasing a handle invalidates it; later calls fail safely instead of"
    );
    emit!(out, "/// touching freed memory.");
    if let Some(base) = &class.base {
        emit!(out, "///");
        emit!(
            out,
            "/// A {} is a {base}: this handle is accepted wherever a {} is,",
            class.name,
            c_type_name(prefix, base)
        );
        emit!(out, "/// including its listener registration.");
    }
    emit!(out, "typedef uint64_t {handle};");
    emit!(out);
    emit!(out, "/// Never refers to a live {}.", class.name);
    emit!(out, "#define {} (({handle})0)", c_invalid_handle_macro(prefix, &class.name));
    emit!(out);
    if !listed {
        return;
    }
    emit!(out, "/// Owning list of {} handles.", class.name);
    emit!(out, "typedef struct {{");
    emit!(out, "  {handle}* {};", c_list_field(&class.name));
    emit!(out, "  long count;");
    emit!(out, "}} {};", c_list_type_name(prefix, &class.name));
    emit!(out);
}

fn render_c_handle_functions_decl(out: &mut String, class: &Class, listed: bool, prefix: &str) {
    let handle = c_type_name(prefix, &class.name);
    let self_param = c_self_param(class);
    let list_type = c_list_type_name(prefix, &class.name);

    if class.native_object {
        emit!(
            out,
            "/// Platform-specific native object (NSScreen*, HMONITOR, ...)."
        );
        emit!(out, "FFI_PLUGIN_EXPORT");
        emit!(out, "void* {}({handle} {self_param});", c_native_object_symbol(prefix, &class.name));
        emit!(out);
    }

    emit!(
        out,
        "/// Releases the caller's reference. Safe to call with an invalid or"
    );
    emit!(out, "/// already-released handle.");
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "void {}({handle} {self_param});", c_free_symbol(prefix, &class.name));
    emit!(out);

    if !listed {
        return;
    }

    emit!(
        out,
        "/// Frees the array and releases every handle it contains."
    );
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "void {}({list_type}* list);", c_list_free_symbol(prefix, &class.name));
    emit!(out);

    emit!(
        out,
        "/// Frees only the array; the caller takes over the handles."
    );
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "void {}({list_type}* list);", c_list_release_symbol(prefix, &class.name));
    emit!(out);
}

/// Listener registration for a class deriving from `EventEmitter<T>`.
fn render_listener_decl(out: &mut String, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let callback = c_event_callback_type(prefix, &group.name);
    let receiver = listener_receiver_param(class, prefix);

    emit!(
        out,
        "/// Registers @p callback for every {} this {} emits.",
        group.name, class.name
    );
    emit!(
        out,
        "/// @return the listener id, or {}INVALID_LISTENER_ID on failure.",
        prefix.to_uppercase()
    );
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "{LISTENER_ID_TYPE} {}({}{callback} callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data);", c_add_listener_symbol(prefix, &class.name), receiver);
    emit!(out);

    emit!(
        out,
        "/// Registers an asynchronous callback. Its event, borrowed handles and user_data"
    );
    emit!(
        out,
        "/// remain valid until event_delivery_complete is called, including after removal."
    );
    emit!(out, "/// Every delivered payload must be acknowledged. Check is_active before invoking a queued callback.");
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "{LISTENER_ID_TYPE} {}_async({}{callback}_async callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data);", c_add_listener_symbol(prefix, &class.name), receiver);
    emit!(out);

    emit!(out, "/// Unregisters a listener. Returns false if unknown.");
    emit!(out, "FFI_PLUGIN_EXPORT");
    emit!(out, "bool {}({}{LISTENER_ID_TYPE} listener_id);", c_remove_listener_symbol(prefix, &class.name), receiver);
    emit!(out);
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
    emit!(out, "typedef enum {{");
    for variant in &item.variants {
        emit!(out, "  {} = {},", c_enum_variant(prefix, item, &variant.name), variant.value);
    }
    emit!(out, "}} {};", c_type_name(prefix, &item.name));
    emit!(out);
}

fn render_c_struct(out: &mut String, item: &Struct, prefix: &str, tagged: bool) {
    if tagged {
        emit!(out, "struct {} {{", c_type_name(prefix, &item.name));
    } else {
        emit!(out, "typedef struct {{");
    }
    for field in &item.fields {
        let name = field.name.to_snake_case();
        if is_callback(&field.ty) {
            emit!(out, "  {} {name};", c_callback_type_name(prefix, &item.name, &field.name));
            emit!(out, "  void* {};", codegen_shared::naming::c_user_data_param(&field.name));
            emit!(out, "  {RELEASE_USER_DATA_TYPE} {};", c_release_user_data_param(&field.name));
            continue;
        }
        emit!(out, "  {} {name};", c_field_type(&field.ty, prefix));
    }
    if tagged {
        emit!(out, "}};");
    } else {
        emit!(out, "}} {};", c_type_name(prefix, &item.name));
    }
    emit!(out);
}

/// Free function declarations attached to a struct: static factories, const
/// accessors, exported constants, and the field releaser.
fn render_struct_api_decl(out: &mut String, item: &Struct, prefix: &str) {
    let c_name = c_type_name(prefix, &item.name);

    for constant in &item.constants {
        emit!(out, "FFI_PLUGIN_EXPORT");
        emit!(out, "extern const {c_name} {};", c_struct_constant(prefix, &item.name, constant));
        emit!(out);
    }

    for method in &item.methods {
        write_ownership_note(out, &method.return_type, prefix);
        emit!(out, "FFI_PLUGIN_EXPORT");
        emit!(out, "{} {}({});", c_return_type(&method.return_type, prefix), c_struct_method_symbol(prefix, item, method), c_struct_method_params(item, method, prefix));
        emit!(out);
    }

    // Every value struct has a releaser, including PODs (a no-op). Nested
    // structs and callback payloads can then compose cleanup without needing
    // the definition of a struct owned by another header at the call site.
    {
        emit!(out, "/// Frees everything the struct owns.");
        emit!(out, "FFI_PLUGIN_EXPORT");
        emit!(out, "void {}({c_name}* value);", c_free_symbol(prefix, &item.name));
        emit!(out);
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
        emit!(out, "/// Arguments are borrowed until event_delivery_complete(delivery, ...), which is required exactly once.");
        params.push(format!("{prefix}event_delivery_t delivery"));
    }
    params.push("void* user_data".to_string());
    emit!(out, "typedef void (*{})({});", decl.name, params.join(", "));
    emit!(out);
}

// ---------------------------------------------------------------------------
// Events
// ---------------------------------------------------------------------------

fn render_c_event_types(out: &mut String, group: &EventGroup, prefix: &str) {
    let type_enum = c_event_type_enum(prefix, &group.name);
    emit!(out, "/// Which concrete {} arrived.", group.name);
    emit!(out, "typedef enum {{");
    for (index, variant) in group.variants.iter().enumerate() {
        emit!(out, "  {} = {index},", c_event_variant(prefix, &group.name, &variant.discriminant));
    }
    emit!(out, "}} {type_enum};");
    emit!(out);

    emit!(out, "/// One {}, tagged by its concrete type.", group.name);
    emit!(out, "///");
    emit!(
        out,
        "/// Synchronous callbacks borrow this payload until they return. Async callbacks"
    );
    emit!(
        out,
        "/// borrow it until event_delivery_complete. Copy anything needed after that."
    );
    emit!(out, "typedef struct {{");
    emit!(out, "  {type_enum} type;");
    for field in &group.common {
        emit!(out, "  {} {};", c_field_type(&field.ty, prefix), field.name.to_snake_case());
    }
    let payloads: Vec<_> = group
        .variants
        .iter()
        .filter(|variant| !variant.fields.is_empty())
        .collect();
    if !payloads.is_empty() {
        emit!(out, "  union {{");
        for variant in payloads {
            emit!(out, "    struct {{");
            for field in &variant.fields {
                emit!(out, "      {} {};", c_field_type(&field.ty, prefix), field.name.to_snake_case());
            }
            emit!(out, "    }} {};", c_event_variant_field(&variant.discriminant));
        }
        emit!(out, "  }} data;");
    }
    emit!(out, "}} {};", c_type_name(prefix, &group.name));
    emit!(out);

    emit!(out, "typedef void (*{})(const {}* event, void* user_data);", c_event_callback_type(prefix, &group.name), c_type_name(prefix, &group.name));
    emit!(out, "typedef void (*{}_async)(const {}* event, {prefix}event_delivery_t delivery, void* user_data);", c_event_callback_type(prefix, &group.name), c_type_name(prefix, &group.name));
    emit!(out);
}

/// C++-only declarations that let another translation unit turn a live C++
/// event into the C struct. Kept out of `extern "C"` on purpose: they take C++
/// references and are never called from C.
fn render_cpp_bridge_decl(out: &mut String, header: &Header, prefix: &str) {
    if header.events.is_empty() {
        return;
    }
    emit!(out);
    emit!(out, "#ifdef __cplusplus");
    emit!(out, "namespace nativeapi {{");
    for group in &header.events {
        emit!(out, "class {};", group.name);
    }
    emit!(out, "}}  // namespace nativeapi");
    emit!(out);
    for group in &header.events {
        emit!(
            out,
            "/// Fills @p out from @p event. Returns false when the event is not one"
        );
        emit!(out, "/// of the concrete types the C ABI knows about.");
        emit!(out, "bool {}(const {}& event, {}* out);", cpp_event_converter(&group.name), group.qualified_name, c_type_name(prefix, &group.name));
        emit!(
            out,
            "/// Releases everything {}() allocated.",
            cpp_event_converter(&group.name)
        );
        emit!(out, "void {}({}* value);", cpp_event_releaser(&group.name), c_type_name(prefix, &group.name));
        emit!(out);
    }
    emit!(out, "#endif");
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
    emit!(out, "#include \"{}\"", c_header_name);
    if header.classes.iter().any(|class| class.event.is_some())
        || collect_callbacks(header, prefix)
            .iter()
            .any(|cb| callback_has_payload(&cb.params))
    {
        emit!(out, "#include \"event_delivery.h\"");
        emit!(out, "#define NATIVEAPI_CAPI_HAS_EVENT_DELIVERY 1");
    }
    emit!(out, "#include \"capi_helpers.h\"");
    // C++ declarations of types owned by other headers.
    for other in &imported_headers {
        emit!(out, "#include \"{}\"", relative_include(capi_out, &other.path));
        emit!(out, "#include \"{}_c.h\"", other.stem);
    }
    emit!(out, "#include \"{}\"", source_include);
    emit!(out);

    for item in &header.structs {
        render_struct_api(&mut out, item, prefix);
    }

    for name in header_enum_lists(header) {
        let list = c_list_type_name(prefix, &name);
        emit!(out, "void {}({list}* list) {{ nativeapi::capi::FreeEnumList(list); }}", c_list_free_symbol(prefix, &name));
    }
    if !header_enum_lists(header).is_empty() {
        emit!(out);
    }

    for class in &header.classes {
        for ctor in &class.constructors {
            render_c_constructor(&mut out, class, ctor, prefix);
        }
        for method in &class.methods {
            render_c_method(&mut out, header, origins, class, method, prefix);
        }
        if class.is_instance() {
            render_c_handle_functions(&mut out, class, listed.contains(&class.name), prefix);
        }
        render_listener_impl(&mut out, api, class, prefix);
    }

    for group in &header.events {
        render_event_bridge(&mut out, api, group, prefix);
    }

    out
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
    emit!(out, "// AUTO-GENERATED. DO NOT EDIT.");
    emit!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    );
    emit!(out);
}

fn render_c_enum_converter(out: &mut String, item: &Enum, prefix: &str) {
    emit!(out, "inline {} {}({} value) {{", c_type_name(prefix, &item.name), cpp_to_c_fn(&item.name), item.qualified_name);
    emit!(out, "  switch (value) {{");
    for variant in &item.variants {
        emit!(out, "    case {}::{}:", item.qualified_name, variant.name);
        emit!(out, "      return {};", c_enum_variant(prefix, item, &variant.name));
    }
    emit!(out, "    default:");
    let fallback = item
        .variants
        .first()
        .map(|variant| c_enum_variant(prefix, item, &variant.name))
        .unwrap_or_else(|| "0".to_string());
    if is_flags_enum(item) {
        emit!(out, "      return static_cast<{}>(value);", c_type_name(prefix, &item.name));
    } else {
        emit!(out, "      return {};", fallback);
    }
    emit!(out, "  }}");
    emit!(out, "}}");
    emit!(out);
}

fn render_cpp_enum_converter(out: &mut String, item: &Enum, prefix: &str) {
    emit!(out, "inline {} {}({} value) {{", item.qualified_name, c_to_cpp_fn(&item.name), c_type_name(prefix, &item.name));
    emit!(out, "  switch (value) {{");
    for variant in &item.variants {
        emit!(out, "    case {}:", c_enum_variant(prefix, item, &variant.name));
        emit!(out, "      return {}::{};", item.qualified_name, variant.name);
    }
    emit!(out, "    default:");
    // Keep unknown input values so the C++ API can reject them. Substituting
    // the first variant turns an invalid setter into a successful reset.
    emit!(out, "      return static_cast<{}>(value);", item.qualified_name);
    emit!(out, "  }}");
    emit!(out, "}}");
    emit!(out);
}

fn render_c_struct_converter(out: &mut String, item: &Struct, prefix: &str) {
    emit!(out, "inline {} {}(const {}& value) {{", c_type_name(prefix, &item.name), cpp_to_c_fn(&item.name), item.qualified_name);
    emit!(out, "  {} result = {{}};", c_type_name(prefix, &item.name));
    for field in &item.fields {
        let c_name = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String => {
                emit!(out, "  result.{c_name} = {STRING_DUP_FN}(value.{});", field.name);
            }
            TypeRef::Bytes => {
                emit!(out, "  result.{c_name} = {BYTES_DUP_FN}(value.{});", field.name);
            }
            TypeRef::Enum { name, .. } => {
                emit!(out, "  result.{c_name} = {}(value.{});", cpp_to_c_fn(name), field.name);
            }
            TypeRef::Struct { name, .. } => {
                emit!(out, "  result.{c_name} = {}(value.{});", cpp_to_c_fn(name), field.name);
            }
            // A callback field has no meaningful C++ -> C direction: the C side
            // supplies it, never receives it.
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                emit!(out, "  result.{c_name} = value.{} ? (value.{}->empty() ? new char[1]{{0}} : {STRING_DUP_FN}(*value.{})) : nullptr;", field.name, field.name, field.name);
            }
            TypeRef::Object { .. } => {
                emit!(out, "  result.{c_name} = nativeapi::HandleTable::GetInstance().Insert(value.{});", field.name);
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "  result.{c_name} = {STRING_LIST_DUP_FN}(value.{});", field.name);
            }
            TypeRef::Map { .. } => {
                emit!(out, "  result.{c_name} = {STRING_MAP_DUP_FN}(value.{});", field.name);
            }
            TypeRef::Callback { .. } | TypeRef::Optional { .. } => {}
            _ => {
                emit!(out, "  result.{c_name} = value.{};", field.name);
            }
        }
    }
    emit!(out, "  return result;");
    emit!(out, "}}");
    emit!(out);
}

fn render_cpp_struct_converter(out: &mut String, item: &Struct, prefix: &str) {
    emit!(out, "inline bool try_{}(const {}& value, {}& result) {{", c_to_cpp_fn(&item.name), c_type_name(prefix, &item.name), item.qualified_name);
    emit!(out, "  result = {{}};");
    for field in &item.fields {
        let c_name = field.name.to_snake_case();
        match &field.ty {
            TypeRef::String => {
                emit!(out, "  result.{} = value.{c_name} ? value.{c_name} : \"\";", field.name);
            }
            TypeRef::Bytes => {
                emit!(out, "  if (!try_to_cpp_bytes(value.{c_name}, result.{})) return false;", field.name);
            }
            TypeRef::Enum { name, .. } => {
                emit!(out, "  result.{} = {}(value.{c_name});", field.name, c_to_cpp_fn(name));
            }
            TypeRef::Struct { name, .. } => {
                emit!(out, "  if (!try_{}(value.{c_name}, result.{})) return false;", c_to_cpp_fn(name), field.name);
            }
            TypeRef::Callback { .. } => {
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = c_release_user_data_param(&field.name);
                // Created unconditionally, so a NULL callback still releases.
                emit!(out, "  auto {c_name}_holder = nativeapi::capi::UserData::Make(value.{user_data}, value.{release});");
                emit!(out, "  if (value.{c_name}) {{");
                emit!(out, "    auto callback = value.{c_name};");
                emit!(out, "    result.{} = [callback, holder = {c_name}_holder]() {{ if (!holder->revoked()) callback(holder->get()); }};", field.name);
                emit!(out, "  }}");
            }
            TypeRef::Optional { inner } if matches!(inner.as_ref(), TypeRef::String) => {
                emit!(out, "  if (value.{c_name}) result.{} = std::string(value.{c_name});", field.name);
            }
            TypeRef::Object { qualified_name, .. } => {
                emit!(out, "  result.{} = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>(value.{c_name});\n  if (value.{c_name} && !result.{}) return false;", field.name, field.name);
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "  if (value.{c_name}.count < 0 || (value.{c_name}.count && !value.{c_name}.items)) return false;\n  for (long i = 0; i < value.{c_name}.count; ++i) {{\n    if (!value.{c_name}.items[i]) return false;\n    result.{}.emplace_back(value.{c_name}.items[i]);\n  }}", field.name);
            }
            TypeRef::Map { .. } => {
                emit!(out, "  if (value.{c_name}.count < 0 || (value.{c_name}.count && (!value.{c_name}.keys || !value.{c_name}.values))) return false;\n  for (long i = 0; i < value.{c_name}.count; ++i) {{\n    if (!value.{c_name}.keys[i] || !value.{c_name}.values[i]) return false;\n    result.{}[value.{c_name}.keys[i]] = value.{c_name}.values[i];\n  }}", field.name);
            }
            TypeRef::Optional { .. } => {}
            _ => {
                emit!(out, "  result.{} = value.{c_name};", field.name);
            }
        }
    }
    emit!(out, "  return true;");
    emit!(out, "}}");
    emit!(out);
    emit!(out, "inline {} {}(const {}& value) {{", item.qualified_name, c_to_cpp_fn(&item.name), c_type_name(prefix, &item.name));
    emit!(out, "  {} result = {{}};", item.qualified_name);
    emit!(out, "  (void)try_{}(value, result);", c_to_cpp_fn(&item.name));
    emit!(out, "  return result;");
    emit!(out, "}}");
    emit!(out);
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
                emit!(out, "{indent}auto {name}_cpp = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>({name});");
                if header.stem == "clipboard" && *shared {
                    emit!(out, "{indent}if ({name} && !{name}_cpp) {{");
                    fail_return(out, &format!("{indent}  "));
                    emit!(out, "{indent}}}");
                }
                // A shared parameter may legitimately be null (clearing an icon,
                // for instance); a by-value one is about to be dereferenced.
                if !shared {
                    emit!(out, "{indent}if (!{name}_cpp) {{");
                    let _ = type_name;
                    fail_return(out, indent);
                    emit!(out, "{indent}}}");
                }
            }
            TypeRef::Struct {
                name: type_name,
                qualified_name,
            } => {
                emit!(out, "{indent}{qualified_name} {name}_cpp = {{}};");
                emit!(out, "{indent}if (!try_{}({name}, {name}_cpp)) {{", c_to_cpp_fn(type_name));
                fail_return(out, &format!("{indent}  "));
                emit!(out, "{indent}}}");
            }
            TypeRef::Bytes => {
                emit!(out, "{indent}std::vector<uint8_t> {name}_cpp;");
                emit!(out, "{indent}if (!try_to_cpp_bytes({name}, {name}_cpp)) {{");
                fail_return(out, &format!("{indent}  "));
                emit!(out, "{indent}}}");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct {
                    name: type_name,
                    qualified_name,
                } = element.as_ref()
                else {
                    unreachable!()
                };
                emit!(out, "{indent}if ({name}_count > 0 && !{name}) {{");
                fail_return(out, &format!("{indent}  "));
                emit!(out, "{indent}}}");
                emit!(out, "{indent}std::vector<{qualified_name}> {name}_cpp;");
                emit!(out, "{indent}{name}_cpp.reserve({name}_count);");
                emit!(out, "{indent}for (size_t i = 0; i < {name}_count; ++i) {{");
                emit!(out, "{indent}  {name}_cpp.emplace_back();");
                emit!(out, "{indent}  if (!try_{}({name}[i], {name}_cpp.back())) {{", c_to_cpp_fn(type_name));
                fail_return(out, &format!("{indent}    "));
                emit!(out, "{indent}  }}");
                emit!(out, "{indent}}}");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                if header.stem == "clipboard" {
                    emit!(out, "{indent}if ({name}.count < 0 || ({name}.count > 0 && !{name}.items)) {{");
                    fail_return(out, &format!("{indent}  "));
                    emit!(out, "{indent}}}");
                    emit!(out, "{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  if (!{name}.items[i]) {{");
                    fail_return(out, &format!("{indent}    "));
                    emit!(out, "{indent}  }}\n{indent}}}");
                }
                emit!(
                    out,
                    "{indent}std::vector<std::string> {name}_cpp;\n{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  {name}_cpp.emplace_back({name}.items[i] ? {name}.items[i] : \"\");\n{indent}}}"
                );
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}if ({name}.count < 0 || ({name}.count > 0 && (!{name}.keys || !{name}.values))) {{");
                fail_return(out, &format!("{indent}  "));
                emit!(out, "{indent}}}");
                emit!(
                    out,
                    "{indent}std::map<std::string, std::string> {name}_cpp;\n{indent}for (long i = 0; i < {name}.count; ++i) {{\n{indent}  if (!{name}.keys[i] || !{name}.values[i]) {{"
                );
                fail_return(out, &format!("{indent}    "));
                emit!(
                    out,
                    "{indent}  }}\n{indent}  {name}_cpp[{name}.keys[i]] = {name}.values[i];\n{indent}}}"
                );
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
            emit!(out, "{indent}std::optional<std::string> {name}_cpp;\n{indent}if ({name}) {{\n{indent}  {name}_cpp = std::string({name});\n{indent}}}");
        }
        TypeRef::Object { qualified_name, .. } => {
            emit!(out, "{indent}auto {name}_cpp = nativeapi::HandleTable::GetInstance().Resolve<{qualified_name}>({name});");
        }
        TypeRef::Struct {
            name: type_name,
            qualified_name,
        } => {
            emit!(out, "{indent}std::optional<{qualified_name}> {name}_cpp;");
            emit!(out, "{indent}if ({name}) {{");
            emit!(out, "{indent}  {qualified_name} {name}_value = {{}};");
            emit!(out, "{indent}  if (!try_{}(*{name}, {name}_value)) {{", c_to_cpp_fn(type_name));
            fail_return(out, &format!("{indent}    "));
            emit!(out, "{indent}  }}");
            emit!(out, "{indent}  {name}_cpp = std::move({name}_value);");
            emit!(out, "{indent}}}");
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
        emit!(out, "  auto {name}_holder = nativeapi::capi::UserData::Make({}, {});", codegen_shared::naming::c_user_data_param(&param.name), c_release_user_data_param(&param.name));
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

    let fn_sig = params.iter().map(cpp_lambda_param).collect::<Vec<_>>().join(", ");
    let decl_ty = if optional {
        format!("std::optional<std::function<void({fn_sig})>>")
    } else {
        format!("std::function<void({fn_sig})>")
    };
    let fwd = args
        .iter()
        .cloned()
        .chain(std::iter::once(user_data))
        .collect::<Vec<_>>()
        .join(", ");
    emit!(out, "{indent}{decl_ty} {name}_cpp;");
    emit!(out, "{indent}if ({name}) {{");
    emit!(out, "{indent}  {name}_cpp = [{name}, {holder}]({}) {{ if (!{holder}->revoked()) {name}({fwd}); }};", lambda_params.join(", "));
    emit!(out, "{indent}}}");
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
    origins: &TypeOrigins,
    class: &Class,
    method: &Method,
    prefix: &str,
) {
    let symbol = c_method_symbol(prefix, class, method);
    let instance = class.is_instance() && !method.is_static;
    let ret_ty = c_return_type(&method.return_type, prefix);
    let is_void = matches!(method.return_type, TypeRef::Void);
    let fallback = c_default_expr(header, &method.return_type, prefix);
    let exclude_guards =
        codegen_shared::naming::method_optional_exclude_guards(method, &header.stem, origins);

    emit!(out, "{ret_ty} {symbol}({}) {{", c_params(method, Some(class), prefix));
    render_user_data_holders(out, &method.params);

    if !exclude_guards.is_empty() {
        let cond = exclude_guards
            .iter()
            .map(|guard| format!("defined({guard})"))
            .collect::<Vec<_>>()
            .join(" || ");
        emit!(out, "#if {cond}");
        if instance {
            emit!(out, "  (void){};", c_self_param(class));
        }
        for param in &method.params {
            emit!(out, "  (void){};", param.name.to_snake_case());
        }
        if is_void {
            emit!(out, "  return;");
        } else {
            emit!(out, "  return {fallback};");
        }
        emit!(out, "#else");
    }

    let mut bindings = String::new();
    let fail = |buf: &mut String, indent: &str| {
        if is_void {
            emit!(buf, "{indent}  return;");
        } else {
            emit!(buf, "{indent}  return {fallback};");
        }
    };
    render_param_bindings(&mut bindings, header, &method.params, prefix, &fail, "    ");

    let receiver = if instance {
        "self->".to_string()
    } else if class.is_singleton() {
        format!("{}::GetInstance().", class.qualified_name)
    } else {
        format!("{}::", class.qualified_name)
    };
    let call = format!("{receiver}{}({})", method.name, c_call_args(method));
    let ret_expr = c_return_expr(&method.return_type, &call, prefix);

    let call_prefix = match (instance, is_void) {
        (true, true) => format!(
            "  nativeapi::capi::WithHandleVoid<{}>({}, \"{symbol}\", [&](const auto& self)",
            class.qualified_name,
            c_self_param(class)
        ),
        (true, false) => format!(
            "  return nativeapi::capi::WithHandle<{}, {ret_ty}>({}, \"{symbol}\", {fallback}, [&](const auto& self)",
            class.qualified_name,
            c_self_param(class)
        ),
        (false, true) => format!("  nativeapi::capi::CallVoid(\"{symbol}\", [&]()"),
        (false, false) => format!("  return nativeapi::capi::Call<{ret_ty}>(\"{symbol}\", {fallback}, [&]()"),
    };

    if bindings.is_empty() {
        if is_void {
            emit!(out, "{call_prefix} {{ {ret_expr}; }});");
        } else {
            emit!(out, "{call_prefix} -> {ret_ty} {{ return {ret_expr}; }});");
        }
    } else {
        if is_void {
            emit!(out, "{call_prefix} {{");
            out.push_str(&bindings);
            emit!(out, "    {ret_expr};");
        } else {
            emit!(out, "{call_prefix} -> {ret_ty} {{");
            out.push_str(&bindings);
            emit!(out, "    return {ret_expr};");
        }
        emit!(out, "  }});");
    }
    if !exclude_guards.is_empty() {
        emit!(out, "#endif");
    }
    emit!(out, "}}\n");
}

/// Converts a C++ call expression to its C ABI return expression.
fn c_return_expr(ty: &TypeRef, call: &str, prefix: &str) -> String {
    match ty {
        TypeRef::Void => call.to_string(),
        TypeRef::String => format!("{STRING_DUP_FN}({call})"),
        TypeRef::Bytes => format!("{BYTES_DUP_FN}({call})"),
        TypeRef::Struct { name, .. } | TypeRef::Enum { name, .. } => {
            format!("{}({call})", cpp_to_c_fn(name))
        }
        TypeRef::Object {
            qualified_name,
            shared,
            ..
        } => {
            if *shared {
                format!("nativeapi::capi::Insert({call})")
            } else {
                format!("nativeapi::capi::InsertValue<{qualified_name}>({call})")
            }
        }
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::String => format!("{STRING_LIST_DUP_FN}({call})"),
            TypeRef::Enum { name, .. } => format!("to_c_{name}_list({call})"),
            TypeRef::Object { name, shared, .. } => {
                let list_type = c_list_type_name(prefix, name);
                let handle = c_type_name(prefix, name);
                let field = c_list_field(name);
                let helper = if *shared {
                    "MakeSharedHandleList"
                } else {
                    "MakeValueHandleList"
                };
                format!("nativeapi::capi::{helper}<{list_type}, {handle}, &{list_type}::{field}>({call})")
            }
            _ => call.to_string(),
        },
        TypeRef::Map { .. } => format!("{STRING_MAP_DUP_FN}({call})"),
        TypeRef::Optional { inner } => match inner.as_ref() {
            TypeRef::String => format!("nativeapi::capi::OptionalToCStr({call})"),
            TypeRef::Object { .. } => format!("nativeapi::capi::InsertOptional({call})"),
            _ => call.to_string(),
        },
        _ => call.to_string(),
    }
}

fn c_default_expr(header: &Header, ty: &TypeRef, prefix: &str) -> String {
    match ty {
        TypeRef::Void => String::new(),
        TypeRef::Bool => "false".to_string(),
        TypeRef::Int { .. } | TypeRef::Float { .. } | TypeRef::Object { .. } => "0".to_string(),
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
            format!("static_cast<{}>({fallback})", c_type_name(prefix, name))
        }
        TypeRef::Struct { name, .. } => format!("{}{{}}", c_type_name(prefix, name)),
        TypeRef::Bytes => format!("{BYTES_TYPE}{{}}"),
        TypeRef::Vector { element } => {
            let list_type = match element.as_ref() {
                TypeRef::Object { name, .. } | TypeRef::Enum { name, .. } => {
                    c_list_type_name(prefix, name)
                }
                TypeRef::String => STRING_LIST_TYPE.to_string(),
                _ => "void*".to_string(),
            };
            format!("{list_type}{{}}")
        }
        TypeRef::Map { .. } => format!("{STRING_MAP_TYPE}{{}}"),
        TypeRef::Optional { inner } => c_default_expr(header, inner, prefix),
        TypeRef::Alias { underlying, .. } => c_default_expr(header, underlying, prefix),
        TypeRef::String | TypeRef::CString | TypeRef::RawPointer | TypeRef::Callback { .. } => {
            "nullptr".to_string()
        }
        TypeRef::Unsupported { .. } => "{}".to_string(),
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
    let ret_ty = c_type_name(prefix, &class.name);
    emit!(out, "{ret_ty} {symbol}({}) {{", c_ctor_params(class, ctor, prefix));
    render_user_data_holders(out, &ctor.params);
    let mut bindings = String::new();
    let fail = |buf: &mut String, indent: &str| emit!(buf, "{indent}  return 0;");
    render_param_bindings(&mut bindings, &empty_header(), &ctor.params, prefix, &fail, "    ");
    let make_expr = format!(
        "nativeapi::capi::Insert(std::make_shared<{}>({}))",
        class.qualified_name,
        ctor_call_args(ctor)
    );
    if bindings.is_empty() {
        emit!(out, "  return nativeapi::capi::Call<{ret_ty}>(\"{symbol}\", 0, [&]() -> {ret_ty} {{ return {make_expr}; }});");
    } else {
        emit!(out, "  return nativeapi::capi::Call<{ret_ty}>(\"{symbol}\", 0, [&]() -> {ret_ty} {{");
        out.push_str(&bindings);
        emit!(out, "    return {make_expr};\n  }});");
    }
    emit!(out, "}}\n");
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
        emit!(out, "void* {}({handle} {self_param}) {{ return nativeapi::capi::GetNativeObject<{cpp}>({self_param}); }}", c_native_object_symbol(prefix, &class.name));
    }

    emit!(out, "void {}({handle} {self_param}) {{ nativeapi::capi::Release({self_param}); }}", c_free_symbol(prefix, &class.name));

    if listed {
        emit!(out, "void {}({list_type}* list) {{ nativeapi::capi::FreeHandleList<{list_type}, {handle}, &{list_type}::{field}>(list); }}", c_list_free_symbol(prefix, &class.name));
        emit!(out, "void {}({list_type}* list) {{ nativeapi::capi::ReleaseHandleList<{list_type}, {handle}, &{list_type}::{field}>(list); }}", c_list_release_symbol(prefix, &class.name));
    }
    emit!(out);
}

/// Struct constants, static factories and const accessors.
fn render_struct_api(out: &mut String, item: &Struct, prefix: &str) {
    let c_name = c_type_name(prefix, &item.name);

    for constant in &item.constants {
        emit!(out, "const {c_name} {} = {}({}::{constant});", c_struct_constant(prefix, &item.name, constant), cpp_to_c_fn(&item.name), item.qualified_name);
    }
    if !item.constants.is_empty() {
        emit!(out);
    }

    let scratch = empty_header();
    for method in &item.methods {
        let symbol = c_struct_method_symbol(prefix, item, method);
        let ret_ty = c_return_type(&method.return_type, prefix);
        let is_void = matches!(method.return_type, TypeRef::Void);
        let fallback = c_default_expr(&scratch, &method.return_type, prefix);
        emit!(out, "{ret_ty} {symbol}({}) {{", c_struct_method_params(item, method, prefix));
        let mut bindings = String::new();
        let receiver = if method.is_static {
            format!("{}::", item.qualified_name)
        } else {
            emit!(&mut bindings, "    const auto self = {}({});", c_to_cpp_fn(&item.name), item.name.to_snake_case());
            "self.".to_string()
        };
        let fail = |buf: &mut String, indent: &str| {
            if is_void {
                emit!(buf, "{indent}  return;");
            } else {
                emit!(buf, "{indent}  return {fallback};");
            }
        };
        render_param_bindings(&mut bindings, &scratch, &method.params, prefix, &fail, "    ");
        let call = format!("{receiver}{}({})", method.name, c_call_args(method));
        let ret_expr = c_return_expr(&method.return_type, &call, prefix);
        if bindings.is_empty() {
            if is_void {
                emit!(out, "  nativeapi::capi::CallVoid(\"{symbol}\", [&]() {{ {ret_expr}; }});");
            } else {
                emit!(out, "  return nativeapi::capi::Call<{ret_ty}>(\"{symbol}\", {fallback}, [&]() -> {ret_ty} {{ return {ret_expr}; }});");
            }
        } else {
            if is_void {
                emit!(out, "  nativeapi::capi::CallVoid(\"{symbol}\", [&]() {{");
                out.push_str(&bindings);
                emit!(out, "    {ret_expr};\n  }});");
            } else {
                emit!(out, "  return nativeapi::capi::Call<{ret_ty}>(\"{symbol}\", {fallback}, [&]() -> {ret_ty} {{");
                out.push_str(&bindings);
                emit!(out, "    return {ret_expr};\n  }});");
            }
        }
        emit!(out, "}}\n");
    }

    render_c_free(out, item, prefix);
}

fn render_c_free(out: &mut String, item: &Struct, prefix: &str) {
    let mut body = String::new();
    for field in &item.fields {
        release_value(
            &mut body,
            &field.ty,
            &format!("value->{}", field.name.to_snake_case()),
            "  ",
            prefix,
        );
    }
    let sym = c_free_symbol(prefix, &item.name);
    let c_ty = c_type_name(prefix, &item.name);
    if body.is_empty() {
        emit!(out, "void {sym}({c_ty}* value) {{ (void)value; }}\n");
    } else {
        emit!(out, "void {sym}({c_ty}* value) {{");
        emit!(out, "  if (!value) return;");
        out.push_str(&body);
        emit!(out, "}}\n");
    }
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
    let self_param = c_self_param(class);
    let conv = cpp_event_converter(&group.name);
    let free = cpp_event_releaser(&group.name);
    let qn = &group.qualified_name;
    let cqn = &class.qualified_name;

    // add_listener
    emit!(out, "{LISTENER_ID_TYPE} {}({receiver_param}{callback_type} callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data) {{", c_add_listener_symbol(prefix, &class.name));
    emit!(out, "  auto holder = nativeapi::capi::UserData::Make(user_data, release_user_data);");
    if instance {
        emit!(out, "  auto self = nativeapi::HandleTable::GetInstance().Resolve<{cqn}>({self_param});");
        emit!(out, "  return self ? nativeapi::capi::AddSyncListener<{qn}, {event_type}, {conv}, {free}>(*self, callback, std::move(holder)) : 0;\n}}\n");
    } else {
        emit!(out, "  return nativeapi::capi::AddSyncListener<{qn}, {event_type}, {conv}, {free}>({cqn}::GetInstance(), callback, std::move(holder));\n}}\n");
    }

    render_async_listener_impl(out, group, class, prefix);

    // remove_listener
    emit!(out, "bool {}({receiver_param}{LISTENER_ID_TYPE} listener_id) {{", c_remove_listener_symbol(prefix, &class.name));
    if instance {
        emit!(out, "  auto self = nativeapi::HandleTable::GetInstance().Resolve<{cqn}>({self_param});");
        emit!(out, "  return self ? nativeapi::capi::RemoveListener(*self, listener_id) : false;\n}}\n");
    } else {
        emit!(out, "  return nativeapi::capi::RemoveListener({cqn}::GetInstance(), listener_id);\n}}\n");
    }
}

fn render_async_listener_impl(out: &mut String, group: &EventGroup, class: &Class, prefix: &str) {
    let callback = c_event_callback_type(prefix, &group.name);
    let event_type = c_type_name(prefix, &group.name);
    let receiver_param = listener_receiver_param(class, prefix);
    let conv = cpp_event_converter(&group.name);
    let free = cpp_event_releaser(&group.name);
    let qn = &group.qualified_name;
    let cqn = &class.qualified_name;
    let mut extract = String::new();
    for field in &group.common {
        if matches!(&field.ty, TypeRef::Object { name, shared: true, .. } if name == "EventRequest") {
            emit!(&mut extract, "    request = event.Get{}();", field.name);
        }
    }
    for variant in &group.variants {
        for field in &variant.fields {
            if matches!(&field.ty, TypeRef::Object { name, shared: true, .. } if name == "EventRequest") {
                emit!(&mut extract, "    if (const auto* typed = dynamic_cast<const {}*>(&event)) request = typed->Get{}();", variant.qualified_name, field.name);
            }
        }
    }
    let extractor = if extract.is_empty() {
        format!("[](const {qn}&) -> std::shared_ptr<nativeapi::EventRequest> {{ return nullptr; }}")
    } else {
        format!("[](const {qn}& event) -> std::shared_ptr<nativeapi::EventRequest> {{\n    std::shared_ptr<nativeapi::EventRequest> request;\n{extract}    return request;\n  }}")
    };
    emit!(out, "{LISTENER_ID_TYPE} {}_async({receiver_param}{callback}_async callback, void* user_data, {RELEASE_USER_DATA_TYPE} release_user_data) {{", c_add_listener_symbol(prefix, &class.name));
    emit!(out, "  auto holder = nativeapi::capi::UserData::Make(user_data, release_user_data);");
    if class.is_instance() {
        emit!(out, "  auto self = nativeapi::HandleTable::GetInstance().Resolve<{cqn}>({});", c_self_param(class));
        emit!(out, "  return self ? nativeapi::capi::AddAsyncListener<{qn}, {event_type}, {conv}, {free}>(*self, callback, std::move(holder), {extractor}) : 0;\n}}\n");
    } else {
        emit!(out, "  return nativeapi::capi::AddAsyncListener<{qn}, {event_type}, {conv}, {free}>({cqn}::GetInstance(), callback, std::move(holder), {extractor});\n}}\n");
    }
}

/// The C++ -> C converter for an event hierarchy, plus its releaser.
fn render_event_bridge(out: &mut String, api: &Api, group: &EventGroup, prefix: &str) {
    let c_name = c_type_name(prefix, &group.name);

    emit!(out, "bool {}(const {}& event, {c_name}* out) {{", cpp_event_converter(&group.name), group.qualified_name);
    emit!(out, "  if (!out) {{");
    emit!(out, "    return false;");
    emit!(out, "  }}");
    emit!(out, "  *out = {c_name}{{}};");
    for field in &group.common {
        render_event_field_assign(out, "out->", "event.", field, "  ");
    }
    for variant in &group.variants {
        emit!(out, "  if (const auto* typed = dynamic_cast<const {}*>(&event)) {{", variant.qualified_name);
        emit!(out, "    out->type = {};", c_event_variant(prefix, &group.name, &variant.discriminant));
        let target = format!(
            "out->data.{}.",
            c_event_variant_field(&variant.discriminant)
        );
        for field in &variant.fields {
            render_event_field_assign(out, &target, "typed->", field, "    ");
        }
        if variant.fields.is_empty() {
            emit!(out, "    (void)typed;");
        }
        emit!(out, "    return true;");
        emit!(out, "  }}");
    }
    emit!(out, "  return false;");
    emit!(out, "}}");
    emit!(out);

    emit!(out, "void {}({c_name}* value) {{", cpp_event_releaser(&group.name));
    emit!(out, "  if (!value) {{");
    emit!(out, "    return;");
    emit!(out, "  }}");
    for field in &group.common {
        render_event_field_release(out, api, "value->", field, "  ", prefix);
    }
    for variant in &group.variants {
        if variant.fields.iter().all(|field| !event_field_owns(api, field)) {
            continue;
        }
        emit!(out, "  if (value->type == {}) {{", c_event_variant(prefix, &group.name, &variant.discriminant));
        let target = format!(
            "value->data.{}.",
            c_event_variant_field(&variant.discriminant)
        );
        for field in &variant.fields {
            render_event_field_release(out, api, &target, field, "    ", prefix);
        }
        emit!(out, "  }}");
    }
    emit!(out, "}}");
    emit!(out);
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
            emit!(out, "{indent}{target}{name} = {STRING_DUP_FN}({getter});");
        }
        TypeRef::Bytes => {
            emit!(out, "{indent}{target}{name} = {BYTES_DUP_FN}({getter});");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            emit!(out, "{indent}{target}{name} = {STRING_LIST_DUP_FN}({getter});");
        }
        TypeRef::Map { .. } => {
            emit!(out, "{indent}{target}{name} = {STRING_MAP_DUP_FN}({getter});");
        }
        TypeRef::Enum {
            name: type_name, ..
        }
        | TypeRef::Struct {
            name: type_name, ..
        } => {
            emit!(out, "{indent}{target}{name} = {}({getter});", cpp_to_c_fn(type_name));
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
                emit!(out, "{indent}{target}{name} = nativeapi::HandleTable::GetInstance().Insert({getter});");
            } else {
                emit!(out, "{indent}{target}{name} = nativeapi::HandleTable::GetInstance().Insert(\n{indent}    std::make_shared<{qualified_name}>({getter}));");
            }
        }
        _ => {
            emit!(out, "{indent}{target}{name} = {getter};");
        }
    }
}

fn render_event_field_release(
    out: &mut String,
    api: &Api,
    target: &str,
    field: &Field,
    indent: &str,
    prefix: &str,
) {
    let name = field.name.to_snake_case();
    match &field.ty {
        TypeRef::String => {
            emit!(out, "{indent}{STRING_FREE_FN}({target}{name});");
            emit!(out, "{indent}{target}{name} = nullptr;");
        }
        TypeRef::Bytes => {
            emit!(out, "{indent}{BYTES_FREE_FN}({target}{name});");
            emit!(out, "{indent}{target}{name} = {{nullptr, 0}};");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            emit!(out, "{indent}{STRING_LIST_FREE_FN}(&{target}{name});");
        }
        TypeRef::Map { .. } => {
            emit!(out, "{indent}{STRING_MAP_FREE_FN}(&{target}{name});");
        }
        TypeRef::Struct {
            name: type_name, ..
        } if struct_owns_c_memory(api, type_name) => {
            emit!(
                out,
                "{indent}{}(&{target}{name});",
                c_free_symbol(prefix, type_name)
            );
        }
        TypeRef::Object { .. } => {
            emit!(out, "{indent}nativeapi::HandleTable::GetInstance().Release({target}{name});");
            emit!(out, "{indent}{target}{name} = 0;");
        }
        _ => {}
    }
}

fn struct_owns_c_memory(api: &Api, name: &str) -> bool {
    fn type_owns(api: &Api, ty: &TypeRef, visited: &mut BTreeSet<String>) -> bool {
        match ty {
            TypeRef::String | TypeRef::Bytes | TypeRef::Object { .. } | TypeRef::Map { .. } => {
                true
            }
            TypeRef::Optional { inner } => type_owns(api, inner, visited),
            TypeRef::Vector { element } => matches!(
                element.as_ref(),
                TypeRef::String | TypeRef::Enum { .. } | TypeRef::Object { .. }
            ) || type_owns(api, element, visited),
            TypeRef::Struct { name, .. } => struct_owns(api, name, visited),
            _ => false,
        }
    }

    fn struct_owns(api: &Api, name: &str, visited: &mut BTreeSet<String>) -> bool {
        if !visited.insert(name.to_string()) {
            return false;
        }
        api.headers
            .iter()
            .flat_map(|header| header.structs.iter())
            .find(|item| item.name == name)
            .is_some_and(|item| {
                item.fields
                    .iter()
                    .any(|field| type_owns(api, &field.ty, visited))
            })
    }

    struct_owns(api, name, &mut BTreeSet::new())
}

fn event_field_owns(api: &Api, field: &Field) -> bool {
    match &field.ty {
        TypeRef::String | TypeRef::Bytes | TypeRef::Object { .. } | TypeRef::Map { .. } => true,
        TypeRef::Vector { element } => matches!(element.as_ref(), TypeRef::String),
        TypeRef::Struct { name, .. } => struct_owns_c_memory(api, name),
        _ => false,
    }
}

/// Returns true if any signature uses the shared string containers.
fn header_uses_string_containers(header: &Header) -> bool {
    let is_container = |ty: &TypeRef| {
        let inner = ty.unwrap_optional();
        matches!(inner, TypeRef::Map { .. })
            || matches!(inner, TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String))
    };
    header.classes.iter().any(|class| {
        class.methods.iter().any(|method| {
            is_container(&method.return_type) || method.params.iter().any(|p| is_container(&p.ty))
        }) || class
            .constructors
            .iter()
            .any(|ctor| ctor.params.iter().any(|p| is_container(&p.ty)))
    }) || header.structs.iter().any(|item| {
        item.fields.iter().any(|field| is_container(&field.ty))
            || item.methods.iter().any(|method| {
                is_container(&method.return_type)
                    || method.params.iter().any(|p| is_container(&p.ty))
            })
    }) || header.events.iter().any(|group| {
        group.common.iter().any(|field| is_container(&field.ty))
            || group
                .variants
                .iter()
                .any(|variant| variant.fields.iter().any(|field| is_container(&field.ty)))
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
    fn event_releaser_frees_owned_nested_structs_with_prefix_and_skips_pods() {
        let string_map = TypeRef::Map {
            key: Box::new(TypeRef::String),
            value: Box::new(TypeRef::String),
        };
        let response_struct = Struct {
            name: "HttpResponse".into(),
            qualified_name: "nativeapi::HttpResponse".into(),
            fields: vec![
                Field {
                    name: "headers".into(),
                    ty: string_map,
                },
                Field {
                    name: "body".into(),
                    ty: TypeRef::Bytes,
                },
                Field {
                    name: "error_message".into(),
                    ty: TypeRef::String,
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        let pod_struct = Struct {
            name: "Point".into(),
            qualified_name: "nativeapi::Point".into(),
            fields: vec![Field {
                name: "x".into(),
                ty: TypeRef::Float {
                    name: "double".into(),
                },
            }],
            methods: vec![],
            constants: vec![],
        };
        let response_field = Field {
            name: "Response".into(),
            ty: TypeRef::Struct {
                name: "HttpResponse".into(),
                qualified_name: "nativeapi::HttpResponse".into(),
            },
        };
        let pod_field = Field {
            name: "Position".into(),
            ty: TypeRef::Struct {
                name: "Point".into(),
                qualified_name: "nativeapi::Point".into(),
            },
        };
        let group = EventGroup {
            name: "HttpClientEvent".into(),
            qualified_name: "nativeapi::HttpClientEvent".into(),
            common: vec![],
            variants: vec![
                codegen_shared::ir::EventVariant {
                    name: "HttpClientResponseEvent".into(),
                    qualified_name: "nativeapi::HttpClientResponseEvent".into(),
                    discriminant: "Response".into(),
                    fields: vec![response_field.clone()],
                },
                codegen_shared::ir::EventVariant {
                    name: "HttpClientPositionEvent".into(),
                    qualified_name: "nativeapi::HttpClientPositionEvent".into(),
                    discriminant: "Position".into(),
                    fields: vec![pod_field.clone()],
                },
            ],
        };
        let api = Api {
            headers: vec![Header {
                path: std::path::PathBuf::from("http_client.h"),
                stem: "http_client".into(),
                namespace: "nativeapi".into(),
                aliases: vec![],
                enums: vec![],
                structs: vec![response_struct, pod_struct],
                classes: vec![],
                events: vec![group.clone()],
            }],
            diagnostics: vec![],
            docs: Default::default(),
        };

        assert!(event_field_owns(&api, &response_field));
        assert!(!event_field_owns(&api, &pod_field));

        let mut out = String::new();
        render_event_bridge(&mut out, &api, &group, "custom_");
        assert!(out.contains("if (value->type == CUSTOM_HTTP_CLIENT_EVENT_TYPE_RESPONSE)"));
        assert!(out.contains("custom_http_response_free(&value->data.response.response);"));
        assert!(!out.contains("CUSTOM_HTTP_CLIENT_EVENT_TYPE_POSITION)"));
        assert!(!out.contains("custom_point_free"));
    }

    #[test]
    fn string_map_fields_in_structs_events_params_and_callbacks_use_helpers() {
        let string_map = TypeRef::Map {
            key: Box::new(TypeRef::String),
            value: Box::new(TypeRef::String),
        };
        let options = Struct {
            name: "HttpRequestOptions".into(),
            qualified_name: "nativeapi::HttpRequestOptions".into(),
            fields: vec![Field {
                name: "headers".into(),
                ty: string_map.clone(),
            }],
            methods: vec![],
            constants: vec![],
        };

        let mut struct_conv = String::new();
        render_c_struct_converter(&mut struct_conv, &options, "native_");
        render_cpp_struct_converter(&mut struct_conv, &options, "native_");
        assert!(struct_conv.contains("result.headers = to_c_string_map(value.headers);"));
        assert!(!struct_conv.contains("result.headers = value.headers;"));
        assert!(struct_conv.contains(
            "if (value.headers.count < 0 || (value.headers.count && (!value.headers.keys || !value.headers.values))) return false;"
        ));
        assert!(struct_conv.contains("if (!value.headers.keys[i] || !value.headers.values[i]) return false;"));
        assert!(struct_conv.contains("result.headers[value.headers.keys[i]] = value.headers.values[i];"));

        let mut struct_api = String::new();
        render_struct_api(&mut struct_api, &options, "native_");
        assert!(struct_api.contains("native_string_map_free(&value->headers);"));

        let headers_field = Field {
            name: "Headers".into(),
            ty: string_map.clone(),
        };
        let empty_api = Api {
            headers: vec![],
            diagnostics: vec![],
            docs: Default::default(),
        };
        assert!(event_field_owns(&empty_api, &headers_field));
        let mut event_assign = String::new();
        render_event_field_assign(
            &mut event_assign,
            "out->data.response.",
            "typed->",
            &headers_field,
            "    ",
        );
        assert!(event_assign.contains("out->data.response.headers = to_c_string_map(typed->GetHeaders());"));
        let mut event_release = String::new();
        render_event_field_release(
            &mut event_release,
            &empty_api,
            "value->data.response.",
            &headers_field,
            "    ",
            "native_",
        );
        assert!(event_release.contains("native_string_map_free(&value->data.response.headers);"));

        let header = Header {
            path: std::path::PathBuf::from("http_client.h"),
            stem: "http_client".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![options],
            classes: vec![],
            events: vec![],
        };
        assert!(header_uses_string_containers(&header));
        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = codegen_shared::naming::type_origins(&api);
        let c_header = render_c_header(
            &api,
            &header,
            &origins,
            &BTreeSet::new(),
            Path::new("."),
            "native_",
        );
        assert!(c_header.contains("#include \"string_utils_c.h\""));

        let mut bindings = String::new();
        let params = vec![Param {
            name: "headers".into(),
            ty: string_map.clone(),
            has_default: false,
        }];
        render_param_bindings(
            &mut bindings,
            &header,
            &params,
            "native_",
            &|buf, indent| emit!(buf, "{indent}return false;"),
            "  ",
        );
        assert!(bindings.contains("headers.keys"));
        assert!(bindings.contains("headers.values"));
        assert!(!bindings.contains("headers.entries"));

        let mut callback = String::new();
        render_payload_callback(&mut callback, "on_headers", &[string_map], "");
        assert!(callback.contains("to_c_string_map(arg0)"));
        assert!(callback.contains("native_string_map_free(&value->arg0)"));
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

    #[test]
    fn methods_referencing_optional_modules_emit_exclude_guards() {
        use codegen_shared::ir::ClassKind;
        use std::path::PathBuf;

        let taskbar_method = Method {
            name: "GetTaskbar".into(),
            return_type: TypeRef::Object {
                name: "WindowTaskbar".into(),
                qualified_name: "nativeapi::WindowTaskbar".into(),
                shared: true,
            },
            params: vec![],
            is_const: true,
            is_static: false,
        };
        let window_class = Class {
            name: "Window".into(),
            qualified_name: "nativeapi::Window".into(),
            kind: ClassKind::Instance,
            native_object: false,
            constructors: vec![],
            methods: vec![taskbar_method],
            event: None,
            base: None,
        };
        let taskbar_class = Class {
            name: "WindowTaskbar".into(),
            qualified_name: "nativeapi::WindowTaskbar".into(),
            kind: ClassKind::Instance,
            native_object: false,
            constructors: vec![],
            methods: vec![],
            event: None,
            base: None,
        };
        let window_header = Header {
            stem: "window".into(),
            path: PathBuf::from("window.h"),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![],
            classes: vec![window_class],
            events: vec![],
        };
        let taskbar_header = Header {
            stem: "window_taskbar".into(),
            path: PathBuf::from("window_taskbar.h"),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![],
            classes: vec![taskbar_class],
            events: vec![],
        };
        let api = Api {
            headers: vec![window_header.clone(), taskbar_header],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = codegen_shared::naming::type_origins(&api);
        let files = generate(
            &api,
            &window_header,
            &origins,
            std::path::Path::new("out"),
            "native_",
        );
        let cpp = &files[1].contents;
        assert!(cpp.contains("#if defined(NATIVEAPI_EXCLUDE_WINDOW_TASKBAR)"));
        assert!(cpp.contains("return 0;"));
        assert!(cpp.contains("#else"));
        assert!(cpp.contains("#endif"));
    }

    #[test]
    fn bytes_c_abi_generates_and_roundtrips_embedded_nul_and_empty_buffers() {
        use codegen_shared::ir::{ClassKind, Constructor, EventVariant};
        use std::path::PathBuf;

        let packet = Struct {
            name: "BinaryPacket".into(),
            qualified_name: "nativeapi::BinaryPacket".into(),
            fields: vec![
                Field {
                    name: "label".into(),
                    ty: TypeRef::String,
                },
                Field {
                    name: "payload".into(),
                    ty: TypeRef::Bytes,
                },
            ],
            methods: vec![],
            constants: vec![],
        };
        let event_group = EventGroup {
            name: "BinaryEvent".into(),
            qualified_name: "nativeapi::BinaryEvent".into(),
            common: vec![Field {
                name: "Header".into(),
                ty: TypeRef::Bytes,
            }],
            variants: vec![EventVariant {
                name: "BinaryChunkEvent".into(),
                qualified_name: "nativeapi::BinaryChunkEvent".into(),
                discriminant: "Chunk".into(),
                fields: vec![Field {
                    name: "Chunk".into(),
                    ty: TypeRef::Bytes,
                }],
            }],
        };
        let class = Class {
            name: "BinaryBridge".into(),
            qualified_name: "nativeapi::BinaryBridge".into(),
            kind: ClassKind::Instance,
            native_object: false,
            base: None,
            constructors: vec![Constructor {
                params: vec![Param {
                    name: "seed".into(),
                    ty: TypeRef::Bytes,
                    has_default: false,
                }],
            }],
            methods: vec![
                Method {
                    name: "Write".into(),
                    return_type: TypeRef::Bool,
                    params: vec![Param {
                        name: "data".into(),
                        ty: TypeRef::Bytes,
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: false,
                },
                Method {
                    name: "Read".into(),
                    return_type: TypeRef::Bytes,
                    params: vec![],
                    is_const: true,
                    is_static: false,
                },
                Method {
                    name: "EchoPacket".into(),
                    return_type: TypeRef::Struct {
                        name: "BinaryPacket".into(),
                        qualified_name: "nativeapi::BinaryPacket".into(),
                    },
                    params: vec![Param {
                        name: "packet".into(),
                        ty: TypeRef::Struct {
                            name: "BinaryPacket".into(),
                            qualified_name: "nativeapi::BinaryPacket".into(),
                        },
                        has_default: false,
                    }],
                    is_const: true,
                    is_static: false,
                },
                Method {
                    name: "ReadAsync".into(),
                    return_type: TypeRef::Void,
                    params: vec![Param {
                        name: "callback".into(),
                        ty: TypeRef::Callback {
                            params: vec![TypeRef::Bool, TypeRef::Bytes],
                        },
                        has_default: false,
                    }],
                    is_const: false,
                    is_static: false,
                },
            ],
            event: Some("BinaryEvent".into()),
        };
        let header = Header {
            path: PathBuf::from("src/binary_bridge.h"),
            stem: "binary_bridge".into(),
            namespace: "nativeapi".into(),
            aliases: vec![],
            enums: vec![],
            structs: vec![packet],
            classes: vec![class],
            events: vec![event_group],
        };
        let api = Api {
            headers: vec![header.clone()],
            diagnostics: vec![],
            docs: Default::default(),
        };
        let origins = codegen_shared::naming::type_origins(&api);
        let common_h = generate_common(Path::new("src/capi"), "native_");
        let common_cpp = generate_common_source(Path::new("src/capi"), "native_");
        let helpers_h = generate_helpers(Path::new("src/capi"), "native_");
        let files = generate(&api, &header, &origins, Path::new("src/capi"), "native_");
        let h = &files[0].contents;
        let cpp = &files[1].contents;

        // Verify common C ABI definitions.
        assert!(common_h.contents.contains("const uint8_t* data;\n  size_t length;\n} native_bytes_view_t;"));
        assert!(common_h.contents.contains("uint8_t* data;\n  size_t length;\n} native_bytes_t;"));
        assert!(common_h.contents.contains("FFI_PLUGIN_EXPORT void free_native_bytes(native_bytes_t bytes);"));
        assert!(common_h.contents.contains("native_bytes_t to_c_bytes(const std::vector<uint8_t>& value);"));
        assert!(common_h.contents.contains("inline bool try_to_cpp_bytes(native_bytes_view_t view, std::vector<uint8_t>& out)"));
        assert!(common_cpp.contents.contains("void free_native_bytes(native_bytes_t bytes)"));

        // Verify generated module header & implementation.
        assert!(h.contains("typedef void (*native_binary_bridge_read_async_callback_t)(bool arg0, native_bytes_view_t arg1, native_event_delivery_t delivery, void* user_data);"));
        assert!(h.contains("native_bytes_t payload;"));
        assert!(h.contains("native_bytes_t header;"));
        assert!(h.contains("native_bytes_t chunk;"));
        assert!(h.contains("native_binary_bridge_t native_binary_bridge_create(native_bytes_view_t seed);"));
        assert!(h.contains("bool native_binary_bridge_write(native_binary_bridge_t binary_bridge, native_bytes_view_t data);"));
        assert!(h.contains("native_bytes_t native_binary_bridge_read(native_binary_bridge_t binary_bridge);"));
        assert!(h.contains("result.payload = to_c_bytes(value.payload);"));
        assert!(h.contains("if (!try_to_cpp_bytes(value.payload, result.payload)) return false;"));

        assert!(cpp.contains("free_native_bytes(value->payload);"));
        assert!(cpp.contains("if (!try_to_cpp_bytes(data, data_cpp))"));
        assert!(cpp.contains("return to_c_bytes(self->Read());"));
        assert!(cpp.contains("out->header = to_c_bytes(event.GetHeader());"));
        assert!(cpp.contains("out->data.chunk.chunk = to_c_bytes(typed->GetChunk());"));
        assert!(cpp.contains("free_native_bytes(value->header);"));
        assert!(cpp.contains("free_native_bytes(value->data.chunk.chunk);"));
        assert!(cpp.contains("native_bytes_view_t{payload->arg1.data, payload->arg1.length}"));

        // Compile and run an end-to-end C++17 C ABI round-trip test verifying embedded
        // 0x00 bytes, 0-length empty buffers, invalid null+nonzero rejection, struct,
        // event, and callback delivery paths.
        if cfg!(unix) {
            let dir = std::env::temp_dir().join(format!(
                "nativeapi_capi_bytes_roundtrip_{}",
                std::process::id()
            ));
            let _ = std::fs::remove_dir_all(&dir);
            let src_dir = dir.join("src");
            let capi_dir = src_dir.join("capi");
            let foundation_dir = src_dir.join("foundation");
            std::fs::create_dir_all(&capi_dir).unwrap();
            std::fs::create_dir_all(&foundation_dir).unwrap();

            // Write generated C ABI files.
            std::fs::write(capi_dir.join("common_c.h"), &common_h.contents).unwrap();
            std::fs::write(capi_dir.join("common_c.cpp"), &common_cpp.contents).unwrap();
            std::fs::write(capi_dir.join("capi_helpers.h"), &helpers_h.contents).unwrap();
            std::fs::write(capi_dir.join("binary_bridge_c.h"), h).unwrap();
            std::fs::write(capi_dir.join("binary_bridge_c.cpp"), cpp).unwrap();

            // Minimal runtime stubs for compiling the generated C ABI standalone.
            std::fs::write(
                capi_dir.join("string_utils_c.h"),
                r#"#pragma once
#include <cstring>
#include <new>
#include <string>
inline char* to_c_str(const std::string& s) {
  if (s.empty()) return nullptr;
  char* p = new (std::nothrow) char[s.size() + 1];
  if (p) std::memcpy(p, s.c_str(), s.size() + 1);
  return p;
}
inline void free_c_str(char* p) { delete[] p; }
"#,
            )
            .unwrap();
            std::fs::write(
                capi_dir.join("user_data.h"),
                r#"#pragma once
#include <atomic>
#include <memory>
#include "common_c.h"
namespace nativeapi::capi {
struct RevokedUserData { static void Revoke(void*) {} };
struct UserData {
  void* ptr;
  native_release_user_data_t release;
  static std::shared_ptr<UserData> Make(void* p, native_release_user_data_t r) {
    return std::shared_ptr<UserData>(new UserData{p, r});
  }
  ~UserData() { if (release) release(ptr); }
  void* get() const { return ptr; }
  bool revoked() const { return false; }
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                foundation_dir.join("dispatcher.h"),
                r#"#pragma once
#include <functional>
namespace nativeapi {
inline bool RunOnMainThread(const std::function<void()>& fn) { fn(); return true; }
inline bool IsMainThreadDispatchSupported() { return true; }
}
"#,
            )
            .unwrap();
            std::fs::write(
                foundation_dir.join("log.h"),
                "#pragma once\n#include <sstream>\n#define NATIVEAPI_LOG_ERROR(tag, msg) do { std::ostringstream _s; _s << tag << msg; } while (0)\n",
            )
            .unwrap();
            std::fs::write(
                foundation_dir.join("event_request.h"),
                r#"#pragma once
#include <memory>
namespace nativeapi {
struct EventDecision { void Accept() {} void Cancel() {} };
struct EventRequest {
  bool IsCancelable() const { return false; }
  std::shared_ptr<EventDecision> Defer() { return nullptr; }
  void Cancel() {}
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                foundation_dir.join("event_listener_dispatch.h"),
                r#"#pragma once
#include <atomic>
#include <functional>
#include <memory>
namespace nativeapi::detail {
struct EventListenerDispatch {
  template <typename EventT, typename EmitterT, typename Fn>
  static size_t AddListener(EmitterT& emitter, Fn&& fn, std::shared_ptr<std::atomic<bool>>) {
    return emitter.template AddListener<EventT>(std::forward<Fn>(fn));
  }
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                foundation_dir.join("handle_table.h"),
                r#"#pragma once
#include <cstdint>
#include <memory>
#include <unordered_map>
namespace nativeapi {
using HandleValue = uint64_t;
class HandleTable {
 public:
  static HandleTable& GetInstance() { static HandleTable t; return t; }
  template <typename T>
  uint64_t Insert(std::shared_ptr<T> ptr) {
    if (!ptr) return 0;
    uint64_t id = ++next_;
    slots_[id] = std::move(ptr);
    return id;
  }
  template <typename T>
  std::shared_ptr<T> Resolve(uint64_t id) {
    auto it = slots_.find(id);
    if (it == slots_.end()) return nullptr;
    return std::static_pointer_cast<T>(it->second);
  }
  uint64_t Retain(uint64_t id) {
    auto it = slots_.find(id);
    if (it == slots_.end()) return 0;
    uint64_t copy = ++next_;
    slots_[copy] = it->second;
    return copy;
  }
  void Release(uint64_t id) { slots_.erase(id); }
 private:
  uint64_t next_ = 0;
  std::unordered_map<uint64_t, std::shared_ptr<void>> slots_;
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                capi_dir.join("event_delivery.h"),
                r#"#pragma once
#include <atomic>
#include <memory>
#include "user_data.h"
#include "../foundation/event_listener_dispatch.h"
#include "../foundation/event_request.h"
namespace nativeapi::capi {
struct EventDeliveryContext {
  explicit EventDeliveryContext(std::shared_ptr<UserData> v) : holder(std::move(v)) {}
  std::shared_ptr<std::atomic<bool>> active = std::make_shared<std::atomic<bool>>(true);
  std::shared_ptr<UserData> holder;
};
struct EventDeliveryRegistration {
  explicit EventDeliveryRegistration(std::shared_ptr<UserData> h)
      : context(std::make_shared<EventDeliveryContext>(std::move(h))) {}
  ~EventDeliveryRegistration() { context->active->store(false); }
  std::shared_ptr<EventDeliveryContext> context;
};
class EventDelivery {
 public:
  EventDelivery(std::shared_ptr<EventDeliveryContext> c, std::shared_ptr<void> p,
                std::shared_ptr<EventDecision>)
      : context_(std::move(c)), payload_(std::move(p)) {}
  ~EventDelivery() { Complete(false); }
  bool IsActive() const { return !completed_ && context_->active->load(); }
  bool Complete(bool) {
    if (completed_) return false;
    completed_ = true;
    payload_.reset();
    return true;
  }
 private:
  bool completed_ = false;
  std::shared_ptr<EventDeliveryContext> context_;
  std::shared_ptr<void> payload_;
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                src_dir.join("binary_bridge.h"),
                r#"#pragma once
#include <cstdint>
#include <functional>
#include <string>
#include <vector>
namespace nativeapi {
struct BinaryPacket {
  std::string label;
  std::vector<uint8_t> payload;
};
class BinaryEvent {
 public:
  explicit BinaryEvent(std::vector<uint8_t> header) : header_(std::move(header)) {}
  virtual ~BinaryEvent() = default;
  std::vector<uint8_t> GetHeader() const { return header_; }
 private:
  std::vector<uint8_t> header_;
};
class BinaryChunkEvent : public BinaryEvent {
 public:
  BinaryChunkEvent(std::vector<uint8_t> header, std::vector<uint8_t> chunk)
      : BinaryEvent(std::move(header)), chunk_(std::move(chunk)) {}
  std::vector<uint8_t> GetChunk() const { return chunk_; }
 private:
  std::vector<uint8_t> chunk_;
};
class BinaryBridge {
 public:
  explicit BinaryBridge(const std::vector<uint8_t>& seed) : data_(seed) {}
  bool Write(const std::vector<uint8_t>& data) {
    data_ = data;
    if (listener_) {
      BinaryChunkEvent ev(data_, data_);
      listener_(ev);
    }
    return true;
  }
  std::vector<uint8_t> Read() const { return data_; }
  BinaryPacket EchoPacket(const BinaryPacket& packet) const { return packet; }
  void ReadAsync(std::function<void(bool, const std::vector<uint8_t>&)> cb) {
    if (cb) cb(true, data_);
  }
  template <typename EventT>
  size_t AddListener(std::function<void(const EventT&)> fn) {
    listener_ = std::move(fn);
    return 1;
  }
  bool RemoveListener(size_t) { listener_ = nullptr; return true; }
 private:
  std::vector<uint8_t> data_;
  std::function<void(const BinaryEvent&)> listener_;
};
}
"#,
            )
            .unwrap();
            std::fs::write(
                dir.join("test_main.cpp"),
                r#"#include <cassert>
#include <cstring>
#include <vector>
#include "src/capi/binary_bridge_c.h"

struct Capture {
  std::vector<uint8_t> event_header;
  std::vector<uint8_t> event_chunk;
  std::vector<uint8_t> cb_bytes;
  int cb_calls = 0;
  int event_calls = 0;
};

static void on_event(const native_binary_event_t* ev, void* ud) {
  auto* cap = static_cast<Capture*>(ud);
  assert(ev->type == NATIVE_BINARY_EVENT_TYPE_CHUNK);
  cap->event_header.assign(ev->header.data, ev->header.data + ev->header.length);
  cap->event_chunk.assign(ev->data.chunk.chunk.data,
                          ev->data.chunk.chunk.data + ev->data.chunk.chunk.length);
  cap->event_calls++;
}

static void on_async(bool ok, native_bytes_view_t view, native_event_delivery_t delivery, void* ud) {
  auto* cap = static_cast<Capture*>(ud);
  assert(ok);
  assert(native_event_delivery_is_active(delivery));
  cap->cb_bytes.assign(view.data, view.data + view.length);
  cap->cb_calls++;
  assert(native_event_delivery_complete(delivery, true));
}

int main() {
  const uint8_t embedded_nul[] = {0x00, 0x01, 0x00, 0xFF, 0x00, 0x42, 0x00};
  const size_t embedded_len = sizeof(embedded_nul);

  // 1. Constructor + Read with embedded 0x00 bytes
  native_bytes_view_t seed{embedded_nul, embedded_len};
  native_binary_bridge_t h = native_binary_bridge_create(seed);
  assert(h != NATIVE_INVALID_BINARY_BRIDGE);
  native_bytes_t got = native_binary_bridge_read(h);
  assert(got.length == embedded_len);
  assert(got.data != nullptr);
  assert(std::memcmp(got.data, embedded_nul, embedded_len) == 0);
  free_native_bytes(got);

  // 2. Invalid view (null data with non-zero length) must fail safely
  assert(!native_binary_bridge_write(h, native_bytes_view_t{nullptr, 5}));

  // 3. Listener + Write with embedded 0x00 bytes
  Capture cap;
  native_listener_id_t lid = native_binary_bridge_add_listener(h, on_event, &cap, nullptr);
  assert(lid != NATIVE_INVALID_LISTENER_ID);
  assert(native_binary_bridge_write(h, seed));
  assert(cap.event_calls == 1);
  assert(cap.event_header.size() == embedded_len);
  assert(std::memcmp(cap.event_header.data(), embedded_nul, embedded_len) == 0);
  assert(cap.event_chunk == cap.event_header);

  // 4. Async callback with embedded 0x00 bytes
  native_binary_bridge_read_async(h, on_async, &cap, nullptr);
  assert(cap.cb_calls == 1);
  assert(cap.cb_bytes.size() == embedded_len);
  assert(std::memcmp(cap.cb_bytes.data(), embedded_nul, embedded_len) == 0);

  // 5. 0-length empty buffer round-trip across Write/Read/Event/Callback
  assert(native_binary_bridge_write(h, native_bytes_view_t{nullptr, 0}));
  native_bytes_t empty_got = native_binary_bridge_read(h);
  assert(empty_got.length == 0);
  assert(empty_got.data == nullptr);
  free_native_bytes(empty_got);
  assert(cap.event_calls == 2);
  assert(cap.event_header.empty());
  assert(cap.event_chunk.empty());
  native_binary_bridge_read_async(h, on_async, &cap, nullptr);
  assert(cap.cb_calls == 2);
  assert(cap.cb_bytes.empty());

  // 6. Struct EchoPacket with embedded 0x00 and empty bytes
  native_binary_packet_t pkt{};
  pkt.label = const_cast<char*>("pkt");
  pkt.payload = native_bytes_t{const_cast<uint8_t*>(embedded_nul), embedded_len};
  native_binary_packet_t echoed = native_binary_bridge_echo_packet(h, pkt);
  assert(echoed.payload.length == embedded_len);
  assert(std::memcmp(echoed.payload.data, embedded_nul, embedded_len) == 0);
  native_binary_packet_free(&echoed);

  pkt.payload = native_bytes_t{nullptr, 0};
  native_binary_packet_t empty_echoed = native_binary_bridge_echo_packet(h, pkt);
  assert(empty_echoed.payload.length == 0);
  assert(empty_echoed.payload.data == nullptr);
  native_binary_packet_free(&empty_echoed);

  native_binary_bridge_remove_listener(h, lid);
  native_binary_bridge_free(h);
  return 0;
}
"#,
            )
            .unwrap();

            let exe = dir.join("test_bytes");
            let compile = std::process::Command::new("c++")
                .args(["-std=c++17", "-Wall", "-Wextra", "-Werror"])
                .arg(dir.join("test_main.cpp"))
                .arg(capi_dir.join("common_c.cpp"))
                .arg(capi_dir.join("binary_bridge_c.cpp"))
                .arg("-o")
                .arg(&exe)
                .output()
                .expect("failed to invoke c++ compiler");
            assert!(
                compile.status.success(),
                "generated C ABI failed to compile:\nstdout: {}\nstderr: {}",
                String::from_utf8_lossy(&compile.stdout),
                String::from_utf8_lossy(&compile.stderr)
            );
            let run = std::process::Command::new(&exe)
                .output()
                .expect("failed to run C ABI round-trip binary");
            let _ = std::fs::remove_dir_all(&dir);
            assert!(
                run.status.success(),
                "C ABI round-trip test failed:\nstdout: {}\nstderr: {}",
                String::from_utf8_lossy(&run.stdout),
                String::from_utf8_lossy(&run.stderr)
            );
        }
    }
}

fn release_value(out: &mut String, ty: &TypeRef, value: &str, indent: &str, prefix: &str) {
    match ty {
        TypeRef::String => {
            emit!(out, "{indent}{STRING_FREE_FN}({value});");
            emit!(out, "{indent}{value} = nullptr;");
        }
        TypeRef::Bytes => {
            emit!(out, "{indent}{BYTES_FREE_FN}({value});");
            emit!(out, "{indent}{value} = {{nullptr, 0}};");
        }
        TypeRef::Optional { inner } => release_value(out, inner, value, indent, prefix),
        TypeRef::Object { .. } => {
            emit!(out, "{indent}nativeapi::HandleTable::GetInstance().Release({value}); {value} = 0;");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            emit!(out, "{indent}{STRING_LIST_FREE_FN}(&{value});");
        }
        TypeRef::Map { .. } => {
            emit!(out, "{indent}{STRING_MAP_FREE_FN}(&{value});");
        }
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Enum { .. }) => {
            emit!(out, "{indent}std::free({value}.values); {value} = {{}};");
        }
        TypeRef::Struct { name, .. } => {
            emit!(out, "{indent}{}(&{value});", c_free_symbol(prefix, name));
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
        TypeRef::Bytes => format!("{BYTES_DUP_FN}({value})"),
        TypeRef::Struct { name, .. } | TypeRef::Enum { name, .. } => {
            format!("{}({value})", cpp_to_c_fn(name))
        }
        TypeRef::Object { .. } => format!("nativeapi::HandleTable::GetInstance().Insert({value})"),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("{STRING_LIST_DUP_FN}({value})")
        }
        TypeRef::Map { .. } => format!("{STRING_MAP_DUP_FN}({value})"),
        TypeRef::Vector { element } => {
            format!("to_c_{}_list({value})", element.named_type().unwrap())
        }
        _ => value.to_owned(),
    };
    emit!(out, "{indent}{target} = {expr};");
}

fn render_payload_callback(out: &mut String, name: &str, params: &[TypeRef], indent: &str) {
    let prefix = "native_";
    let signature = params
        .iter()
        .enumerate()
        .map(|(i, ty)| format!("{} arg{i}", cpp_payload_type(ty)))
        .collect::<Vec<_>>()
        .join(", ");
    emit!(out, "{indent}std::function<void({})> {name}_cpp;", params .iter() .map(cpp_payload_type) .collect::<Vec<_>>() .join(", "));
    emit!(out, "{indent}if ({name}) {{\n{indent}  {name}_cpp = [{name}, holder = {name}_holder]({signature}) {{\n{indent}    if (holder->revoked()) return;\n{indent}    {prefix}event_delivery_t delivery = 0;\n{indent}    try {{\n{indent}      struct Payload {{");
    for (i, ty) in params.iter().enumerate() {
        emit!(out, "{indent}        {} arg{i}{{}};", c_field_type(ty, prefix));
    }
    emit!(out, "{indent}      }};\n{indent}      auto payload = std::shared_ptr<Payload>(new Payload{{}}, [](Payload* value) {{");
    for (i, ty) in params.iter().enumerate() {
        release_value(
            out,
            ty,
            &format!("value->arg{i}"),
            &format!("{indent}        "),
            prefix,
        );
    }
    emit!(out, "{indent}        delete value;\n{indent}      }});");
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
    emit!(out, "{indent}      auto context = std::make_shared<nativeapi::capi::EventDeliveryContext>(holder);\n{indent}      auto lease = std::make_shared<nativeapi::capi::EventDelivery>(context, payload, nullptr);\n{indent}      delivery = nativeapi::HandleTable::GetInstance().Insert(lease);");
    let forwarded = params
        .iter()
        .enumerate()
        .map(|(i, ty)| {
            if matches!(ty, TypeRef::Bytes) {
                format!("{BYTES_VIEW_TYPE}{{payload->arg{i}.data, payload->arg{i}.length}}")
            } else if matches!(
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
    emit!(
        out,
        "{indent}      {name}({forwarded});\n{indent}    }} catch (...) {{\n{indent}      if (delivery) {prefix}event_delivery_complete(delivery, false);\n{indent}    }}\n{indent}  }};\n{indent}}}"
    );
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
