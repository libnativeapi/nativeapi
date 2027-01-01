use codegen_shared::naming::callback_has_payload;
use std::collections::{BTreeMap, BTreeSet};
use std::fmt::Write;
use std::path::{Path, PathBuf};

use heck::{ToLowerCamelCase, ToSnakeCase, ToUpperCamelCase};

use codegen_shared::ir::{
    Api, Class, Constructor, Enum, EnumVariant, EventGroup, EventVariant, Field, Header, Method,
    Param, Struct, TypeRef,
};
use codegen_shared::naming::{
    ancestor_constructors, ancestor_methods, c_add_listener_symbol, c_constructor_symbol,
    c_free_symbol, c_list_field, c_list_free_symbol, c_list_release_symbol, c_list_type_name,
    c_method_symbol, c_native_object_symbol, c_remove_listener_symbol, c_type_name,
    constructor_suffix, emitted_group, is_binding_accessor, listed_classes, listed_enums,
    struct_has_owned_fields, struct_owns_memory, with_overload_suffix, TypeOrigins, BYTES_FREE_FN,
    STRING_FREE_FN, STRING_LIST_FREE_FN, STRING_MAP_FREE_FN,
};
use codegen_shared::{emit, GeneratedFile};

const RAW_NAMESPACE: &str = "CNativeAPI";
const PUBLIC_NAMESPACE: &str = "NativeAPI";

/// Per-header emission state. Raw interop pieces (C struct mirrors, callback
/// delegates, DllImport declarations) land in the CNativeAPI assembly; public
/// wrappers land in the NativeAPI assembly.
#[derive(Default)]
struct Ctx {
    raw: String,
    public: String,
    externs: BTreeSet<String>,
    delegates: BTreeMap<String, String>,
}

/// The raw and public files for one header. The raw file is omitted when the
/// header contributes nothing to the interop layer (enum-only headers).
pub fn generate(
    api: &Api,
    header: &Header,
    _origins: &TypeOrigins,
    csharp_src: &Path,
    prefix: &str,
    subdir: Option<&Path>,
) -> Vec<GeneratedFile> {
    let file_name = format!("{}.cs", header.stem.to_upper_camel_case());
    let mut ctx = Ctx::default();
    generate_header(&mut ctx, api, header, prefix);

    let mut files = Vec::new();
    let raw_body = finish_raw(&ctx);
    let public_path = mirrored_path(&csharp_src.join(PUBLIC_NAMESPACE), subdir, &file_name);
    files.push(GeneratedFile {
        path: public_path,
        contents: finish_public(ctx.public),
    });

    if let Some(contents) = raw_body {
        let raw_root = csharp_src.join(RAW_NAMESPACE).join("generated");
        files.push(GeneratedFile {
            path: mirrored_path(&raw_root, subdir, &file_name),
            contents,
        });
    }
    files
}

fn mirrored_path(root: &Path, subdir: Option<&Path>, file_name: &str) -> PathBuf {
    match subdir {
        Some(dir) => {
            let mut path = root.to_path_buf();
            for part in dir.components() {
                path.push(part.as_os_str().to_string_lossy().to_upper_camel_case());
            }
            path.join(file_name)
        }
        None => root.join(file_name),
    }
}

fn banner(out: &mut String, namespace: &str, uses_raw: bool) {
    emit!(out, "// AUTO-GENERATED. DO NOT EDIT.");
    emit!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    );
    emit!(out, "#nullable enable");
    emit!(out);
    emit!(out, "using System;");
    emit!(out, "using System.Collections.Generic;");
    emit!(out, "using System.Runtime.InteropServices;");
    emit!(out, "using System.Threading;");
    if uses_raw {
        emit!(out, "using {RAW_NAMESPACE};");
    }
    emit!(out);
    emit!(out, "namespace {namespace};");
    emit!(out);
}

fn finish_public(body: String) -> String {
    let mut out = String::new();
    banner(&mut out, PUBLIC_NAMESPACE, true);
    out.push_str(&body);
    out
}

fn finish_raw(ctx: &Ctx) -> Option<String> {
    if ctx.raw.is_empty() && ctx.externs.is_empty() && ctx.delegates.is_empty() {
        return None;
    }
    let mut out = String::new();
    banner(&mut out, RAW_NAMESPACE, false);
    out.push_str(&ctx.raw);
    for signature in ctx.delegates.values() {
        emit!(out, "{signature}");
        emit!(out);
    }
    if !ctx.externs.is_empty() {
        emit!(out, "public static partial class Interop");
        emit!(out, "{{");
        let mut first = true;
        for decl in &ctx.externs {
            if !first {
                emit!(out);
            }
            first = false;
            emit!(out, "    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]");
            emit!(out, "    {decl}");
        }
        emit!(out, "}}");
        emit!(out);
    }
    Some(out)
}

/// Shared runtime pieces of the raw layer: the library name, the delegate
/// keeper, and the string list/map interop helpers.
pub fn generate_support(csharp_src: &Path) -> GeneratedFile {
    let mut out = String::new();
    banner(&mut out, RAW_NAMESPACE, false);
    emit!(
        out,
        r#"public static class Libraries
{{
    public const string NativeApi = "nativeapi";
}}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ReleaseUserDataNativeCallback(IntPtr userData);

/// <summary>
/// Keeps each callback delegate alive for as long as the core may call it.
/// The user_data passed with a delegate is a GCHandle to it; the core hands
/// it back to <see cref="Release"/> once it lets the callback go.
/// </summary>
public static class CallbackKeeper
{{
    /// <summary>The user_data for <paramref name="callback"/>; zero for null.</summary>
    public static IntPtr Hold(Delegate? callback) =>
        callback is null ? IntPtr.Zero : GCHandle.ToIntPtr(GCHandle.Alloc(callback));

    /// <summary>The release function passed with every callback. Static, so it outlives them all.</summary>
    public static readonly ReleaseUserDataNativeCallback Release = userData =>
    {{
        if (userData != IntPtr.Zero)
        {{
            try
            {{
                GCHandle.FromIntPtr(userData).Free();
            }}
            catch (Exception)
            {{
            }}
        }}
    }};

    /// <summary><see cref="Release"/> as a function pointer, for struct fields.</summary>
    public static readonly IntPtr ReleasePointer = Marshal.GetFunctionPointerForDelegate(Release);
}}

[StructLayout(LayoutKind.Sequential)]
public struct native_bytes_view_t
{{
    public IntPtr data;
    public nuint length;
}}

[StructLayout(LayoutKind.Sequential)]
public struct native_bytes_t
{{
    public IntPtr data;
    public nuint length;
}}

[StructLayout(LayoutKind.Sequential)]
public struct native_string_list_t
{{
    public IntPtr items;
    public CLong count;
}}

[StructLayout(LayoutKind.Sequential)]
public struct native_string_map_t
{{
    public IntPtr keys;
    public IntPtr values;
    public CLong count;
}}

public static partial class Interop
{{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void {BYTES_FREE_FN}(native_bytes_t bytes);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void {STRING_FREE_FN}(IntPtr str);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void {STRING_LIST_FREE_FN}(ref native_string_list_t list);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void {STRING_MAP_FREE_FN}(ref native_string_map_t map);

    /// <summary>Reads an owned C string and frees it.</summary>
    public static string? ConsumeString(IntPtr value)
    {{
        if (value == IntPtr.Zero)
        {{
            return null;
        }}
        try
        {{
            return Marshal.PtrToStringUTF8(value);
        }}
        finally
        {{
            {STRING_FREE_FN}(value);
        }}
    }}

    /// <summary>Copies a borrowed C byte buffer into a managed byte array.</summary>
    public static byte[] ReadBytes(in native_bytes_t bytes)
    {{
        if (bytes.data == IntPtr.Zero || bytes.length == 0)
        {{
            return Array.Empty<byte>();
        }}
        var length = checked((int)bytes.length);
        var result = new byte[length];
        Marshal.Copy(bytes.data, result, 0, length);
        return result;
    }}

    /// <summary>Copies a borrowed C byte view into a managed byte array.</summary>
    public static byte[] ReadBytesView(in native_bytes_view_t bytes)
    {{
        if (bytes.data == IntPtr.Zero || bytes.length == 0)
        {{
            return Array.Empty<byte>();
        }}
        var length = checked((int)bytes.length);
        var result = new byte[length];
        Marshal.Copy(bytes.data, result, 0, length);
        return result;
    }}

    /// <summary>Reads an owned C byte buffer and frees it.</summary>
    public static byte[] ConsumeBytes(native_bytes_t bytes)
    {{
        try
        {{
            return ReadBytes(in bytes);
        }}
        finally
        {{
            {BYTES_FREE_FN}(bytes);
        }}
    }}

    /// <summary>Copies managed bytes into unmanaged memory; returns IntPtr.Zero for null/empty.</summary>
    public static IntPtr AllocBytes(byte[]? values)
    {{
        if (values is null || values.Length == 0)
        {{
            return IntPtr.Zero;
        }}
        var ptr = Marshal.AllocCoTaskMem(values.Length);
        Marshal.Copy(values, 0, ptr, values.Length);
        return ptr;
    }}

    /// <summary>Reads an owned C string list and frees it.</summary>
    public static string[] ConsumeStringList(ref native_string_list_t list)
    {{
        var items = ReadStringList(in list);
        {STRING_LIST_FREE_FN}(ref list);
        return items;
    }}

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_handle_retain(ulong handle);
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_handle_finalize_u64(ulong handle);
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_event_delivery_is_active(ulong delivery);
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_event_delivery_complete(ulong delivery, [MarshalAs(UnmanagedType.I1)] bool accept);

    /// <summary>Executes an instance call while keeping the managed wrapper alive.</summary>
    public static T WithHandle<T>(object owner, ulong handle, Func<ulong, T> call)
    {{
        try {{ return call(handle); }}
        finally {{ GC.KeepAlive(owner); }}
    }}

    /// <summary>Executes a void instance call while keeping the managed wrapper alive.</summary>
    public static void WithHandle(object owner, ulong handle, Action<ulong> call)
    {{
        try {{ call(handle); }}
        finally {{ GC.KeepAlive(owner); }}
    }}

    /// <summary>Releases an owned native handle once, routing finalizers through the async C finalizer.</summary>
    public static void ReleaseHandle(ref ulong slot, bool ownsHandle, bool finalizing, Action<ulong> free)
    {{
        if (!ownsHandle) return;
        var handle = Interlocked.Exchange(ref slot, 0);
        if (handle == 0) return;
        if (finalizing) native_handle_finalize_u64(handle);
        else free(handle);
    }}

    /// <summary>Wraps a newly owned handle or returns null when zero.</summary>
    public static T? WrapOwned<T>(ulong handle, Func<ulong, T> create) where T : class
        => handle == 0 ? null : create(handle);

    /// <summary>Rejects strings containing interior NUL characters or lone surrogates.</summary>
    public static bool ValidUtf8String(string? value)
    {{
        if (value is null) return true;
        if (value.IndexOf((char)0) >= 0) return false;
        try {{ new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }}
        catch (System.Text.EncoderFallbackException) {{ return false; }}
    }}

    /// <summary>Rejects strings containing interior NUL characters or lone surrogates.</summary>
    public static bool ValidClipboardText(string? value) => ValidUtf8String(value);

    /// <summary>Retains a native handle and wraps it, or returns null when invalid.</summary>
    public static T? RetainOwned<T>(ulong handle, Func<ulong, T> create) where T : class
    {{
        if (handle == 0)
        {{
            return null;
        }}
        var retained = native_handle_retain(handle);
        return retained == 0 ? null : create(retained);
    }}

    /// <summary>Copies a borrowed C string list, leaving it to its owner.</summary>
    public static string[] ReadStringList(in native_string_list_t list)
    {{
        var count = list.items == IntPtr.Zero ? 0 : checked((int)list.count.Value);
        var items = new string[count];
        for (var i = 0; i < count; i++)
        {{
            var ptr = Marshal.ReadIntPtr(list.items, i * IntPtr.Size);
            items[i] = ptr == IntPtr.Zero ? string.Empty : Marshal.PtrToStringUTF8(ptr) ?? string.Empty;
        }}
        return items;
    }}

    /// <summary>Copies a borrowed C string map, leaving it to its owner.</summary>
    public static Dictionary<string, string> ReadStringMap(in native_string_map_t map)
    {{
        var count = map.keys == IntPtr.Zero || map.values == IntPtr.Zero
            ? 0
            : checked((int)map.count.Value);
        var entries = new Dictionary<string, string>(count);
        for (var i = 0; i < count; i++)
        {{
            var keyPtr = Marshal.ReadIntPtr(map.keys, i * IntPtr.Size);
            if (keyPtr == IntPtr.Zero)
            {{
                continue;
            }}
            var valuePtr = Marshal.ReadIntPtr(map.values, i * IntPtr.Size);
            var value = valuePtr == IntPtr.Zero ? string.Empty : Marshal.PtrToStringUTF8(valuePtr) ?? string.Empty;
            entries[Marshal.PtrToStringUTF8(keyPtr) ?? string.Empty] = value;
        }}
        return entries;
    }}

    /// <summary>Reads an owned C string map and frees it.</summary>
    public static Dictionary<string, string> ConsumeStringMap(ref native_string_map_t map)
    {{
        var entries = ReadStringMap(in map);
        {STRING_MAP_FREE_FN}(ref map);
        return entries;
    }}

    /// <summary>Copies a managed string map into unmanaged CoTaskMem memory.</summary>
    public static native_string_map_t AllocStringMap(IReadOnlyDictionary<string, string>? values)
    {{
        if (values is null || values.Count == 0)
        {{
            return default;
        }}
        var count = values.Count;
        var keys = Marshal.AllocCoTaskMem(IntPtr.Size * count);
        var vals = IntPtr.Zero;
        var written = 0;
        try
        {{
            vals = Marshal.AllocCoTaskMem(IntPtr.Size * count);
            foreach (var entry in values)
            {{
                var keyPtr = Marshal.StringToCoTaskMemUTF8(entry.Key);
                IntPtr valPtr;
                try
                {{
                    valPtr = Marshal.StringToCoTaskMemUTF8(entry.Value);
                }}
                catch
                {{
                    Marshal.FreeCoTaskMem(keyPtr);
                    throw;
                }}
                Marshal.WriteIntPtr(keys, written * IntPtr.Size, keyPtr);
                Marshal.WriteIntPtr(vals, written * IntPtr.Size, valPtr);
                written++;
            }}
            return new native_string_map_t {{ keys = keys, values = vals, count = new CLong(written) }};
        }}
        catch
        {{
            var partial = new native_string_map_t {{ keys = keys, values = vals, count = new CLong(written) }};
            FreeStringMap(ref partial);
            throw;
        }}
    }}

    /// <summary>Frees a native string map allocated by <see cref="AllocStringMap"/>.</summary>
    public static void FreeStringMap(ref native_string_map_t map)
    {{
        var count = checked((int)map.count.Value);
        if (map.keys != IntPtr.Zero)
        {{
            for (var i = 0; i < count; i++)
            {{
                Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(map.keys, i * IntPtr.Size));
            }}
            Marshal.FreeCoTaskMem(map.keys);
        }}
        if (map.values != IntPtr.Zero)
        {{
            for (var i = 0; i < count; i++)
            {{
                Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(map.values, i * IntPtr.Size));
            }}
            Marshal.FreeCoTaskMem(map.values);
        }}
        map = default;
    }}

    /// <summary>Copies strings into unmanaged UTF-8 buffers.</summary>
    public static IntPtr[] AllocUtf8Array(IReadOnlyList<string> values)
    {{
        var ptrs = new IntPtr[values.Count];
        for (var i = 0; i < values.Count; i++)
        {{
            ptrs[i] = Marshal.StringToCoTaskMemUTF8(values[i]);
        }}
        return ptrs;
    }}

    /// <summary>Copies a pointer array into one unmanaged block.</summary>
    public static IntPtr AllocPointerArray(IntPtr[] values)
    {{
        var block = Marshal.AllocHGlobal(IntPtr.Size * Math.Max(values.Length, 1));
        Marshal.Copy(values, 0, block, values.Length);
        return block;
    }}

    public static void FreeUtf8Array(IntPtr[] values)
    {{
        foreach (var ptr in values)
        {{
            if (ptr != IntPtr.Zero)
            {{
                Marshal.FreeCoTaskMem(ptr);
            }}
        }}
    }}
}}"#
    );

    GeneratedFile {
        path: csharp_src
            .join(RAW_NAMESPACE)
            .join("generated")
            .join("Support.cs"),
        contents: out,
    }
}

fn generate_header(ctx: &mut Ctx, api: &Api, header: &Header, prefix: &str) {
    let enum_lists = listed_enums(api);
    for item in &header.enums {
        generate_enum(ctx, item);
        if enum_lists.contains(&item.name) {
            generate_enum_list_struct(ctx, &item.name, prefix);
        }
    }

    for item in &header.structs {
        generate_struct(ctx, item, prefix);
    }

    for group in &header.events {
        generate_event(ctx, group, prefix);
    }

    let listed = listed_classes(api);
    for class in &header.classes {
        if listed.contains(&class.name) {
            generate_list_struct(ctx, &class.name, prefix);
        }
        if class.is_instance() {
            generate_handle_class(ctx, api, class, prefix);
        } else {
            generate_singleton_class(ctx, api, class, prefix);
        }
    }
}

// ---------------------------------------------------------------------------
// Enums, structs, events
// ---------------------------------------------------------------------------

fn generate_enum(ctx: &mut Ctx, item: &codegen_shared::ir::Enum) {
    let out = &mut ctx.public;
    emit!(out, "{}", enum_decl(item));
    emit!(out, "{{");
    for variant in &item.variants {
        emit!(out, "    {},", enum_variant_decl(variant));
    }
    emit!(out, "}}");
    emit!(out);
}

fn generate_struct(ctx: &mut Ctx, item: &Struct, prefix: &str) {
    let c_ty = c_type_name(prefix, &item.name);

    // Raw C mirror.
    let raw_out = &mut ctx.raw;
    emit!(raw_out, "[StructLayout(LayoutKind.Sequential)]");
    emit!(raw_out, "public struct {c_ty}");
    emit!(raw_out, "{{");
    for field in &item.fields {
        let raw_name = cs_escape(field.name.to_snake_case());
        match field.ty.unwrap_optional() {
            TypeRef::Callback { .. } => {
                emit!(raw_out, "    public IntPtr {raw_name};");
                emit!(raw_out, "    public IntPtr {};", codegen_shared::naming::c_user_data_param(&field.name));
                emit!(raw_out, "    public IntPtr {};", codegen_shared::naming::c_release_user_data_param(&field.name));
            }
            other => {
                emit!(raw_out, "    public {} {raw_name};", cs_raw_field_type(other, prefix));
            }
        }
    }
    emit!(raw_out, "}}");
    emit!(raw_out);

    // Callback fields need their delegate types in the raw layer.
    for field in &item.fields {
        if let TypeRef::Callback { params } = field.ty.unwrap_optional() {
            struct_callback_delegate(&mut ctx.delegates, item, field, params, prefix);
        }
    }
    if cs_struct_has_owned_fields(item) {
        // The matching C free lives with the struct definition so every file
        // that returns this struct shares one extern declaration.
        let free = c_free_symbol(prefix, &item.name);
        ctx.externs.insert(format!(
            "public static extern void {free}(ref {c_ty} value);"
        ));
    }

    // Public form.
    let delegates = &mut ctx.delegates;
    let out = &mut ctx.public;
    emit!(out, "{}", struct_decl(item));
    emit!(out, "{{");
    for field in &item.fields {
        emit!(out, "    {}", struct_field_decl(field));
    }
    emit!(out);
    write!(out, "    public {}(", item.name).unwrap();
    for (index, field) in item.fields.iter().enumerate() {
        if index > 0 {
            write!(out, ", ").unwrap();
        }
        write!(
            out,
            "{} {}",
            cs_struct_field_type(&field.ty),
            cs_ident(&field.name)
        )
        .unwrap();
    }
    emit!(out, ")");
    emit!(out, "    {{");
    for field in &item.fields {
        emit!(out, "        {} = {};", pascal(&field.name), cs_ident(&field.name));
    }
    emit!(out, "    }}");
    emit!(out);

    // FromRaw: the borrowed view of a C value.
    emit!(out, "    internal static {} FromRaw(in {c_ty} raw)", item.name);
    emit!(out, "    {{");
    write!(out, "        return new {}(", item.name).unwrap();
    for (index, field) in item.fields.iter().enumerate() {
        if index > 0 {
            write!(out, ", ").unwrap();
        }
        let raw = format!("raw.{}", cs_escape(field.name.to_snake_case()));
        let value = match field.ty.unwrap_optional() {
            TypeRef::Bool => format!("{raw} != 0"),
            TypeRef::String | TypeRef::CString => format!("Marshal.PtrToStringUTF8({raw})"),
            TypeRef::Bytes => format!("Interop.ReadBytes(in {raw})"),
            TypeRef::Enum { name, .. } => format!("({name}){raw}"),
            TypeRef::Struct { name, .. } => format!("{name}.FromRaw(in {raw})"),
            TypeRef::Callback { .. } => "null".to_string(),
            TypeRef::Object { name, .. } => {
                format!("Interop.RetainOwned({raw}, static h => new {name}(h))")
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                format!("Interop.ReadStringList(in {raw})")
            }
            TypeRef::Map { .. } => {
                format!("Interop.ReadStringMap(in {raw})")
            }
            TypeRef::Int { name } if int_needs_conv(name) => int_from_raw(name, &raw),
            _ => raw,
        };
        write!(out, "{value}").unwrap();
    }
    emit!(out, ");");
    emit!(out, "    }}");
    emit!(out);

    // ToRaw plus a matching release for whatever it allocated.
    emit!(out, "    internal {c_ty} ToRaw()");
    emit!(out, "    {{");
    emit!(out, "        var raw = new {c_ty}();");
    for field in &item.fields {
        let raw = cs_escape(field.name.to_snake_case());
        let name = pascal(&field.name);
        match field.ty.unwrap_optional() {
            TypeRef::Bool => {
                emit!(out, "        raw.{raw} = (byte)({name} ? 1 : 0);");
            }
            TypeRef::String | TypeRef::CString => {
                emit!(out, "        raw.{raw} = Marshal.StringToCoTaskMemUTF8({name});");
            }
            TypeRef::Bytes => {
                emit!(out, "        raw.{raw}.data = Interop.AllocBytes({name});");
                emit!(out, "        raw.{raw}.length = (nuint)({name}?.Length ?? 0);");
            }
            TypeRef::Object { .. } => {
                emit!(out, "        raw.{raw} = {name}?.NativeHandle ?? 0;");
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                emit!(out, "        var {raw}Values = {name} ?? Array.Empty<string>();\n        raw.{raw}.count = new CLong({raw}Values.Length);\n        raw.{raw}.items = Marshal.AllocCoTaskMem(IntPtr.Size * {raw}Values.Length);\n        for (var i = 0; i < {raw}Values.Length; ++i) Marshal.WriteIntPtr(raw.{raw}.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8({raw}Values[i]));");
            }
            TypeRef::Map { .. } => {
                emit!(out, "        raw.{raw} = Interop.AllocStringMap({name});");
            }
            TypeRef::Enum { .. } => {
                emit!(out, "        raw.{raw} = (int){name};");
            }
            TypeRef::Struct { .. } => {
                emit!(out, "        raw.{raw} = {name}.ToRaw();");
            }
            TypeRef::Callback { params } => {
                let delegate = struct_callback_delegate(delegates, item, field, params, prefix);
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = codegen_shared::naming::c_release_user_data_param(&field.name);
                emit!(out, "        if ({name} is {{ }} {raw}Body)");
                emit!(out, "        {{");
                emit!(out, "            {delegate} {raw}Native = {};", trampoline_lambda(params, &format!("{raw}Body")));
                emit!(out, "            raw.{raw} = Marshal.GetFunctionPointerForDelegate({raw}Native);");
                emit!(out, "            raw.{user_data} = CallbackKeeper.Hold({raw}Native);");
                emit!(out, "            raw.{release} = CallbackKeeper.ReleasePointer;");
                emit!(out, "        }}");
            }
            TypeRef::Int { name: int_name } if int_needs_conv(int_name) => {
                emit!(out, "        raw.{raw} = {};", int_to_raw(int_name, &name));
            }
            _ => {
                emit!(out, "        raw.{raw} = {name};");
            }
        }
    }
    emit!(out, "        return raw;");
    emit!(out, "    }}");

    if cs_struct_has_owned_fields(item) {
        emit!(out);
        emit!(out, "    internal static void ReleaseRaw(ref {c_ty} raw)");
        emit!(out, "    {{");
        for field in &item.fields {
            if matches!(
                field.ty.unwrap_optional(),
                TypeRef::String | TypeRef::CString
            ) {
                let raw = cs_escape(field.name.to_snake_case());
                emit!(out, "        Marshal.FreeCoTaskMem(raw.{raw});");
                emit!(out, "        raw.{raw} = IntPtr.Zero;");
            }
            if matches!(field.ty.unwrap_optional(), TypeRef::Bytes) {
                let raw = cs_escape(field.name.to_snake_case());
                emit!(out, "        if (raw.{raw}.data != IntPtr.Zero) Marshal.FreeCoTaskMem(raw.{raw}.data);");
                emit!(out, "        raw.{raw} = default;");
            }
            if let TypeRef::Vector { element } = &field.ty {
                if matches!(element.as_ref(), TypeRef::String) {
                    let raw = cs_escape(field.name.to_snake_case());
                    emit!(out, "        for (var i = 0; i < (int)raw.{raw}.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.{raw}.items, i * IntPtr.Size));\n        Marshal.FreeCoTaskMem(raw.{raw}.items);\n        raw.{raw} = default;");
                }
            }
            if matches!(field.ty.unwrap_optional(), TypeRef::Map { .. }) {
                let raw = cs_escape(field.name.to_snake_case());
                emit!(out, "        Interop.FreeStringMap(ref raw.{raw});");
            }
        }
        emit!(out, "    }}");
    }
    emit!(out, "}}");
    emit!(out);
}

fn cs_struct_has_owned_fields(item: &Struct) -> bool {
    struct_has_owned_fields(item)
        || item
            .fields
            .iter()
            .any(|f| matches!(f.ty.unwrap_optional(), TypeRef::Map { .. }))
}

fn cs_struct_owns_memory(api: &Api, name: &str) -> bool {
    struct_owns_memory(api, name)
        || api
            .headers
            .iter()
            .flat_map(|h| &h.structs)
            .find(|s| s.name == name)
            .is_some_and(cs_struct_has_owned_fields)
}

fn generate_event(ctx: &mut Ctx, group: &EventGroup, prefix: &str) {
    let raw_ty = c_type_name(prefix, &group.name);
    let union_variants: Vec<_> = group
        .variants
        .iter()
        .filter(|variant| !variant.fields.is_empty())
        .collect();

    // Raw C mirror: tag, common fields, then a union of the variant payloads.
    let raw_out = &mut ctx.raw;
    emit!(raw_out, "[StructLayout(LayoutKind.Sequential)]");
    emit!(raw_out, "public struct {raw_ty}");
    emit!(raw_out, "{{");
    emit!(raw_out, "    public int type;");
    for field in &group.common {
        emit!(raw_out, "    public {} {};", cs_raw_field_type(field.ty.unwrap_optional(), prefix), cs_escape(field.name.to_snake_case()));
    }
    if !union_variants.is_empty() {
        emit!(raw_out, "    public DataUnion data;");
        emit!(raw_out);
        emit!(raw_out, "    [StructLayout(LayoutKind.Explicit)]");
        emit!(raw_out, "    public struct DataUnion");
        emit!(raw_out, "    {{");
        for variant in &union_variants {
            emit!(raw_out, "        [FieldOffset(0)] public {}Data {};", pascal(&variant.discriminant), codegen_shared::naming::c_event_variant_field(&variant.discriminant));
        }
        emit!(raw_out, "    }}");
        for variant in &union_variants {
            emit!(raw_out);
            emit!(raw_out, "    [StructLayout(LayoutKind.Sequential)]");
            emit!(raw_out, "    public struct {}Data", pascal(&variant.discriminant));
            emit!(raw_out, "    {{");
            for field in &variant.fields {
                emit!(raw_out, "        public {} {};", cs_raw_field_type(field.ty.unwrap_optional(), prefix), cs_escape(field.name.to_snake_case()));
            }
            emit!(raw_out, "    }}");
        }
    }
    emit!(raw_out, "}}");
    emit!(raw_out);

    // The delegate every listener registration for this group goes through.
    ctx.delegates.insert(
        format!("{}NativeCallback", group.name),
        format!(
            "[UnmanagedFunctionPointer(CallingConvention.Cdecl)]\npublic delegate void {}NativeCallback(IntPtr evt, IntPtr userData);",
            group.name
        ),
    );

    // Public form: one record per concrete event.
    let out = &mut ctx.public;
    emit!(
        out,
        "/// <summary>One {}, in its concrete form.</summary>",
        group.name
    );
    emit!(out, "{}", event_group_decl(group));
    emit!(out, "{{");
    emit!(out, "    private {}() {{ }}", group.name);
    emit!(out);
    for variant in &group.variants {
        emit!(out, "    {}", event_variant_decl(group, variant));
    }
    emit!(out);

    emit!(out, "    internal static {}? FromRaw(in {raw_ty} raw)", group.name);
    emit!(out, "    {{");
    emit!(out, "        switch (raw.type)");
    emit!(out, "        {{");
    for (index, variant) in group.variants.iter().enumerate() {
        let payload = codegen_shared::naming::c_event_variant_field(&variant.discriminant);
        let mut values: Vec<String> = Vec::new();
        for field in &group.common {
            values.push(cs_event_field_expr(
                group,
                &field.ty,
                &format!("raw.{}", cs_escape(field.name.to_snake_case())),
            ));
        }
        for field in &variant.fields {
            values.push(cs_event_field_expr(
                group,
                &field.ty,
                &format!("raw.data.{payload}.{}", cs_escape(field.name.to_snake_case())),
            ));
        }
        emit!(out, "            case {index}: return new {}({});", pascal(&variant.discriminant), values.join(", "));
    }
    emit!(out, "            default: return null;");
    emit!(out, "        }}");
    emit!(out, "    }}");
    emit!(out, "}}");
    emit!(out);
}

/// Qualifies a top-level NativeAPI type name when a nested variant record in
/// the same event group shares its identifier (e.g. `MediaRemoteCommand`).
fn qualify_event_type(group: &EventGroup, name: &str) -> String {
    if group.variants.iter().any(|v| pascal(&v.discriminant) == name) {
        format!("NativeAPI.{name}")
    } else {
        name.to_string()
    }
}

/// Event payload handles are borrowed: the C side releases them when the
/// callback returns, so wrappers are built with `ownsHandle: false`.
fn cs_event_field_expr(group: &EventGroup, ty: &TypeRef, access: &str) -> String {
    match ty.unwrap_optional() {
        TypeRef::Bool => format!("{access} != 0"),
        TypeRef::String | TypeRef::CString => format!("Marshal.PtrToStringUTF8({access})"),
        TypeRef::Bytes => format!("Interop.ReadBytes(in {access})"),
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("Interop.ReadStringList(in {access})")
        }
        TypeRef::Map { .. } => {
            format!("Interop.ReadStringMap(in {access})")
        }
        TypeRef::Enum { name, .. } => format!("({}){access}", qualify_event_type(group, name)),
        TypeRef::Struct { name, .. } => format!("{}.FromRaw(in {access})", qualify_event_type(group, name)),
        TypeRef::Object { name, .. } => format!("new {}({access}, ownsHandle: false)", qualify_event_type(group, name)),
        TypeRef::Int { name } if int_needs_conv(name) => int_from_raw(name, access),
        _ => access.to_string(),
    }
}

fn cs_event_field_type(group: &EventGroup, ty: &TypeRef) -> String {
    match ty.unwrap_optional() {
        TypeRef::Object { name, .. } => qualify_event_type(group, name),
        TypeRef::Enum { name, .. } => qualify_event_type(group, name),
        TypeRef::Struct { name, .. } => qualify_event_type(group, name),
        TypeRef::String | TypeRef::CString => "string?".to_string(),
        other => cs_public_type(other),
    }
}

fn generate_enum_list_struct(ctx: &mut Ctx, enum_name: &str, prefix: &str) {
    let list_ty = c_list_type_name(prefix, enum_name);
    let raw_out = &mut ctx.raw;
    emit!(raw_out, "[StructLayout(LayoutKind.Sequential)]");
    emit!(raw_out, "public struct {list_ty}");
    emit!(raw_out, "{{");
    emit!(raw_out, "    public IntPtr values;");
    emit!(raw_out, "    public CLong count;");
    emit!(raw_out, "}}");
    emit!(raw_out);
    let free = c_list_free_symbol(prefix, enum_name);
    ctx.externs.insert(format!(
        "public static extern void {free}(ref {list_ty} list);"
    ));
}

fn generate_list_struct(ctx: &mut Ctx, class_name: &str, prefix: &str) {
    let list_ty = c_list_type_name(prefix, class_name);
    let field = c_list_field(class_name);
    let raw_out = &mut ctx.raw;
    emit!(raw_out, "[StructLayout(LayoutKind.Sequential)]");
    emit!(raw_out, "public struct {list_ty}");
    emit!(raw_out, "{{");
    emit!(raw_out, "    public IntPtr {field};");
    emit!(raw_out, "    public CLong count;");
    emit!(raw_out, "}}");
    emit!(raw_out);
    // The release extern lives with the list struct so every file that returns
    // this list shares one declaration.
    let release = c_list_release_symbol(prefix, class_name);
    ctx.externs.insert(format!(
        "public static extern void {release}(ref {list_ty} list);"
    ));
}

// ---------------------------------------------------------------------------
// Classes
// ---------------------------------------------------------------------------

fn generate_handle_class(ctx: &mut Ctx, api: &Api, class: &Class, prefix: &str) {
    let free_symbol = c_free_symbol(prefix, &class.name);
    ctx.externs.insert(format!(
        "public static extern void {free_symbol}(ulong handle);"
    ));

    let native_object_symbol = class.native_object.then(|| {
        let symbol = c_native_object_symbol(prefix, &class.name);
        ctx.externs.insert(format!(
            "public static extern IntPtr {symbol}(ulong handle);"
        ));
        symbol
    });

    if class.base.is_some() {
        // The C ABI resolves this handle as the base too; handle ownership,
        // Dispose and the inherited methods all come from the base class.
        let out = &mut ctx.public;
        emit!(
            out,
            "/// <summary>Owned handle to a native {}.</summary>",
            class.name
        );
        emit!(out, "{}", class_decl(api, class));
        emit!(out, "{{");
        emit!(out, "    public {}(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) {{ }}", class.name);
        emit!(out);
    } else {
        let out = &mut ctx.public;
        emit!(out, "/// <summary>Owned handle to a native {}.</summary>", class.name);
        emit!(out, "{}\n{{", class_decl(api, class));
        emit!(out, "    private ulong _nativeHandle;");
        emit!(out, "    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);");
        emit!(out, "    private readonly bool _ownsHandle;");
        emit!(
            out,
            "    public {}(ulong nativeHandle, bool ownsHandle = true) {{ _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }}",
            class.name
        );
        emit!(out, "    ~{}() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.{free_symbol});", class.name);
        emit!(out, "    public void Dispose() {{ Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.{free_symbol}); GC.SuppressFinalize(this); }}\n");
    }

    for ctor in &class.constructors {
        generate_constructor(ctx, api, class, ctor, prefix);
    }

    for method in &class.methods {
        generate_method(ctx, api, class, method, prefix);
    }

    if let Some(symbol) = native_object_symbol {
        let out = &mut ctx.public;
        emit!(out, "    /// <summary>Platform-specific native object behind this handle.</summary>");
        emit!(out, "    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.{symbol});\n");
    }

    generate_async_methods(ctx, class);
    generate_listener(ctx, api, class, prefix);

    let out = &mut ctx.public;
    emit!(out, "}}");
    emit!(out);
}

fn is_base_of_any(api: &Api, name: &str) -> bool {
    api.headers
        .iter()
        .flat_map(|header| header.classes.iter())
        .any(|class| class.base.as_deref() == Some(name))
}

fn generate_singleton_class(ctx: &mut Ctx, api: &Api, class: &Class, prefix: &str) {
    {
        let out = &mut ctx.public;
        emit!(out, "{}", class_decl(api, class));
        emit!(out, "{{");
        if !class.is_static() {
            emit!(
                out,
                "    /// <summary>The shared instance backed by the native singleton.</summary>\n    public static {0} Shared {{ get; }} = new {0}();\n    private {0}() {{ }}\n",
                class.name
            );
        }
    }

    for method in &class.methods {
        generate_method(ctx, api, class, method, prefix);
    }

    generate_async_methods(ctx, class);
    generate_listener(ctx, api, class, prefix);

    let out = &mut ctx.public;
    emit!(out, "}}");
    emit!(out);
}

fn generate_constructor(ctx: &mut Ctx, api: &Api, class: &Class, ctor: &Constructor, prefix: &str) {
    let (label, declaration) = constructor_decl(api, class, ctor);
    let symbol = c_constructor_symbol(prefix, class, ctor);
    let owner = format!("{}.{label}", class.name);
    let delegates = param_delegates(&mut ctx.delegates, &owner, &ctor.params, prefix);
    ctx.externs.insert(extern_decl(
        &symbol,
        &TypeRef::Object {
            name: class.name.clone(),
            qualified_name: class.qualified_name.clone(),
            shared: false,
        },
        None,
        &ctor.params,
        &delegates,
        prefix,
    ));

    let probe_bindings = {
        let mut scratch = String::new();
        let mut dummy_delegates = BTreeMap::new();
        render_param_bindings_inner(
            &mut scratch,
            api,
            &mut dummy_delegates,
            &owner,
            &ctor.params,
            prefix,
            "        ",
            false,
        )
    };
    let needs_try = bindings_need_cleanup(api, &ctor.params, &probe_bindings);
    let inner_indent = if needs_try { "            " } else { "        " };
    let mut decls = String::new();
    let mut body = String::new();
    let bindings = if needs_try {
        render_param_decls(&mut decls, api, &ctor.params, prefix, "        ");
        render_param_bindings_inner(
            &mut body,
            api,
            &mut ctx.delegates,
            &owner,
            &ctor.params,
            prefix,
            inner_indent,
            true,
        )
    } else {
        render_param_bindings_inner(
            &mut body,
            api,
            &mut ctx.delegates,
            &owner,
            &ctor.params,
            prefix,
            inner_indent,
            false,
        )
    };

    let out = &mut ctx.public;
    emit!(
        out,
        "    /// <summary>Creates a new {}; returns null if the native side failed.</summary>",
        class.name
    );
    if !needs_try && body.is_empty() {
        emit!(out, "    {declaration} => Interop.WrapOwned(Interop.{symbol}({}), static __h => new {}(__h));\n", call_args(&ctor.params, None), class.name);
        return;
    }
    emit!(out, "    {declaration}\n    {{");
    if needs_try {
        out.push_str(&decls);
        emit!(out, "        try\n        {{");
        out.push_str(&body);
        emit!(out, "            return Interop.WrapOwned(Interop.{symbol}({}), static __h => new {}(__h));\n        }}\n        finally\n        {{", call_args(&ctor.params, None), class.name);
        render_param_cleanup(out, api, &ctor.params, &bindings, "            ");
        emit!(out, "        }}");
    } else {
        out.push_str(&body);
        emit!(out, "        return Interop.WrapOwned(Interop.{symbol}({}), static __h => new {}(__h));", call_args(&ctor.params, None), class.name);
    }
    emit!(out, "    }}\n");
}

fn generate_method(ctx: &mut Ctx, api: &Api, class: &Class, method: &Method, prefix: &str) {
    let instance = class.is_instance() && !method.is_static;
    let name = cs_method_name(class, method);
    let symbol = c_method_symbol(prefix, class, method);
    let owner = format!("{}.{name}", class.name);

    let delegates = param_delegates(&mut ctx.delegates, &owner, &method.params, prefix);
    ctx.externs.insert(extern_decl(
        &symbol,
        &method.return_type,
        instance.then_some("ulong self"),
        &method.params,
        &delegates,
        prefix,
    ));

    let MethodDecl {
        property,
        declaration,
        ..
    } = method_decl(api, class, method);
    let indent = if property { "            " } else { "        " };

    let probe_bindings = {
        let mut scratch = String::new();
        let mut dummy_delegates = BTreeMap::new();
        render_param_bindings_inner(
            &mut scratch,
            api,
            &mut dummy_delegates,
            &owner,
            &method.params,
            prefix,
            indent,
            false,
        )
    };
    let needs_cleanup = bindings_need_cleanup(api, &method.params, &probe_bindings);
    let needs_try = needs_cleanup || instance;
    let inner_indent = if needs_try {
        format!("{indent}    ")
    } else {
        indent.to_string()
    };

    let mut decls = String::new();
    let mut body = String::new();
    if needs_cleanup {
        render_param_decls(&mut decls, api, &method.params, prefix, indent);
    }
    let bindings = render_param_bindings_inner(
        &mut body,
        api,
        &mut ctx.delegates,
        &owner,
        &method.params,
        prefix,
        &inner_indent,
        needs_cleanup,
    );

    let input_guard = codegen_shared::naming::clipboard_guard(class, method).map(|g| {
        let data_invalid = "!Interop.ValidClipboardText(data.Text) || !Interop.ValidClipboardText(data.Html) || !Interop.ValidClipboardText(data.Rtf) || Array.Exists(data.FilePaths ?? Array.Empty<string>(), path => !Interop.ValidClipboardText(path))";
        let (cond, is_async) = match g {
            codegen_shared::naming::ClipboardGuard::Data { is_async } => (data_invalid.to_string(), is_async),
            codegen_shared::naming::ClipboardGuard::Single { param, is_async } => (format!("!Interop.ValidClipboardText({param})"), is_async),
            codegen_shared::naming::ClipboardGuard::FilePaths => ("System.Linq.Enumerable.Any(filePaths, path => !Interop.ValidClipboardText(path))".into(), false),
            codegen_shared::naming::ClipboardGuard::FormatBase64 => ("!Interop.ValidClipboardText(format) || !Interop.ValidClipboardText(base64Data)".into(), false),
        };
        if is_async { format!("if ({cond}) {{ callback(false); return; }}") } else { format!("if ({cond}) return false;") }
    }).or_else(|| {
        codegen_shared::naming::string_nul_guard(class, method).map(|guard| {
            let param = cs_ident(&method.params[0].name);
            match guard {
                codegen_shared::naming::StringNulGuard::ReturnFalse => {
                    format!("if ({param} is null || {param}.IndexOf('\\0') >= 0) return false;")
                }
                codegen_shared::naming::StringNulGuard::ReturnUnknownFilePathKind => {
                    format!(
                        "if ({param} is null || !Interop.ValidUtf8String({param})) return FilePathKind.Unknown;"
                    )
                }
            }
        })
    });

    if !needs_cleanup && body.is_empty() && input_guard.is_none() {
        let call = format!(
            "Interop.{symbol}({})",
            call_args(&method.params, instance.then(|| "__h".to_string()))
        );
        if let Some(expr) = render_return_expr(api, &method.return_type, &call) {
            let out = &mut ctx.public;
            if instance {
                emit!(out, "    {declaration} => Interop.WithHandle(this, NativeHandle, __h => {expr});\n");
            } else {
                emit!(out, "    {declaration} => {expr};\n");
            }
            return;
        }
    }

    let out = &mut ctx.public;
    emit!(out, "    {declaration}\n    {{");
    if property {
        emit!(out, "        get\n        {{");
    }
    if let Some(guard) = input_guard {
        emit!(out, "{indent}{guard}");
    }
    let receiver = instance.then(|| "NativeHandle".to_string());
    let args = call_args(&method.params, receiver);

    if needs_try {
        out.push_str(&decls);
        emit!(out, "{indent}try\n{indent}{{");
        out.push_str(&body);
        if matches!(method.return_type, TypeRef::Void) {
            emit!(out, "{inner_indent}Interop.{symbol}({args});");
        } else {
            emit!(out, "{inner_indent}var rawResult = Interop.{symbol}({args});");
            render_return(out, api, &method.return_type, prefix, &inner_indent);
        }
        emit!(out, "{indent}}}\n{indent}finally\n{indent}{{");
        if needs_cleanup {
            render_param_cleanup(out, api, &method.params, &bindings, &inner_indent);
        }
        if instance {
            emit!(out, "{inner_indent}GC.KeepAlive(this);");
        }
        emit!(out, "{indent}}}");
    } else {
        out.push_str(&body);
        if matches!(method.return_type, TypeRef::Void) {
            emit!(out, "{indent}Interop.{symbol}({args});");
        } else {
            emit!(out, "{indent}var rawResult = Interop.{symbol}({args});");
            render_return(out, api, &method.return_type, prefix, indent);
        }
    }

    if property {
        emit!(out, "        }}");
        emit!(out, "    }}");
    } else {
        emit!(out, "    }}");
    }
    emit!(out);
}

fn generate_listener(ctx: &mut Ctx, api: &Api, class: &Class, prefix: &str) {
    let Some(group) = emitted_group(api, class) else {
        return;
    };
    let raw_ty = c_type_name(prefix, &group.name);
    let delegate = format!("{}NativeCallback", group.name);
    let add_symbol = c_add_listener_symbol(prefix, &class.name);
    let remove_symbol = c_remove_listener_symbol(prefix, &class.name);
    let instance = class.is_instance();
    let self_param = if instance { "ulong self, " } else { "" };
    let self_arg = if instance { "NativeHandle, " } else { "" };

    ctx.externs.insert(format!(
        "public static extern ulong {add_symbol}({self_param}{delegate} callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);"
    ));
    ctx.externs.insert(format!(
        "[return: MarshalAs(UnmanagedType.I1)]\n    public static extern bool {remove_symbol}({self_param}ulong listenerId);"
    ));

    let out = &mut ctx.public;
    emit!(
        out,
        "    /// <summary>Registers <paramref name=\"callback\"/> for every {} this {} emits.</summary>",
        group.name, class.name
    );
    emit!(out, "    /// <remarks>");
    emit!(
        out,
        "    /// The delegate is kept alive until the listener is removed or its emitter"
    );
    emit!(out, "    /// destroyed; the core releases it then.");
    emit!(out, "    /// </remarks>");
    let [add_declaration, remove_declaration] = listener_decls(group);
    emit!(out, "    {add_declaration}");
    emit!(out, "    {{");
    emit!(out, "        {delegate} native = (evt, userData) =>");
    emit!(out, "        {{");
    emit!(out, "            try");
    emit!(out, "            {{");
    emit!(out, "                if (evt == IntPtr.Zero)");
    emit!(out, "                {{");
    emit!(out, "                    return;");
    emit!(out, "                }}");
    emit!(out, "                var value = {}.FromRaw(Marshal.PtrToStructure<{raw_ty}>(evt));", group.name);
    emit!(out, "                if (value is not null)");
    emit!(out, "                {{");
    emit!(out, "                    callback(value);");
    emit!(out, "                }}");
    emit!(out, "            }}");
    emit!(out, "            catch (Exception)");
    emit!(out, "            {{");
    emit!(out, "            }}");
    emit!(out, "        }};");
    if instance {
        emit!(out, "        try");
        emit!(out, "        {{");
        emit!(out, "            return Interop.{add_symbol}({self_arg}native, CallbackKeeper.Hold(native), CallbackKeeper.Release);");
        emit!(out, "        }}");
        emit!(out, "        finally");
        emit!(out, "        {{");
        emit!(out, "            GC.KeepAlive(this);");
        emit!(out, "        }}");
    } else {
        emit!(out, "        return Interop.{add_symbol}({self_arg}native, CallbackKeeper.Hold(native), CallbackKeeper.Release);");
    }
    emit!(out, "    }}");
    emit!(out);

    emit!(
        out,
        "    /// <summary>Unregisters a listener. Returns false if unknown.</summary>"
    );
    emit!(out, "    {remove_declaration}");
    emit!(out, "    {{");
    if instance {
        emit!(out, "        try");
        emit!(out, "        {{");
        emit!(out, "            return Interop.{remove_symbol}({self_arg}listenerId);");
        emit!(out, "        }}");
        emit!(out, "        finally");
        emit!(out, "        {{");
        emit!(out, "            GC.KeepAlive(this);");
        emit!(out, "        }}");
    } else {
        emit!(out, "        return Interop.{remove_symbol}({self_arg}listenerId);");
    }
    emit!(out, "    }}");
    emit!(out);
}

// ---------------------------------------------------------------------------
// Callback delegates
// ---------------------------------------------------------------------------

/// Registers (and names) the delegate types for every callback parameter in
/// `params`, returning name-by-parameter for the extern declaration.
fn param_delegates(
    delegates: &mut BTreeMap<String, String>,
    owner: &str,
    params: &[Param],
    prefix: &str,
) -> BTreeMap<String, String> {
    let mut map = BTreeMap::new();
    for param in params {
        if let TypeRef::Callback { params: args } = param.ty.unwrap_optional() {
            let name = delegate_name(owner, &param.name);
            register_delegate(delegates, &name, args, prefix);
            map.insert(param.name.clone(), name);
        }
    }
    map
}

fn delegate_name(owner: &str, param: &str) -> String {
    format!("{}{}NativeCallback", owner.replace('.', ""), pascal(param))
}

fn struct_callback_delegate(
    delegates: &mut BTreeMap<String, String>,
    item: &Struct,
    field: &codegen_shared::ir::Field,
    args: &[TypeRef],
    prefix: &str,
) -> String {
    let name = format!("{}{}NativeCallback", item.name, pascal(&field.name));
    register_delegate(delegates, &name, args, prefix);
    name
}

fn register_delegate(
    delegates: &mut BTreeMap<String, String>,
    name: &str,
    args: &[TypeRef],
    prefix: &str,
) {
    let mut params: Vec<String> = args
        .iter()
        .enumerate()
        .map(|(index, ty)| {
            format!(
                "{} arg{index}",
                if callback_has_payload(args)
                    && matches!(
                        ty,
                        TypeRef::Struct { .. } | TypeRef::Vector { .. } | TypeRef::Map { .. }
                    )
                {
                    "IntPtr".into()
                } else {
                    cs_callback_c_type(ty, prefix)
                }
            )
        })
        .collect();
    if callback_has_payload(args) {
        params.push("ulong delivery".into());
    }
    params.push("IntPtr userData".to_string());
    delegates.insert(
        name.to_string(),
        format!(
            "[UnmanagedFunctionPointer(CallingConvention.Cdecl)]\npublic delegate void {name}({});",
            params.join(", ")
        ),
    );
}

/// How a callback argument arrives from C.
fn cs_callback_c_type(ty: &TypeRef, prefix: &str) -> String {
    match ty {
        TypeRef::Bool => "[MarshalAs(UnmanagedType.I1)] bool".to_string(),
        TypeRef::String | TypeRef::CString => "IntPtr".to_string(),
        TypeRef::Bytes => "native_bytes_view_t".to_string(),
        TypeRef::Struct { name, .. } => c_type_name(prefix, name),
        TypeRef::Object { .. } => "ulong".to_string(),
        TypeRef::Alias { underlying, .. } => cs_callback_c_type(underlying, prefix),
        TypeRef::Int { name } => cs_raw_int(name).to_string(),
        TypeRef::Float { name } => cs_float(name).to_string(),
        TypeRef::Enum { .. } => "int".to_string(),
        TypeRef::Map { .. } => "native_string_map_t".to_string(),
        _ => "IntPtr".to_string(),
    }
}

/// The lambda bridging C-level callback arguments to the public `Action`.
fn trampoline_lambda(args: &[TypeRef], body: &str) -> String {
    if callback_has_payload(args) {
        let names = (0..args.len())
            .map(|i| format!("arg{i}"))
            .chain(["delivery".into(), "userData".into()])
            .collect::<Vec<_>>();
        let mut locals = String::new();
        let values = args.iter().enumerate().map(|(i, ty)| {
            let arg = format!("arg{i}");
            match ty {
                TypeRef::Struct { name, .. } => {
                    let raw = format!("raw{i}");
                    write!(locals, "if ({arg} == IntPtr.Zero) return; var {raw} = Marshal.PtrToStructure<{}>({arg}); ", c_type_name("native_", name)).unwrap();
                    format!("{name}.FromRaw(in {raw})")
                }
                TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                    write!(locals, "if ({arg} == IntPtr.Zero) return; var raw{i} = Marshal.PtrToStructure<native_string_list_t>({arg}); ").unwrap();
                    format!("Interop.ReadStringList(in raw{i})")
                }
                TypeRef::Map { .. } => {
                    write!(locals, "if ({arg} == IntPtr.Zero) return; var raw{i} = Marshal.PtrToStructure<native_string_map_t>({arg}); ").unwrap();
                    format!("Interop.ReadStringMap(in raw{i})")
                }
                TypeRef::Vector { element } => {
                    let name = element.named_type().unwrap();
                    let list = c_list_type_name("native_", name);
                    write!(locals, "if ({arg} == IntPtr.Zero) return; var raw{i} = Marshal.PtrToStructure<{list}>({arg}); var count{i} = raw{i}.values == IntPtr.Zero ? 0 : checked((int)raw{i}.count.Value); var values{i} = new {name}[count{i}]; for (var i = 0; i < values{i}.Length; ++i) values{i}[i] = ({name})Marshal.ReadInt32(raw{i}.values, i * sizeof(int)); ").unwrap();
                    format!("values{i}")
                }
                TypeRef::Object { name, .. } => {
                    write!(locals, "var retained{i} = {arg} == 0 ? 0UL : Interop.native_handle_retain({arg}); ").unwrap();
                    format!("retained{i} == 0 ? null : new {name}(retained{i})")
                }
                TypeRef::Optional { inner } => cs_callback_arg_expr(inner, &arg),
                _ => cs_callback_arg_expr(ty, &arg),
            }
        }).collect::<Vec<_>>();
        return format!("({}) => {{ var accept = false; try {{ if (!Interop.native_event_delivery_is_active(delivery)) return; {locals}{body}({}); accept = true; }} catch (Exception) {{ }} finally {{ Interop.native_event_delivery_complete(delivery, accept); }} }}", names.join(", "), values.join(", "));
    }

    let mut params: Vec<String> = (0..args.len()).map(|index| format!("arg{index}")).collect();
    params.push("userData".to_string());
    let converted: Vec<String> = args
        .iter()
        .enumerate()
        .map(|(index, ty)| cs_callback_arg_expr(ty, &format!("arg{index}")))
        .collect();
    format!(
        "({}) => {{ try {{ {body}({}); }} catch (Exception) {{ }} }}",
        params.join(", "),
        converted.join(", ")
    )
}

fn cs_callback_arg_expr(ty: &TypeRef, access: &str) -> String {
    match ty {
        TypeRef::String | TypeRef::CString => format!("Marshal.PtrToStringUTF8({access})"),
        TypeRef::Bytes => format!("Interop.ReadBytesView(in {access})"),
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("Interop.ReadStringList(in {access})")
        }
        TypeRef::Map { .. } => {
            format!("Interop.ReadStringMap(in {access})")
        }
        TypeRef::Enum { name, .. } => format!("({name}){access}"),
        TypeRef::Struct { name, .. } => format!("{name}.FromRaw(in {access})"),
        TypeRef::Object { name, .. } => {
            format!("{access} == 0 ? null : new {name}({access}, ownsHandle: false)")
        }
        TypeRef::Alias { underlying, .. } => cs_callback_arg_expr(underlying, access),
        TypeRef::Int { name } if int_needs_conv(name) => int_from_raw(name, access),
        _ => access.to_string(),
    }
}

// ---------------------------------------------------------------------------
// Externs
// ---------------------------------------------------------------------------

fn extern_decl(
    symbol: &str,
    return_type: &TypeRef,
    receiver: Option<&str>,
    params: &[Param],
    delegates: &BTreeMap<String, String>,
    prefix: &str,
) -> String {
    let mut parts: Vec<String> = receiver.map(str::to_string).into_iter().collect();
    for param in params {
        let name = cs_ident(&param.name);
        match param.ty.unwrap_optional() {
            TypeRef::String | TypeRef::CString => parts.push(format!(
                "[MarshalAs(UnmanagedType.LPUTF8Str)] string? {name}"
            )),
            TypeRef::Bytes => parts.push(format!("native_bytes_view_t {name}")),
            TypeRef::Bool => parts.push(format!("[MarshalAs(UnmanagedType.I1)] bool {name}")),
            TypeRef::Int { name: int } => parts.push(format!("{} {name}", cs_raw_int(int))),
            TypeRef::Float { name: float } => parts.push(format!("{} {name}", cs_float(float))),
            TypeRef::Enum { .. } => parts.push(format!("int {name}")),
            TypeRef::Struct { name: ty, .. } => {
                if matches!(param.ty, TypeRef::Optional { .. }) {
                    parts.push(format!("IntPtr {name}"));
                } else {
                    parts.push(format!("{} {name}", c_type_name(prefix, ty)));
                }
            }
            TypeRef::Object { .. } => parts.push(format!("ulong {name}")),
            TypeRef::Alias { underlying, .. } => {
                parts.push(format!("{} {name}", cs_raw_type_of(underlying, prefix)))
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                parts.push(format!("IntPtr {name}"));
                parts.push(format!("nuint {name}_count"));
            }
            TypeRef::Vector { .. } => parts.push(format!("native_string_list_t {name}")),
            TypeRef::Map { .. } => parts.push(format!("native_string_map_t {name}")),
            TypeRef::Callback { .. } => {
                let delegate = delegates
                    .get(&param.name)
                    .cloned()
                    .unwrap_or_else(|| "IntPtr".to_string());
                let optional = if matches!(param.ty, TypeRef::Optional { .. }) {
                    "?"
                } else {
                    ""
                };
                parts.push(format!("{delegate}{optional} {name}"));
                parts.push(format!(
                    "IntPtr {}",
                    codegen_shared::naming::c_user_data_param(&param.name)
                ));
                parts.push(format!(
                    "ReleaseUserDataNativeCallback {}",
                    codegen_shared::naming::c_release_user_data_param(&param.name)
                ));
            }
            TypeRef::RawPointer => parts.push(format!("IntPtr {name}")),
            _ => parts.push(format!("IntPtr {name}")),
        }
    }

    let (attr, ret) = extern_return(return_type, prefix);
    format!(
        "{attr}public static extern {ret} {symbol}({});",
        parts.join(", ")
    )
}

fn extern_return(ty: &TypeRef, prefix: &str) -> (String, String) {
    match ty {
        TypeRef::Void => (String::new(), "void".to_string()),
        TypeRef::Bool => (
            "[return: MarshalAs(UnmanagedType.I1)]\n    ".to_string(),
            "bool".to_string(),
        ),
        TypeRef::String | TypeRef::CString => (String::new(), "IntPtr".to_string()),
        TypeRef::Bytes => (String::new(), "native_bytes_t".to_string()),
        TypeRef::Int { name } => (String::new(), cs_raw_int(name).to_string()),
        TypeRef::Float { name } => (String::new(), cs_float(name).to_string()),
        TypeRef::Enum { .. } => (String::new(), "int".to_string()),
        TypeRef::Struct { name, .. } => (String::new(), c_type_name(prefix, name)),
        TypeRef::Object { .. } => (String::new(), "ulong".to_string()),
        TypeRef::Alias { underlying, .. } => extern_return(underlying, prefix),
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Object { name, .. } | TypeRef::Enum { name, .. } => {
                (String::new(), c_list_type_name(prefix, name))
            }
            _ => (String::new(), "native_string_list_t".to_string()),
        },
        TypeRef::Map { .. } => (String::new(), "native_string_map_t".to_string()),
        TypeRef::Optional { inner } => extern_return(inner, prefix),
        TypeRef::RawPointer => (String::new(), "IntPtr".to_string()),
        _ => (String::new(), "IntPtr".to_string()),
    }
}

fn cs_raw_type_of(ty: &TypeRef, prefix: &str) -> String {
    match ty {
        TypeRef::Int { name } => cs_raw_int(name).to_string(),
        TypeRef::Float { name } => cs_float(name).to_string(),
        other => cs_raw_field_type(other, prefix),
    }
}

// ---------------------------------------------------------------------------
// Parameters and returns
// ---------------------------------------------------------------------------

/// What a bound parameter left behind that the call and cleanup lines use.
enum Binding {
    None,
    Bytes,
    StructRaw,
    StructPtr,
    StructList,
    StringList,
    StringMap,
    Callback,
}

fn cs_params(params: &[Param]) -> String {
    params
        .iter()
        .map(|param| format!("{} {}", cs_param_type(&param.ty), cs_ident(&param.name)))
        .collect::<Vec<_>>()
        .join(", ")
}

fn cs_param_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::String | TypeRef::CString => "string".to_string(),
        TypeRef::Bytes => "byte[]".to_string(),
        TypeRef::Object {
            name, shared: true, ..
        } => format!("{name}?"),
        TypeRef::Object { name, .. } => name.clone(),
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Struct { name, .. } => format!("IReadOnlyList<{name}>"),
            _ => "IReadOnlyList<string>".to_string(),
        },
        TypeRef::Map { .. } => "IReadOnlyDictionary<string, string>".to_string(),
        TypeRef::Callback { params } => cs_action_type(params),
        TypeRef::Optional { inner } => match inner.as_ref() {
            TypeRef::String | TypeRef::CString => "string?".to_string(),
            TypeRef::Callback { params } => format!("{}?", cs_action_type(params)),
            other => {
                let base = cs_param_type(other);
                if base.ends_with('?') {
                    base
                } else {
                    format!("{base}?")
                }
            }
        },
        other => cs_public_type(other),
    }
}

fn cs_action_type(params: &[TypeRef]) -> String {
    if params.is_empty() {
        "Action".to_string()
    } else {
        format!(
            "Action<{}>",
            params
                .iter()
                .map(|ty| if callback_has_payload(params) {
                    cs_return_type(ty)
                } else {
                    cs_public_type(ty)
                })
                .collect::<Vec<_>>()
                .join(", ")
        )
    }
}

/// Locals the call needs; returns what each parameter left behind.
fn bindings_need_cleanup(api: &Api, params: &[Param], bindings: &[Binding]) -> bool {
    params.iter().zip(bindings.iter()).any(|(p, b)| match b {
        Binding::StructRaw => matches!(
            p.ty.unwrap_optional(),
            TypeRef::Struct { name, .. } if cs_struct_owns_memory(api, name)
        ),
        Binding::Bytes
        | Binding::StructPtr
        | Binding::StructList
        | Binding::StringList
        | Binding::StringMap => true,
        _ => false,
    })
}

fn render_param_decls(out: &mut String, api: &Api, params: &[Param], prefix: &str, indent: &str) {
    for param in params {
        let local = param.name.to_snake_case().to_upper_camel_case();
        match &param.ty {
            TypeRef::Bytes => {
                emit!(out, "{indent}var ptr{local} = IntPtr.Zero;");
            }
            TypeRef::Struct { name, .. } if cs_struct_owns_memory(api, name) => {
                emit!(out, "{indent}{} raw{local} = default;", c_type_name(prefix, name));
                emit!(out, "{indent}var hasRaw{local} = false;");
            }
            TypeRef::Struct { .. } => {}
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct { name, .. } = element.as_ref() else {
                    unreachable!()
                };
                let c_ty = c_type_name(prefix, name);
                emit!(out, "{indent}{c_ty}[]? raw{local}Items = null;");
                emit!(out, "{indent}var built{local}Count = 0;");
                emit!(out, "{indent}var ptr{local} = IntPtr.Zero;");
            }
            TypeRef::Vector { .. } => {
                emit!(out, "{indent}IntPtr[]? items{local} = null;");
                emit!(out, "{indent}var block{local} = IntPtr.Zero;");
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}native_string_map_t map{local} = default;");
            }
            TypeRef::Optional { inner }
                if matches!(inner.as_ref(), TypeRef::Map { .. }) =>
            {
                emit!(out, "{indent}native_string_map_t map{local} = default;");
            }
            TypeRef::Optional { inner }
                if matches!(inner.as_ref(), TypeRef::Struct { .. }) =>
            {
                emit!(out, "{indent}var ptr{local} = IntPtr.Zero;");
            }
            _ => {}
        }
    }
}

fn render_param_bindings_inner(
    out: &mut String,
    api: &Api,
    delegates: &mut BTreeMap<String, String>,
    owner: &str,
    params: &[Param],
    prefix: &str,
    indent: &str,
    predeclared: bool,
) -> Vec<Binding> {
    let decl_kw = if predeclared { "" } else { "var " };
    let mut bindings = Vec::new();
    for param in params {
        let name = cs_ident(&param.name);
        let local = param.name.to_snake_case().to_upper_camel_case();
        let binding = match &param.ty {
            TypeRef::Bytes => {
                emit!(out, "{indent}{decl_kw}ptr{local} = Interop.AllocBytes({name});");
                emit!(out, "{indent}var view{local} = new native_bytes_view_t {{ data = ptr{local}, length = (nuint)({name}?.Length ?? 0) }};");
                Binding::Bytes
            }
            TypeRef::Struct { name: type_name, .. } => {
                let owns = cs_struct_owns_memory(api, type_name);
                let kw = if predeclared && owns { "" } else { "var " };
                emit!(out, "{indent}{kw}raw{local} = {name}.ToRaw();");
                if predeclared && owns {
                    emit!(out, "{indent}hasRaw{local} = true;");
                }
                Binding::StructRaw
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct {
                    name: type_name, ..
                } = element.as_ref()
                else {
                    unreachable!()
                };
                let c_ty = c_type_name(prefix, type_name);
                emit!(out, "{indent}{decl_kw}raw{local}Items = new {c_ty}[{name}.Count];");
                if !predeclared {
                    emit!(out, "{indent}var ptr{local} = IntPtr.Zero;");
                }
                emit!(out, "{indent}if ({name}.Count > 0)");
                emit!(out, "{indent}{{");
                emit!(out, "{indent}    var itemSize{local} = Marshal.SizeOf<{c_ty}>();");
                emit!(out, "{indent}    ptr{local} = Marshal.AllocHGlobal(itemSize{local} * {name}.Count);");
                emit!(out, "{indent}    for (var i = 0; i < {name}.Count; ++i)");
                emit!(out, "{indent}    {{");
                emit!(out, "{indent}        raw{local}Items[i] = {name}[i].ToRaw();");
                if predeclared {
                    emit!(out, "{indent}        built{local}Count = i + 1;");
                }
                emit!(out, "{indent}        Marshal.StructureToPtr(raw{local}Items[i], IntPtr.Add(ptr{local}, i * itemSize{local}), false);");
                emit!(out, "{indent}    }}");
                emit!(out, "{indent}}}");
                Binding::StructList
            }
            TypeRef::Vector { .. } => {
                emit!(out, "{indent}{decl_kw}items{local} = Interop.AllocUtf8Array({name});");
                emit!(out, "{indent}{decl_kw}block{local} = Interop.AllocPointerArray(items{local});");
                emit!(out, "{indent}var list{local} = new native_string_list_t {{ items = block{local}, count = new CLong(items{local}.Length) }};");
                Binding::StringList
            }
            TypeRef::Map { .. } => {
                emit!(out, "{indent}{decl_kw}map{local} = Interop.AllocStringMap({name});");
                Binding::StringMap
            }
            TypeRef::Callback { params: args } => {
                let delegate = delegate_name(owner, &param.name);
                register_delegate(delegates, &delegate, args, prefix);
                emit!(out, "{indent}{delegate} native{local} = {};", trampoline_lambda(args, &name));
                Binding::Callback
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::Struct {
                    name: type_name, ..
                } => {
                    let c_ty = c_type_name(prefix, type_name);
                    if !predeclared {
                        emit!(out, "{indent}var ptr{local} = IntPtr.Zero;");
                    }
                    emit!(out, "{indent}if ({name} is {{ }} value{local})");
                    emit!(out, "{indent}{{");
                    emit!(out, "{indent}    var raw{local} = value{local}.ToRaw();");
                    emit!(out, "{indent}    ptr{local} = Marshal.AllocHGlobal(Marshal.SizeOf<{c_ty}>());");
                    emit!(out, "{indent}    Marshal.StructureToPtr(raw{local}, ptr{local}, false);");
                    emit!(out, "{indent}}}");
                    Binding::StructPtr
                }
                TypeRef::Callback { params: args } => {
                    let delegate = delegate_name(owner, &param.name);
                    register_delegate(delegates, &delegate, args, prefix);
                    emit!(out, "{indent}{delegate}? native{local} = null;");
                    emit!(out, "{indent}if ({name} is {{ }} body{local})");
                    emit!(out, "{indent}{{");
                    emit!(out, "{indent}    native{local} = {};", trampoline_lambda(args, &format!("body{local}")));
                    emit!(out, "{indent}}}");
                    Binding::Callback
                }
                TypeRef::Map { .. } => {
                    emit!(out, "{indent}{decl_kw}map{local} = Interop.AllocStringMap({name});");
                    Binding::StringMap
                }
                _ => Binding::None,
            },
            _ => Binding::None,
        };
        bindings.push(binding);
    }
    bindings
}

fn render_param_cleanup(
    out: &mut String,
    api: &Api,
    params: &[Param],
    bindings: &[Binding],
    indent: &str,
) {
    for (param, binding) in params.iter().zip(bindings.iter()) {
        let local = param.name.to_snake_case().to_upper_camel_case();
        match binding {
            Binding::Bytes => {
                emit!(out, "{indent}if (ptr{local} != IntPtr.Zero) Marshal.FreeCoTaskMem(ptr{local});");
            }
            Binding::StructRaw => {
                if let TypeRef::Struct { name, .. } = param.ty.unwrap_optional() {
                    if cs_struct_owns_memory(api, name) {
                        emit!(out, "{indent}if (hasRaw{local}) {name}.ReleaseRaw(ref raw{local});");
                    }
                }
            }
            Binding::StructPtr => {
                emit!(out, "{indent}if (ptr{local} != IntPtr.Zero)");
                emit!(out, "{indent}{{");
                if let TypeRef::Struct { name, .. } = param.ty.unwrap_optional() {
                    if cs_struct_owns_memory(api, name) {
                        emit!(out, "{indent}    var owned{local} = Marshal.PtrToStructure<{}>(ptr{local});", c_type_name("native_", name));
                        emit!(out, "{indent}    {name}.ReleaseRaw(ref owned{local});");
                    }
                }
                emit!(out, "{indent}    Marshal.FreeHGlobal(ptr{local});");
                emit!(out, "{indent}}}");
            }
            Binding::StructList => {
                if let TypeRef::Vector { element } = &param.ty {
                    if let TypeRef::Struct { name, .. } = element.as_ref() {
                        if cs_struct_owns_memory(api, name) {
                            emit!(out, "{indent}if (raw{local}Items is not null)");
                            emit!(out, "{indent}{{");
                            emit!(out, "{indent}    for (var i = 0; i < built{local}Count; ++i)");
                            emit!(out, "{indent}        {name}.ReleaseRaw(ref raw{local}Items[i]);");
                            emit!(out, "{indent}}}");
                        }
                    }
                }
                emit!(out, "{indent}if (ptr{local} != IntPtr.Zero)");
                emit!(out, "{indent}{{");
                emit!(out, "{indent}    Marshal.FreeHGlobal(ptr{local});");
                emit!(out, "{indent}}}");
            }
            Binding::StringList => {
                emit!(out, "{indent}if (items{local} is not null) Interop.FreeUtf8Array(items{local});");
                emit!(out, "{indent}if (block{local} != IntPtr.Zero) Marshal.FreeHGlobal(block{local});");
            }
            Binding::StringMap => {
                emit!(out, "{indent}Interop.FreeStringMap(ref map{local});");
            }
            Binding::Callback | Binding::None => {}
        }
    }
}

fn call_args(params: &[Param], receiver: Option<String>) -> String {
    let mut args: Vec<String> = receiver.into_iter().collect();
    for param in params {
        let name = cs_ident(&param.name);
        let local = param.name.to_snake_case().to_upper_camel_case();
        match &param.ty {
            TypeRef::Bytes => args.push(format!("view{local}")),
            TypeRef::Object { shared: true, .. } => args.push(format!("{name}?.NativeHandle ?? 0")),
            TypeRef::Object { .. } => args.push(format!("{name}.NativeHandle")),
            TypeRef::Struct { .. } => args.push(format!("raw{local}")),
            TypeRef::Enum { .. } => args.push(format!("(int){name}")),
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                args.push(format!("ptr{local}"));
                args.push(format!("(nuint)raw{local}Items.Length"));
            }
            TypeRef::Vector { .. } => args.push(format!("list{local}")),
            TypeRef::Map { .. } => args.push(format!("map{local}")),
            TypeRef::Callback { .. } => {
                args.push(format!("native{local}"));
                args.push(format!("CallbackKeeper.Hold(native{local})"));
                args.push("CallbackKeeper.Release".to_string());
            }
            TypeRef::Int { name: int } if int_needs_conv(int) => args.push(int_to_raw(int, &name)),
            TypeRef::Alias { underlying, .. } => match underlying.as_ref() {
                TypeRef::Int { name: int } if int_needs_conv(int) => {
                    args.push(int_to_raw(int, &name))
                }
                _ => args.push(name),
            },
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::Object { .. } => args.push(format!("{name}?.NativeHandle ?? 0")),
                TypeRef::Struct { .. } => args.push(format!("ptr{local}")),
                TypeRef::Callback { .. } => {
                    args.push(format!("native{local}"));
                    args.push(format!("CallbackKeeper.Hold(native{local})"));
                    args.push("CallbackKeeper.Release".to_string());
                }
                TypeRef::Map { .. } => args.push(format!("map{local}")),
                _ => args.push(name),
            },
            _ => args.push(name),
        }
    }
    args.join(", ")
}

/// Single-expression conversion when the return value needs no cleanup statement.
fn render_return_expr(api: &Api, ty: &TypeRef, call: &str) -> Option<String> {
    match ty {
        TypeRef::Void => Some(call.to_string()),
        TypeRef::String | TypeRef::CString => Some(format!("Interop.ConsumeString({call})")),
        TypeRef::Bytes => Some(format!("Interop.ConsumeBytes({call})")),
        TypeRef::Struct { name, .. } if !cs_struct_owns_memory(api, name) => {
            Some(format!("{name}.FromRaw({call})"))
        }
        TypeRef::Enum { name, .. } => Some(format!("({name}){call}")),
        TypeRef::Object { name, .. } => {
            Some(format!("Interop.WrapOwned({call}, static __h => new {name}(__h))"))
        }
        TypeRef::Optional { inner } => render_return_expr(api, inner, call),
        TypeRef::Int { name } if int_needs_conv(name) => Some(int_from_raw(name, call)),
        TypeRef::Bool
        | TypeRef::Int { .. }
        | TypeRef::Float { .. }
        | TypeRef::RawPointer
        | TypeRef::Alias { .. } => Some(call.to_string()),
        _ => None,
    }
}

/// Converts `rawResult` into the public return value.
fn render_return(out: &mut String, api: &Api, ty: &TypeRef, prefix: &str, indent: &str) {
    match ty {
        TypeRef::Void => {}
        TypeRef::String | TypeRef::CString => {
            emit!(out, "{indent}return Interop.ConsumeString(rawResult);");
        }
        TypeRef::Bytes => {
            emit!(out, "{indent}return Interop.ConsumeBytes(rawResult);");
        }
        TypeRef::Struct { name, .. } => {
            if cs_struct_owns_memory(api, name) {
                emit!(out, "{indent}var result = {name}.FromRaw(in rawResult);");
                emit!(out, "{indent}Interop.{}(ref rawResult);", c_free_symbol(prefix, name));
                emit!(out, "{indent}return result;");
            } else {
                emit!(out, "{indent}return {name}.FromRaw(in rawResult);");
            }
        }
        TypeRef::Enum { name, .. } => {
            emit!(out, "{indent}return ({name})rawResult;");
        }
        TypeRef::Object { name, .. } => {
            emit!(out, "{indent}return rawResult == 0 ? null : new {name}(rawResult);");
        }
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Object { name, .. } => {
                let field = c_list_field(name);
                emit!(out, "{indent}var count = rawResult.{field} == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);");
                emit!(out, "{indent}var items = new {name}[count];");
                emit!(out, "{indent}for (var i = 0; i < count; i++)");
                emit!(out, "{indent}{{");
                emit!(out, "{indent}    items[i] = new {name}((ulong)Marshal.ReadInt64(rawResult.{field}, i * 8));");
                emit!(out, "{indent}}}");
                emit!(
                    out,
                    "{indent}// The handles now belong to `items`; free just the array."
                );
                emit!(out, "{indent}Interop.{}(ref rawResult);", c_list_release_symbol(prefix, name));
                emit!(out, "{indent}return items;");
            }
            TypeRef::Enum { name, .. } => {
                emit!(out, "{indent}var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);");
                emit!(out, "{indent}var items = new {name}[count];");
                emit!(out, "{indent}for (var i = 0; i < count; i++)");
                emit!(out, "{indent}{{");
                emit!(out, "{indent}    items[i] = ({name})Marshal.ReadInt32(rawResult.values, i * sizeof(int));");
                emit!(out, "{indent}}}");
                emit!(out, "{indent}Interop.{}(ref rawResult);", c_list_free_symbol(prefix, name));
                emit!(out, "{indent}return items;");
            }
            _ => {
                emit!(out, "{indent}return Interop.ConsumeStringList(ref rawResult);");
            }
        },
        TypeRef::Map { .. } => {
            emit!(out, "{indent}return Interop.ConsumeStringMap(ref rawResult);");
        }
        TypeRef::Optional { inner } => render_return(out, api, inner, prefix, indent),
        TypeRef::Int { name } if int_needs_conv(name) => {
            emit!(out, "{indent}return {};", int_from_raw(name, "rawResult"));
        }
        _ => {
            emit!(out, "{indent}return rawResult;");
        }
    }
}

// ---------------------------------------------------------------------------
// Types and names
// ---------------------------------------------------------------------------

fn cs_return_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Void => "void".to_string(),
        TypeRef::String | TypeRef::CString => "string?".to_string(),
        TypeRef::Bytes => "byte[]".to_string(),
        TypeRef::Object { name, .. } => format!("{name}?"),
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Object { name, .. } => format!("{name}[]"),
            TypeRef::Enum { name, .. } => format!("{name}[]"),
            _ => "string[]".to_string(),
        },
        TypeRef::Map { .. } => "Dictionary<string, string>".to_string(),
        TypeRef::Optional { inner } => {
            let base = cs_return_type(inner);
            if base.ends_with('?') {
                base
            } else {
                format!("{base}?")
            }
        }
        other => cs_public_type(other),
    }
}

fn cs_public_type(ty: &TypeRef) -> String {
    match ty {
        TypeRef::Void => "void".to_string(),
        TypeRef::Bool => "bool".to_string(),
        TypeRef::Int { name } => cs_public_int(name).to_string(),
        TypeRef::Float { name } => cs_float(name).to_string(),
        TypeRef::String | TypeRef::CString => "string?".to_string(),
        TypeRef::Bytes => "byte[]".to_string(),
        TypeRef::Alias { underlying, .. } => cs_public_type(underlying),
        TypeRef::Enum { name, .. } | TypeRef::Struct { name, .. } => name.clone(),
        TypeRef::Object { name, .. } => format!("{name}?"),
        TypeRef::Vector { element } => format!("{}[]", cs_public_type(element)),
        TypeRef::Map { .. } => "Dictionary<string, string>".to_string(),
        TypeRef::Optional { inner } => {
            let base = cs_public_type(inner);
            if base.ends_with('?') {
                base
            } else {
                format!("{base}?")
            }
        }
        TypeRef::RawPointer => "IntPtr".to_string(),
        TypeRef::Callback { .. } | TypeRef::Unsupported { .. } => "void".to_string(),
    }
}

fn cs_struct_field_type(ty: &TypeRef) -> String {
    match ty.unwrap_optional() {
        TypeRef::Callback { params } => format!("{}?", cs_action_type(params)),
        TypeRef::String | TypeRef::CString => "string?".to_string(),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            "string[]".into()
        }
        other => cs_public_type(other),
    }
}

/// The blittable mirror of a C struct field. Enums stay `int` here: the raw
/// layer cannot depend on the public assembly that declares the C# enums.
fn cs_raw_field_type(ty: &TypeRef, prefix: &str) -> String {
    match ty {
        TypeRef::Bool => "byte".to_string(),
        TypeRef::Int { name } => cs_raw_int(name).to_string(),
        TypeRef::Float { name } => cs_float(name).to_string(),
        TypeRef::String | TypeRef::CString => "IntPtr".to_string(),
        TypeRef::Bytes => "native_bytes_t".to_string(),
        TypeRef::Enum { .. } => "int".to_string(),
        TypeRef::Struct { name, .. } => c_type_name(prefix, name),
        TypeRef::Object { .. } => "ulong".to_string(),
        TypeRef::Alias { underlying, .. } => cs_raw_field_type(underlying, prefix),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            "native_string_list_t".to_string()
        }
        TypeRef::Map { .. } => "native_string_map_t".to_string(),
        TypeRef::RawPointer => "IntPtr".to_string(),
        _ => "IntPtr".to_string(),
    }
}

fn cs_public_int(name: &str) -> &'static str {
    match name {
        "char" | "signed char" => "sbyte",
        "short" => "short",
        "int" => "int",
        "long" => "long",
        "long long" => "long",
        "unsigned char" => "byte",
        "unsigned short" => "ushort",
        "unsigned int" => "uint",
        "unsigned long" => "ulong",
        "unsigned long long" => "ulong",
        _ => "int",
    }
}

fn cs_raw_int(name: &str) -> &'static str {
    match name {
        "long" => "CLong",
        "unsigned long" => "CULong",
        other => cs_public_int(other),
    }
}

fn int_needs_conv(name: &str) -> bool {
    matches!(name, "long" | "unsigned long")
}

fn int_to_raw(name: &str, value: &str) -> String {
    match name {
        "long" => format!("new CLong(checked((nint){value}))"),
        _ => format!("new CULong(checked((nuint){value}))"),
    }
}

fn int_from_raw(name: &str, value: &str) -> String {
    match name {
        "long" => format!("(long){value}.Value"),
        _ => format!("(ulong){value}.Value"),
    }
}

fn cs_float(name: &str) -> &'static str {
    match name {
        "float" => "float",
        _ => "double",
    }
}

fn enum_member(name: &str) -> String {
    name.strip_prefix('k').unwrap_or(name).to_upper_camel_case()
}

fn pascal(name: &str) -> String {
    name.to_upper_camel_case()
}

const CSHARP_KEYWORDS: &[&str] = &[
    "abstract",
    "as",
    "base",
    "bool",
    "break",
    "byte",
    "case",
    "catch",
    "char",
    "checked",
    "class",
    "const",
    "continue",
    "decimal",
    "default",
    "delegate",
    "do",
    "double",
    "else",
    "enum",
    "event",
    "explicit",
    "extern",
    "false",
    "finally",
    "fixed",
    "float",
    "for",
    "foreach",
    "goto",
    "if",
    "implicit",
    "in",
    "int",
    "interface",
    "internal",
    "is",
    "lock",
    "long",
    "namespace",
    "new",
    "null",
    "object",
    "operator",
    "out",
    "override",
    "params",
    "private",
    "protected",
    "public",
    "readonly",
    "ref",
    "return",
    "sbyte",
    "sealed",
    "short",
    "sizeof",
    "stackalloc",
    "static",
    "string",
    "struct",
    "switch",
    "this",
    "throw",
    "true",
    "try",
    "typeof",
    "uint",
    "ulong",
    "unchecked",
    "unsafe",
    "ushort",
    "using",
    "virtual",
    "void",
    "volatile",
    "while",
];

fn cs_ident(name: &str) -> String {
    cs_escape(name.to_snake_case().to_lower_camel_case())
}

fn cs_escape(ident: String) -> String {
    if CSHARP_KEYWORDS.contains(&ident.as_str()) {
        format!("@{ident}")
    } else {
        ident
    }
}

fn cs_method_name(class: &Class, method: &Method) -> String {
    let base = if is_binding_accessor(class, method) {
        method.binding_name()
    } else {
        &method.name
    };
    pascal(&with_overload_suffix(base.to_snake_case(), class, method))
}

fn generate_async_methods(ctx: &mut Ctx, class: &Class) {
    for method in &class.methods {
        if let Some(AsyncDecl {
            name,
            ty,
            declaration,
        }) = async_decl(method)
        {
            emit!(ctx.public, "    {declaration}\n    {{\n        var completion = new System.Threading.Tasks.TaskCompletionSource<{ty}>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);\n        {name}((success, value) => {{ if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException(\"Clipboard operation failed\")); }});\n        return completion.Task;\n    }}");
        }
    }
}


// ---------------------------------------------------------------------------
// Declarations
//
// The head line of every public declaration, shared by the renderer and by
// `reference`, so the API reference shows exactly what the binding declares.
// ---------------------------------------------------------------------------

fn enum_decl(item: &codegen_shared::ir::Enum) -> String {
    format!("public enum {}", item.name)
}

/// The enum member line, without its trailing comma.
fn enum_variant_decl(variant: &codegen_shared::ir::EnumVariant) -> String {
    format!("{} = {}", enum_member(&variant.name), variant.value)
}

fn struct_decl(item: &Struct) -> String {
    format!("public struct {}", item.name)
}

fn struct_field_decl(field: &codegen_shared::ir::Field) -> String {
    format!(
        "public {} {};",
        cs_struct_field_type(&field.ty),
        pascal(&field.name)
    )
}

fn event_group_decl(group: &EventGroup) -> String {
    format!("public abstract record {}", group.name)
}

/// Name of a positional property on an event variant record. C# forbids a
/// record positional parameter from sharing the enclosing record's name
/// (CS8866), so append `Value` when it collides.
fn event_field_name(variant_name: Option<&str>, field: &codegen_shared::ir::Field) -> String {
    let name = pascal(&field.name);
    if variant_name == Some(name.as_str()) {
        format!("{name}Value")
    } else {
        name
    }
}

/// A positional parameter of an event variant record.
fn event_field_decl(
    group: &EventGroup,
    variant_name: Option<&str>,
    field: &codegen_shared::ir::Field,
) -> String {
    format!(
        "{} {}",
        cs_event_field_type(group, &field.ty),
        event_field_name(variant_name, field)
    )
}

fn event_variant_decl(group: &EventGroup, variant: &codegen_shared::ir::EventVariant) -> String {
    let variant_name = pascal(&variant.discriminant);
    let fields: Vec<String> = group
        .common
        .iter()
        .chain(variant.fields.iter())
        .map(|f| event_field_decl(group, Some(&variant_name), f))
        .collect();
    if fields.is_empty() {
        format!("public sealed record {variant_name} : {};", group.name)
    } else {
        format!(
            "public sealed record {variant_name}({}) : {};",
            fields.join(", "),
            group.name
        )
    }
}

fn class_decl(api: &Api, class: &Class) -> String {
    if class.is_static() {
        return format!("public static partial class {}", class.name);
    }
    if !class.is_instance() {
        return format!("public sealed partial class {}", class.name);
    }
    if let Some(base) = &class.base {
        return format!("public partial class {} : {base}", class.name);
    }
    // A class other classes derive from cannot be sealed.
    let sealed = if is_base_of_any(api, &class.name) {
        ""
    } else {
        "sealed "
    };
    format!("public {sealed}partial class {} : IDisposable", class.name)
}

/// The factory's name and declaration line.
fn constructor_decl(api: &Api, class: &Class, ctor: &Constructor) -> (String, String) {
    let label = match constructor_suffix(class, ctor) {
        Some(suffix) => format!("Create{}", pascal(&suffix)),
        None => "Create".to_string(),
    };
    // A base constructor with the same name and parameter types is hidden.
    let hides_base = ancestor_constructors(api, class)
        .into_iter()
        .any(|(base, base_ctor)| {
            let base_label = match constructor_suffix(base, base_ctor) {
                Some(suffix) => format!("Create{}", pascal(&suffix)),
                None => "Create".to_string(),
            };
            base_label == label
                && base_ctor.params.len() == ctor.params.len()
                && base_ctor
                    .params
                    .iter()
                    .zip(&ctor.params)
                    .all(|(a, b)| a.ty == b.ty)
        });
    let modifier = if hides_base { "new " } else { "" };
    let declaration = format!(
        "public {modifier}static {}? {label}({})",
        class.name,
        cs_params(&ctor.params)
    );
    (label, declaration)
}

struct MethodDecl {
    name: String,
    /// Rendered as a get-only property rather than a method.
    property: bool,
    declaration: String,
}

fn method_decl(api: &Api, class: &Class, method: &Method) -> MethodDecl {
    let name = cs_method_name(class, method);
    let return_type = cs_return_type(&method.return_type);
    // A parameterless const getter reads better as a property, unless its name
    // would collide with the enclosing type.
    let accessor = is_binding_accessor(class, method) && method.params.is_empty();
    let property = accessor && name != class.name;
    let hides_base = ancestor_methods(api, class)
        .into_iter()
        .any(|(ancestor, base_method)| {
            let base_name = cs_method_name(ancestor, base_method);
            let base_property = is_binding_accessor(ancestor, base_method)
                && base_method.params.is_empty()
                && base_name != ancestor.name;
            if base_name != name || base_property != property {
                return false;
            }
            if property {
                true
            } else {
                base_method.params.len() == method.params.len()
                    && base_method
                        .params
                        .iter()
                        .zip(&method.params)
                        .all(|(a, b)| a.ty == b.ty)
            }
        });
    let new_kw = if hides_base { "new " } else { "" };
    let declaration = if property {
        format!("public {new_kw}{return_type} {name}")
    } else {
        let keyword = if !class.is_singleton() && method.is_static {
            format!("public {new_kw}static")
        } else {
            format!("public {new_kw}").trim_end().to_string()
        };
        format!(
            "{keyword} {return_type} {name}({})",
            cs_params(&method.params)
        )
    };
    MethodDecl {
        name,
        property,
        declaration,
    }
}

/// The `Task` wrapper emitted next to a method taking one
/// `(bool success, T value)` completion callback.
struct AsyncDecl {
    /// The wrapped method the body calls.
    name: String,
    /// The task's result type.
    ty: String,
    declaration: String,
}

fn async_decl(method: &Method) -> Option<AsyncDecl> {
    let [Param {
        ty: TypeRef::Callback { params },
        ..
    }] = method.params.as_slice()
    else {
        return None;
    };
    if !(params.len() == 2 && matches!(params[0], TypeRef::Bool) && callback_has_payload(params)) {
        return None;
    }
    let name = pascal(&method.binding_name());
    let ty = cs_return_type(&params[1]);
    let modifier = if method.is_static { "static " } else { "" };
    let declaration =
        format!("public {modifier}System.Threading.Tasks.Task<{ty}> {name}Async()");
    Some(AsyncDecl {
        name,
        ty,
        declaration,
    })
}

/// `AddListener` and `RemoveListener`.
fn listener_decls(group: &EventGroup) -> [String; 2] {
    [
        format!("public ulong AddListener(Action<{}> callback)", group.name),
        "public bool RemoveListener(ulong listenerId)".to_string(),
    ]
}

/// Signatures this generator emits, keyed by `codegen_shared::symbols`.
///
/// Absent by design: aliases (C# inlines the underlying type), struct methods
/// and struct constants (the public struct carries fields only), and
/// constructors of singletons (they get a `Shared` instance instead).
pub fn reference(
    api: &Api,
    _origins: &TypeOrigins,
    _prefix: &str,
) -> crate::reference::Reference {
    struct Emitter<'a> {
        api: &'a Api,
    }
    impl crate::reference::ReferenceEmitter for Emitter<'_> {
        fn enum_head(&mut self, item: &Enum) -> Option<(String, String)> {
            Some((item.name.clone(), enum_decl(item)))
        }
        fn enum_variant(&mut self, item: &Enum, variant: &EnumVariant) -> Option<(String, String)> {
            Some((
                format!("{}.{}", item.name, enum_member(&variant.name)),
                enum_variant_decl(variant),
            ))
        }
        fn struct_head(&mut self, item: &Struct) -> Option<(String, String)> {
            Some((item.name.clone(), struct_decl(item)))
        }
        fn struct_field(&mut self, _item: &Struct, field: &Field) -> Option<(String, String)> {
            Some((pascal(&field.name), struct_field_decl(field)))
        }
        fn event_group_head(&mut self, group: &EventGroup) -> Option<(String, String)> {
            Some((group.name.clone(), event_group_decl(group)))
        }
        fn event_common_field(
            &mut self,
            group: &EventGroup,
            field: &Field,
        ) -> Option<(String, String)> {
            // Common fields are positional parameters of every variant record.
            (!group.variants.is_empty())
                .then(|| (pascal(&field.name), event_field_decl(group, None, field)))
        }
        fn event_variant_head(
            &mut self,
            group: &EventGroup,
            variant: &EventVariant,
            _index: usize,
        ) -> Option<(String, String)> {
            Some((
                format!("{}.{}", group.name, pascal(&variant.discriminant)),
                event_variant_decl(group, variant),
            ))
        }
        fn event_variant_field(
            &mut self,
            group: &EventGroup,
            variant: &EventVariant,
            field: &Field,
        ) -> Option<(String, String)> {
            let variant_name = pascal(&variant.discriminant);
            Some((
                event_field_name(Some(&variant_name), field),
                event_field_decl(group, Some(&variant_name), field),
            ))
        }
        fn class_head(&mut self, class: &Class) -> Option<(String, String)> {
            Some((class.name.clone(), class_decl(self.api, class)))
        }
        fn constructor(&mut self, class: &Class, ctor: &Constructor) -> Option<(String, String)> {
            class
                .is_instance()
                .then(|| constructor_decl(self.api, class, ctor))
        }
        fn class_method(&mut self, class: &Class, method: &Method) -> Option<(String, String)> {
            let MethodDecl {
                name, declaration, ..
            } = method_decl(self.api, class, method);
            let signature = match async_decl(method) {
                Some(task) => format!("{declaration}\n{}", task.declaration),
                None => declaration,
            };
            Some((name, signature))
        }
        fn listener(
            &mut self,
            _class: &Class,
            group: Option<&EventGroup>,
        ) -> Option<(String, String)> {
            let group = group?;
            Some(("AddListener".to_string(), listener_decls(group).join("\n")))
        }
    }
    crate::reference::collect(api, &mut Emitter { api })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn support_emits_string_map_interop_helpers() {
        let support = generate_support(Path::new("")).contents;
        assert!(support.contains("public static Dictionary<string, string> ReadStringMap(in native_string_map_t map)"));
        assert!(support.contains("public static Dictionary<string, string> ConsumeStringMap(ref native_string_map_t map)"));
        assert!(support.contains("var entries = ReadStringMap(in map);"));
        assert!(support.contains("public static native_string_map_t AllocStringMap(IReadOnlyDictionary<string, string>? values)"));
        assert!(support.contains("public static void FreeStringMap(ref native_string_map_t map)"));
    }

    #[test]
    fn event_variant_renames_positional_property_colliding_with_record_name() {
        let group = EventGroup {
            name: "HttpClientEvent".to_string(),
            qualified_name: "nativeapi::HttpClientEvent".to_string(),
            common: vec![Field {
                name: "client_id".to_string(),
                ty: TypeRef::Int {
                    name: "unsigned int".to_string(),
                },
            }],
            variants: vec![EventVariant {
                name: "HttpClientResponseEvent".into(),
                qualified_name: "nativeapi::HttpClientResponseEvent".into(),
                discriminant: "response".to_string(),
                fields: vec![
                    Field {
                        name: "headers".to_string(),
                        ty: TypeRef::Map {
                            key: Box::new(TypeRef::String),
                            value: Box::new(TypeRef::String),
                        },
                    },
                    Field {
                        name: "response".to_string(),
                        ty: TypeRef::Struct {
                            name: "HttpResponse".to_string(),
                            qualified_name: "nativeapi::HttpResponse".to_string(),
                        },
                    },
                ],
            }],
        };

        let decl = event_variant_decl(&group, &group.variants[0]);
        assert_eq!(
            decl,
            "public sealed record Response(uint ClientId, Dictionary<string, string> Headers, HttpResponse ResponseValue) : HttpClientEvent;"
        );
    }

    #[test]
    fn callback_string_map_uses_matching_raw_type() {
        let map_ty = TypeRef::Map {
            key: Box::new(TypeRef::String),
            value: Box::new(TypeRef::String),
        };
        assert_eq!(cs_callback_c_type(&map_ty, "native_"), "native_string_map_t");
    }
}
