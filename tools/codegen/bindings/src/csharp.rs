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
    struct_has_owned_fields, struct_owns_memory, with_overload_suffix, TypeOrigins, STRING_FREE_FN,
    STRING_LIST_FREE_FN, STRING_MAP_FREE_FN,
};
use codegen_shared::GeneratedFile;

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
    writeln!(out, "// AUTO-GENERATED. DO NOT EDIT.").unwrap();
    writeln!(
        out,
        "// Any manual changes WILL BE LOST when this file is regenerated."
    )
    .unwrap();
    writeln!(out, "#nullable enable").unwrap();
    writeln!(out).unwrap();
    writeln!(out, "using System;").unwrap();
    writeln!(out, "using System.Collections.Generic;").unwrap();
    writeln!(out, "using System.Runtime.InteropServices;").unwrap();
    writeln!(out, "using System.Threading;").unwrap();
    if uses_raw {
        writeln!(out, "using {RAW_NAMESPACE};").unwrap();
    }
    writeln!(out).unwrap();
    writeln!(out, "namespace {namespace};").unwrap();
    writeln!(out).unwrap();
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
        writeln!(out, "{signature}").unwrap();
        writeln!(out).unwrap();
    }
    if !ctx.externs.is_empty() {
        writeln!(out, "public static partial class Interop").unwrap();
        writeln!(out, "{{").unwrap();
        let mut first = true;
        for decl in &ctx.externs {
            if !first {
                writeln!(out).unwrap();
            }
            first = false;
            writeln!(
                out,
                "    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]"
            )
            .unwrap();
            writeln!(out, "    {decl}").unwrap();
        }
        writeln!(out, "}}").unwrap();
        writeln!(out).unwrap();
    }
    Some(out)
}

/// Shared runtime pieces of the raw layer: the library name, the delegate
/// keeper, and the string list/map interop helpers.
pub fn generate_support(csharp_src: &Path) -> GeneratedFile {
    let mut out = String::new();
    banner(&mut out, RAW_NAMESPACE, false);
    writeln!(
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

    /// <summary>Reads an owned C string map and frees it.</summary>
    public static Dictionary<string, string> ConsumeStringMap(ref native_string_map_t map)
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
        {STRING_MAP_FREE_FN}(ref map);
        return entries;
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
    )
    .unwrap();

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
    writeln!(out, "{}", enum_decl(item)).unwrap();
    writeln!(out, "{{").unwrap();
    for variant in &item.variants {
        writeln!(out, "    {},", enum_variant_decl(variant)).unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

fn generate_struct(ctx: &mut Ctx, item: &Struct, prefix: &str) {
    let c_ty = c_type_name(prefix, &item.name);

    // Raw C mirror.
    let raw_out = &mut ctx.raw;
    writeln!(raw_out, "[StructLayout(LayoutKind.Sequential)]").unwrap();
    writeln!(raw_out, "public struct {c_ty}").unwrap();
    writeln!(raw_out, "{{").unwrap();
    for field in &item.fields {
        let raw_name = field.name.to_snake_case();
        match field.ty.unwrap_optional() {
            TypeRef::Callback { .. } => {
                writeln!(raw_out, "    public IntPtr {raw_name};").unwrap();
                writeln!(
                    raw_out,
                    "    public IntPtr {};",
                    codegen_shared::naming::c_user_data_param(&field.name)
                )
                .unwrap();
                writeln!(
                    raw_out,
                    "    public IntPtr {};",
                    codegen_shared::naming::c_release_user_data_param(&field.name)
                )
                .unwrap();
            }
            other => {
                writeln!(
                    raw_out,
                    "    public {} {raw_name};",
                    cs_raw_field_type(other, prefix)
                )
                .unwrap();
            }
        }
    }
    writeln!(raw_out, "}}").unwrap();
    writeln!(raw_out).unwrap();

    // Callback fields need their delegate types in the raw layer.
    for field in &item.fields {
        if let TypeRef::Callback { params } = field.ty.unwrap_optional() {
            struct_callback_delegate(&mut ctx.delegates, item, field, params, prefix);
        }
    }
    if struct_has_owned_fields(item) {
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
    writeln!(out, "{}", struct_decl(item)).unwrap();
    writeln!(out, "{{").unwrap();
    for field in &item.fields {
        writeln!(out, "    {}", struct_field_decl(field)).unwrap();
    }
    writeln!(out).unwrap();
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
    writeln!(out, ")").unwrap();
    writeln!(out, "    {{").unwrap();
    for field in &item.fields {
        writeln!(
            out,
            "        {} = {};",
            pascal(&field.name),
            cs_ident(&field.name)
        )
        .unwrap();
    }
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();

    // FromRaw: the borrowed view of a C value.
    writeln!(
        out,
        "    internal static {} FromRaw(in {c_ty} raw)",
        item.name
    )
    .unwrap();
    writeln!(out, "    {{").unwrap();
    write!(out, "        return new {}(", item.name).unwrap();
    for (index, field) in item.fields.iter().enumerate() {
        if index > 0 {
            write!(out, ", ").unwrap();
        }
        let raw = format!("raw.{}", field.name.to_snake_case());
        let value = match field.ty.unwrap_optional() {
            TypeRef::Bool => format!("{raw} != 0"),
            TypeRef::String | TypeRef::CString => format!("Marshal.PtrToStringUTF8({raw})"),
            TypeRef::Enum { name, .. } => format!("({name}){raw}"),
            TypeRef::Struct { name, .. } => format!("{name}.FromRaw(in {raw})"),
            TypeRef::Callback { .. } => "null".to_string(),
            TypeRef::Object { name, .. } => {
                format!("Interop.RetainOwned({raw}, static h => new {name}(h))")
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                format!("Interop.ReadStringList(in {raw})")
            }
            TypeRef::Int { name } if int_needs_conv(name) => int_from_raw(name, &raw),
            _ => raw,
        };
        write!(out, "{value}").unwrap();
    }
    writeln!(out, ");").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();

    // ToRaw plus a matching release for whatever it allocated.
    writeln!(out, "    internal {c_ty} ToRaw()").unwrap();
    writeln!(out, "    {{").unwrap();
    writeln!(out, "        var raw = new {c_ty}();").unwrap();
    for field in &item.fields {
        let raw = field.name.to_snake_case();
        let name = pascal(&field.name);
        match field.ty.unwrap_optional() {
            TypeRef::Bool => {
                writeln!(out, "        raw.{raw} = (byte)({name} ? 1 : 0);").unwrap();
            }
            TypeRef::String | TypeRef::CString => {
                writeln!(
                    out,
                    "        raw.{raw} = Marshal.StringToCoTaskMemUTF8({name});"
                )
                .unwrap();
            }
            TypeRef::Object { .. } => {
                writeln!(out, "        raw.{raw} = {name}?.NativeHandle ?? 0;").unwrap();
            }
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
                writeln!(out, "        var {raw}Values = {name} ?? Array.Empty<string>();\n        raw.{raw}.count = new CLong({raw}Values.Length);\n        raw.{raw}.items = Marshal.AllocCoTaskMem(IntPtr.Size * {raw}Values.Length);\n        for (var i = 0; i < {raw}Values.Length; ++i) Marshal.WriteIntPtr(raw.{raw}.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8({raw}Values[i]));").unwrap();
            }
            TypeRef::Enum { .. } => {
                writeln!(out, "        raw.{raw} = (int){name};").unwrap();
            }
            TypeRef::Struct { .. } => {
                writeln!(out, "        raw.{raw} = {name}.ToRaw();").unwrap();
            }
            TypeRef::Callback { params } => {
                let delegate = struct_callback_delegate(delegates, item, field, params, prefix);
                let user_data = codegen_shared::naming::c_user_data_param(&field.name);
                let release = codegen_shared::naming::c_release_user_data_param(&field.name);
                writeln!(out, "        if ({name} is {{ }} {raw}Body)").unwrap();
                writeln!(out, "        {{").unwrap();
                writeln!(
                    out,
                    "            {delegate} {raw}Native = {};",
                    trampoline_lambda(params, &format!("{raw}Body"))
                )
                .unwrap();
                writeln!(
                    out,
                    "            raw.{raw} = Marshal.GetFunctionPointerForDelegate({raw}Native);"
                )
                .unwrap();
                writeln!(
                    out,
                    "            raw.{user_data} = CallbackKeeper.Hold({raw}Native);"
                )
                .unwrap();
                writeln!(
                    out,
                    "            raw.{release} = CallbackKeeper.ReleasePointer;"
                )
                .unwrap();
                writeln!(out, "        }}").unwrap();
            }
            TypeRef::Int { name: int_name } if int_needs_conv(int_name) => {
                writeln!(out, "        raw.{raw} = {};", int_to_raw(int_name, &name)).unwrap();
            }
            _ => {
                writeln!(out, "        raw.{raw} = {name};").unwrap();
            }
        }
    }
    writeln!(out, "        return raw;").unwrap();
    writeln!(out, "    }}").unwrap();

    if struct_has_owned_fields(item) {
        writeln!(out).unwrap();
        writeln!(out, "    internal static void ReleaseRaw(ref {c_ty} raw)").unwrap();
        writeln!(out, "    {{").unwrap();
        for field in &item.fields {
            if matches!(
                field.ty.unwrap_optional(),
                TypeRef::String | TypeRef::CString
            ) {
                let raw = field.name.to_snake_case();
                writeln!(out, "        Marshal.FreeCoTaskMem(raw.{raw});").unwrap();
                writeln!(out, "        raw.{raw} = IntPtr.Zero;").unwrap();
            }
            if let TypeRef::Vector { element } = &field.ty {
                if matches!(element.as_ref(), TypeRef::String) {
                    let raw = field.name.to_snake_case();
                    writeln!(out, "        for (var i = 0; i < (int)raw.{raw}.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.{raw}.items, i * IntPtr.Size));\n        Marshal.FreeCoTaskMem(raw.{raw}.items);\n        raw.{raw} = default;").unwrap();
                }
            }
        }
        writeln!(out, "    }}").unwrap();
    }
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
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
    writeln!(raw_out, "[StructLayout(LayoutKind.Sequential)]").unwrap();
    writeln!(raw_out, "public struct {raw_ty}").unwrap();
    writeln!(raw_out, "{{").unwrap();
    writeln!(raw_out, "    public int type;").unwrap();
    for field in &group.common {
        writeln!(
            raw_out,
            "    public {} {};",
            cs_raw_field_type(field.ty.unwrap_optional(), prefix),
            field.name.to_snake_case()
        )
        .unwrap();
    }
    if !union_variants.is_empty() {
        writeln!(raw_out, "    public DataUnion data;").unwrap();
        writeln!(raw_out).unwrap();
        writeln!(raw_out, "    [StructLayout(LayoutKind.Explicit)]").unwrap();
        writeln!(raw_out, "    public struct DataUnion").unwrap();
        writeln!(raw_out, "    {{").unwrap();
        for variant in &union_variants {
            writeln!(
                raw_out,
                "        [FieldOffset(0)] public {}Data {};",
                pascal(&variant.discriminant),
                codegen_shared::naming::c_event_variant_field(&variant.discriminant)
            )
            .unwrap();
        }
        writeln!(raw_out, "    }}").unwrap();
        for variant in &union_variants {
            writeln!(raw_out).unwrap();
            writeln!(raw_out, "    [StructLayout(LayoutKind.Sequential)]").unwrap();
            writeln!(
                raw_out,
                "    public struct {}Data",
                pascal(&variant.discriminant)
            )
            .unwrap();
            writeln!(raw_out, "    {{").unwrap();
            for field in &variant.fields {
                writeln!(
                    raw_out,
                    "        public {} {};",
                    cs_raw_field_type(field.ty.unwrap_optional(), prefix),
                    field.name.to_snake_case()
                )
                .unwrap();
            }
            writeln!(raw_out, "    }}").unwrap();
        }
    }
    writeln!(raw_out, "}}").unwrap();
    writeln!(raw_out).unwrap();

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
    writeln!(
        out,
        "/// <summary>One {}, in its concrete form.</summary>",
        group.name
    )
    .unwrap();
    writeln!(out, "{}", event_group_decl(group)).unwrap();
    writeln!(out, "{{").unwrap();
    writeln!(out, "    private {}() {{ }}", group.name).unwrap();
    writeln!(out).unwrap();
    for variant in &group.variants {
        writeln!(out, "    {}", event_variant_decl(group, variant)).unwrap();
    }
    writeln!(out).unwrap();

    writeln!(
        out,
        "    internal static {}? FromRaw(in {raw_ty} raw)",
        group.name
    )
    .unwrap();
    writeln!(out, "    {{").unwrap();
    writeln!(out, "        switch (raw.type)").unwrap();
    writeln!(out, "        {{").unwrap();
    for (index, variant) in group.variants.iter().enumerate() {
        let payload = codegen_shared::naming::c_event_variant_field(&variant.discriminant);
        let mut values: Vec<String> = Vec::new();
        for field in &group.common {
            values.push(cs_event_field_expr(
                &field.ty,
                &format!("raw.{}", field.name.to_snake_case()),
            ));
        }
        for field in &variant.fields {
            values.push(cs_event_field_expr(
                &field.ty,
                &format!("raw.data.{payload}.{}", field.name.to_snake_case()),
            ));
        }
        writeln!(
            out,
            "            case {index}: return new {}({});",
            pascal(&variant.discriminant),
            values.join(", ")
        )
        .unwrap();
    }
    writeln!(out, "            default: return null;").unwrap();
    writeln!(out, "        }}").unwrap();
    writeln!(out, "    }}").unwrap();
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
}

/// Event payload handles are borrowed: the C side releases them when the
/// callback returns, so wrappers are built with `ownsHandle: false`.
fn cs_event_field_expr(ty: &TypeRef, access: &str) -> String {
    match ty.unwrap_optional() {
        TypeRef::Bool => format!("{access} != 0"),
        TypeRef::String | TypeRef::CString => format!("Marshal.PtrToStringUTF8({access})"),
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("Interop.ReadStringList(in {access})")
        }
        TypeRef::Enum { name, .. } => format!("({name}){access}"),
        TypeRef::Struct { name, .. } => format!("{name}.FromRaw(in {access})"),
        TypeRef::Object { name, .. } => format!("new {name}({access}, ownsHandle: false)"),
        TypeRef::Int { name } if int_needs_conv(name) => int_from_raw(name, access),
        _ => access.to_string(),
    }
}

fn cs_event_field_type(ty: &TypeRef) -> String {
    match ty.unwrap_optional() {
        TypeRef::Object { name, .. } => name.clone(),
        TypeRef::String | TypeRef::CString => "string?".to_string(),
        other => cs_public_type(other),
    }
}

fn generate_enum_list_struct(ctx: &mut Ctx, enum_name: &str, prefix: &str) {
    let list_ty = c_list_type_name(prefix, enum_name);
    let raw_out = &mut ctx.raw;
    writeln!(raw_out, "[StructLayout(LayoutKind.Sequential)]").unwrap();
    writeln!(raw_out, "public struct {list_ty}").unwrap();
    writeln!(raw_out, "{{").unwrap();
    writeln!(raw_out, "    public IntPtr values;").unwrap();
    writeln!(raw_out, "    public CLong count;").unwrap();
    writeln!(raw_out, "}}").unwrap();
    writeln!(raw_out).unwrap();
    let free = c_list_free_symbol(prefix, enum_name);
    ctx.externs.insert(format!(
        "public static extern void {free}(ref {list_ty} list);"
    ));
}

fn generate_list_struct(ctx: &mut Ctx, class_name: &str, prefix: &str) {
    let list_ty = c_list_type_name(prefix, class_name);
    let field = c_list_field(class_name);
    let raw_out = &mut ctx.raw;
    writeln!(raw_out, "[StructLayout(LayoutKind.Sequential)]").unwrap();
    writeln!(raw_out, "public struct {list_ty}").unwrap();
    writeln!(raw_out, "{{").unwrap();
    writeln!(raw_out, "    public IntPtr {field};").unwrap();
    writeln!(raw_out, "    public CLong count;").unwrap();
    writeln!(raw_out, "}}").unwrap();
    writeln!(raw_out).unwrap();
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
        writeln!(
            out,
            "/// <summary>Owned handle to a native {}.</summary>",
            class.name
        )
        .unwrap();
        writeln!(out, "{}", class_decl(api, class)).unwrap();
        writeln!(out, "{{").unwrap();
        writeln!(
            out,
            "    public {}(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) {{ }}",
            class.name
        )
        .unwrap();
        writeln!(out).unwrap();
    } else {
        let out = &mut ctx.public;
        writeln!(
            out,
            "/// <summary>Owned handle to a native {}.</summary>",
            class.name
        )
        .unwrap();
        writeln!(out, "{}", class_decl(api, class)).unwrap();
        writeln!(out, "{{").unwrap();
        writeln!(out, "    private ulong _nativeHandle;").unwrap();
        writeln!(out, "    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);").unwrap();
        writeln!(out, "    private readonly bool _ownsHandle;").unwrap();
        writeln!(out).unwrap();
        writeln!(
            out,
            "    public {}(ulong nativeHandle, bool ownsHandle = true)",
            class.name
        )
        .unwrap();
        writeln!(out, "    {{").unwrap();
        writeln!(out, "        _nativeHandle = nativeHandle;").unwrap();
        writeln!(out, "        _ownsHandle = ownsHandle;").unwrap();
        writeln!(out, "        if (!ownsHandle)").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            GC.SuppressFinalize(this);").unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out).unwrap();
        writeln!(out, "    ~{}() => ReleaseHandle(finalizing: true);", class.name).unwrap();
        writeln!(out).unwrap();
        writeln!(out, "    public void Dispose()").unwrap();
        writeln!(out, "    {{").unwrap();
        writeln!(out, "        ReleaseHandle(finalizing: false);").unwrap();
        writeln!(out, "        GC.SuppressFinalize(this);").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out).unwrap();
        writeln!(out, "    private void ReleaseHandle(bool finalizing)").unwrap();
        writeln!(out, "    {{").unwrap();
        writeln!(out, "        if (!_ownsHandle)").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            return;").unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "        var handle = Interlocked.Exchange(ref _nativeHandle, 0);").unwrap();
        writeln!(out, "        if (handle != 0)").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            if (finalizing)").unwrap();
        writeln!(out, "            {{").unwrap();
        writeln!(out, "                Interop.native_handle_finalize_u64(handle);").unwrap();
        writeln!(out, "            }}").unwrap();
        writeln!(out, "            else").unwrap();
        writeln!(out, "            {{").unwrap();
        writeln!(out, "                Interop.{free_symbol}(handle);").unwrap();
        writeln!(out, "            }}").unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out).unwrap();
    }

    for ctor in &class.constructors {
        generate_constructor(ctx, api, class, ctor, prefix);
    }

    for method in &class.methods {
        generate_method(ctx, api, class, method, prefix);
    }

    if let Some(symbol) = native_object_symbol {
        let out = &mut ctx.public;
        writeln!(
            out,
            "    /// <summary>Platform-specific native object behind this handle.</summary>"
        )
        .unwrap();
        writeln!(out, "    public IntPtr NativeObject").unwrap();
        writeln!(out, "    {{").unwrap();
        writeln!(out, "        get").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            try").unwrap();
        writeln!(out, "            {{").unwrap();
        writeln!(out, "                return Interop.{symbol}(NativeHandle);").unwrap();
        writeln!(out, "            }}").unwrap();
        writeln!(out, "            finally").unwrap();
        writeln!(out, "            {{").unwrap();
        writeln!(out, "                GC.KeepAlive(this);").unwrap();
        writeln!(out, "            }}").unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "    }}").unwrap();
        writeln!(out).unwrap();
    }

    if class.name == "ClipboardScope" {
        writeln!(ctx.public, "    private static bool ValidText(string? value)\n    {{\n        if (value is null) return true;\n        if (value.IndexOf((char)0) >= 0) return false;\n        try {{ new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }}\n        catch (System.Text.EncoderFallbackException) {{ return false; }}\n    }}").unwrap();
    }

    generate_async_methods(ctx, class);
    generate_listener(ctx, api, class, prefix);

    let out = &mut ctx.public;
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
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
        writeln!(out, "{}", class_decl(api, class)).unwrap();
        writeln!(out, "{{").unwrap();
        if !class.is_static() {
        writeln!(
            out,
            "    /// <summary>The shared instance backed by the native singleton.</summary>"
        )
        .unwrap();
        writeln!(
            out,
            "    public static {} Shared {{ get; }} = new {}();",
            class.name, class.name
        )
        .unwrap();
        writeln!(out).unwrap();
        writeln!(out, "    private {}() {{ }}", class.name).unwrap();
        writeln!(out).unwrap();
        }
    }

    for method in &class.methods {
        generate_method(ctx, api, class, method, prefix);
    }

    if class.name == "Clipboard" {
        writeln!(ctx.public, "    private static bool ValidText(string? value)\n    {{\n        if (value is null) return true;\n        if (value.IndexOf((char)0) >= 0) return false;\n        try {{ new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }}\n        catch (System.Text.EncoderFallbackException) {{ return false; }}\n    }}").unwrap();
    }
    generate_async_methods(ctx, class);
    generate_listener(ctx, api, class, prefix);

    let out = &mut ctx.public;
    writeln!(out, "}}").unwrap();
    writeln!(out).unwrap();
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
    writeln!(
        out,
        "    /// <summary>Creates a new {}; returns null if the native side failed.</summary>",
        class.name
    )
    .unwrap();
    writeln!(out, "    {declaration}").unwrap();
    writeln!(out, "    {{").unwrap();
    if needs_try {
        out.push_str(&decls);
        writeln!(out, "        try").unwrap();
        writeln!(out, "        {{").unwrap();
        out.push_str(&body);
        writeln!(
            out,
            "            var handle = Interop.{symbol}({});",
            call_args(&ctor.params, None)
        )
        .unwrap();
        writeln!(
            out,
            "            return handle == 0 ? null : new {}(handle);",
            class.name
        )
        .unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "        finally").unwrap();
        writeln!(out, "        {{").unwrap();
        render_param_cleanup(out, api, &ctor.params, &bindings, "            ");
        writeln!(out, "        }}").unwrap();
    } else {
        out.push_str(&body);
        writeln!(
            out,
            "        var handle = Interop.{symbol}({});",
            call_args(&ctor.params, None)
        )
        .unwrap();
        writeln!(
            out,
            "        return handle == 0 ? null : new {}(handle);",
            class.name
        )
        .unwrap();
    }
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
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

    let out = &mut ctx.public;
    writeln!(out, "    {declaration}").unwrap();
    writeln!(out, "    {{").unwrap();
    if property {
        writeln!(out, "        get").unwrap();
        writeln!(out, "        {{").unwrap();
    }

    if class.name == "Clipboard" || class.name == "ClipboardScope" {
        let data_invalid = "!ValidText(data.Text) || !ValidText(data.Html) || !ValidText(data.Rtf) || Array.Exists(data.FilePaths ?? Array.Empty<string>(), path => !ValidText(path))";
        match method.name.as_str() {
            "Write" => {
                writeln!(out, "{indent}if ({data_invalid}) return false;").unwrap();
            }
            "WriteText" => {
                writeln!(out, "{indent}if (!ValidText(text)) return false;").unwrap();
            }
            "WriteHtml" => {
                writeln!(out, "{indent}if (!ValidText(html)) return false;").unwrap();
            }
            "WriteRtf" => {
                writeln!(out, "{indent}if (!ValidText(rtf)) return false;").unwrap();
            }
            "WriteFilePaths" => {
                writeln!(
                    out,
                    "{indent}if (System.Linq.Enumerable.Any(filePaths, path => !ValidText(path))) return false;"
                )
                .unwrap();
            }
            "WriteFormatBase64" => {
                writeln!(
                    out,
                    "{indent}if (!ValidText(format) || !ValidText(base64Data)) return false;"
                )
                .unwrap();
            }
            "WriteAsync" => {
                writeln!(out, "{indent}if ({data_invalid}) {{ callback(false); return; }}").unwrap();
            }
            "WriteTextAsync" => {
                writeln!(out, "{indent}if (!ValidText(text)) {{ callback(false); return; }}").unwrap();
            }
            _ => {}
        }
    }
    let receiver = instance.then(|| "NativeHandle".to_string());
    let args = call_args(&method.params, receiver);

    if needs_try {
        out.push_str(&decls);
        writeln!(out, "{indent}try").unwrap();
        writeln!(out, "{indent}{{").unwrap();
        out.push_str(&body);
        if matches!(method.return_type, TypeRef::Void) {
            writeln!(out, "{inner_indent}Interop.{symbol}({args});").unwrap();
        } else {
            writeln!(out, "{inner_indent}var rawResult = Interop.{symbol}({args});").unwrap();
            render_return(out, api, &method.return_type, prefix, &inner_indent);
        }
        writeln!(out, "{indent}}}").unwrap();
        writeln!(out, "{indent}finally").unwrap();
        writeln!(out, "{indent}{{").unwrap();
        if needs_cleanup {
            render_param_cleanup(out, api, &method.params, &bindings, &inner_indent);
        }
        if instance {
            writeln!(out, "{inner_indent}GC.KeepAlive(this);").unwrap();
        }
        writeln!(out, "{indent}}}").unwrap();
    } else {
        out.push_str(&body);
        if matches!(method.return_type, TypeRef::Void) {
            writeln!(out, "{indent}Interop.{symbol}({args});").unwrap();
        } else {
            writeln!(out, "{indent}var rawResult = Interop.{symbol}({args});").unwrap();
            render_return(out, api, &method.return_type, prefix, indent);
        }
    }

    if property {
        writeln!(out, "        }}").unwrap();
        writeln!(out, "    }}").unwrap();
    } else {
        writeln!(out, "    }}").unwrap();
    }
    writeln!(out).unwrap();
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
    writeln!(
        out,
        "    /// <summary>Registers <paramref name=\"callback\"/> for every {} this {} emits.</summary>",
        group.name, class.name
    )
    .unwrap();
    writeln!(out, "    /// <remarks>").unwrap();
    writeln!(
        out,
        "    /// The delegate is kept alive until the listener is removed or its emitter"
    )
    .unwrap();
    writeln!(out, "    /// destroyed; the core releases it then.").unwrap();
    writeln!(out, "    /// </remarks>").unwrap();
    let [add_declaration, remove_declaration] = listener_decls(group);
    writeln!(out, "    {add_declaration}").unwrap();
    writeln!(out, "    {{").unwrap();
    writeln!(out, "        {delegate} native = (evt, userData) =>").unwrap();
    writeln!(out, "        {{").unwrap();
    writeln!(out, "            try").unwrap();
    writeln!(out, "            {{").unwrap();
    writeln!(out, "                if (evt == IntPtr.Zero)").unwrap();
    writeln!(out, "                {{").unwrap();
    writeln!(out, "                    return;").unwrap();
    writeln!(out, "                }}").unwrap();
    writeln!(
        out,
        "                var value = {}.FromRaw(Marshal.PtrToStructure<{raw_ty}>(evt));",
        group.name
    )
    .unwrap();
    writeln!(out, "                if (value is not null)").unwrap();
    writeln!(out, "                {{").unwrap();
    writeln!(out, "                    callback(value);").unwrap();
    writeln!(out, "                }}").unwrap();
    writeln!(out, "            }}").unwrap();
    writeln!(out, "            catch (Exception)").unwrap();
    writeln!(out, "            {{").unwrap();
    writeln!(out, "            }}").unwrap();
    writeln!(out, "        }};").unwrap();
    if instance {
        writeln!(out, "        try").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(
            out,
            "            return Interop.{add_symbol}({self_arg}native, CallbackKeeper.Hold(native), CallbackKeeper.Release);"
        )
        .unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "        finally").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            GC.KeepAlive(this);").unwrap();
        writeln!(out, "        }}").unwrap();
    } else {
        writeln!(
            out,
            "        return Interop.{add_symbol}({self_arg}native, CallbackKeeper.Hold(native), CallbackKeeper.Release);"
        )
        .unwrap();
    }
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();

    writeln!(
        out,
        "    /// <summary>Unregisters a listener. Returns false if unknown.</summary>"
    )
    .unwrap();
    writeln!(out, "    {remove_declaration}").unwrap();
    writeln!(out, "    {{").unwrap();
    if instance {
        writeln!(out, "        try").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(
            out,
            "            return Interop.{remove_symbol}({self_arg}listenerId);"
        )
        .unwrap();
        writeln!(out, "        }}").unwrap();
        writeln!(out, "        finally").unwrap();
        writeln!(out, "        {{").unwrap();
        writeln!(out, "            GC.KeepAlive(this);").unwrap();
        writeln!(out, "        }}").unwrap();
    } else {
        writeln!(
            out,
            "        return Interop.{remove_symbol}({self_arg}listenerId);"
        )
        .unwrap();
    }
    writeln!(out, "    }}").unwrap();
    writeln!(out).unwrap();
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
                    && matches!(ty, TypeRef::Struct { .. } | TypeRef::Vector { .. })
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
        TypeRef::Struct { name, .. } => c_type_name(prefix, name),
        TypeRef::Object { .. } => "ulong".to_string(),
        TypeRef::Alias { underlying, .. } => cs_callback_c_type(underlying, prefix),
        TypeRef::Int { name } => cs_raw_int(name).to_string(),
        TypeRef::Float { name } => cs_float(name).to_string(),
        TypeRef::Enum { .. } => "int".to_string(),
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
        // Copied out: the C side frees the list when the callback returns.
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            format!("Interop.ReadStringList(in {access})")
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
            TypeRef::Struct { name, .. } if struct_owns_memory(api, name)
        ),
        Binding::StructPtr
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
            TypeRef::Struct { name, .. } if struct_owns_memory(api, name) => {
                writeln!(out, "{indent}{} raw{local} = default;", c_type_name(prefix, name)).unwrap();
                writeln!(out, "{indent}var hasRaw{local} = false;").unwrap();
            }
            TypeRef::Struct { .. } => {}
            TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::Struct { .. }) => {
                let TypeRef::Struct { name, .. } = element.as_ref() else {
                    unreachable!()
                };
                let c_ty = c_type_name(prefix, name);
                writeln!(out, "{indent}{c_ty}[]? raw{local}Items = null;").unwrap();
                writeln!(out, "{indent}var built{local}Count = 0;").unwrap();
                writeln!(out, "{indent}var ptr{local} = IntPtr.Zero;").unwrap();
            }
            TypeRef::Vector { .. } => {
                writeln!(out, "{indent}IntPtr[]? items{local} = null;").unwrap();
                writeln!(out, "{indent}var block{local} = IntPtr.Zero;").unwrap();
            }
            TypeRef::Map { .. } => {
                writeln!(out, "{indent}IntPtr[]? keyItems{local} = null;").unwrap();
                writeln!(out, "{indent}IntPtr[]? valueItems{local} = null;").unwrap();
                writeln!(out, "{indent}var keyBlock{local} = IntPtr.Zero;").unwrap();
                writeln!(out, "{indent}var valueBlock{local} = IntPtr.Zero;").unwrap();
            }
            TypeRef::Optional { inner }
                if matches!(inner.as_ref(), TypeRef::Struct { .. }) =>
            {
                writeln!(out, "{indent}var ptr{local} = IntPtr.Zero;").unwrap();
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
            TypeRef::Struct { name: type_name, .. } => {
                let owns = struct_owns_memory(api, type_name);
                let kw = if predeclared && owns { "" } else { "var " };
                writeln!(out, "{indent}{kw}raw{local} = {name}.ToRaw();").unwrap();
                if predeclared && owns {
                    writeln!(out, "{indent}hasRaw{local} = true;").unwrap();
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
                writeln!(out, "{indent}{decl_kw}raw{local}Items = new {c_ty}[{name}.Count];").unwrap();
                if !predeclared {
                    writeln!(out, "{indent}var ptr{local} = IntPtr.Zero;").unwrap();
                }
                writeln!(out, "{indent}if ({name}.Count > 0)").unwrap();
                writeln!(out, "{indent}{{").unwrap();
                writeln!(
                    out,
                    "{indent}    var itemSize{local} = Marshal.SizeOf<{c_ty}>();"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}    ptr{local} = Marshal.AllocHGlobal(itemSize{local} * {name}.Count);"
                )
                .unwrap();
                writeln!(out, "{indent}    for (var i = 0; i < {name}.Count; ++i)").unwrap();
                writeln!(out, "{indent}    {{").unwrap();
                writeln!(out, "{indent}        raw{local}Items[i] = {name}[i].ToRaw();").unwrap();
                if predeclared {
                    writeln!(out, "{indent}        built{local}Count = i + 1;").unwrap();
                }
                writeln!(
                    out,
                    "{indent}        Marshal.StructureToPtr(raw{local}Items[i], IntPtr.Add(ptr{local}, i * itemSize{local}), false);"
                )
                .unwrap();
                writeln!(out, "{indent}    }}").unwrap();
                writeln!(out, "{indent}}}").unwrap();
                Binding::StructList
            }
            TypeRef::Vector { .. } => {
                writeln!(
                    out,
                    "{indent}{decl_kw}items{local} = Interop.AllocUtf8Array({name});"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}{decl_kw}block{local} = Interop.AllocPointerArray(items{local});"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}var list{local} = new native_string_list_t {{ items = block{local}, count = new CLong(items{local}.Length) }};"
                )
                .unwrap();
                Binding::StringList
            }
            TypeRef::Map { .. } => {
                writeln!(
                    out,
                    "{indent}{decl_kw}keyItems{local} = Interop.AllocUtf8Array(System.Linq.Enumerable.ToArray({name}.Keys));"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}{decl_kw}valueItems{local} = Interop.AllocUtf8Array(System.Linq.Enumerable.ToArray({name}.Values));"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}{decl_kw}keyBlock{local} = Interop.AllocPointerArray(keyItems{local});"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}{decl_kw}valueBlock{local} = Interop.AllocPointerArray(valueItems{local});"
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}var map{local} = new native_string_map_t {{ keys = keyBlock{local}, values = valueBlock{local}, count = new CLong(keyItems{local}.Length) }};"
                )
                .unwrap();
                Binding::StringMap
            }
            TypeRef::Callback { params: args } => {
                let delegate = delegate_name(owner, &param.name);
                register_delegate(delegates, &delegate, args, prefix);
                writeln!(
                    out,
                    "{indent}{delegate} native{local} = {};",
                    trampoline_lambda(args, &name)
                )
                .unwrap();
                Binding::Callback
            }
            TypeRef::Optional { inner } => match inner.as_ref() {
                TypeRef::Struct {
                    name: type_name, ..
                } => {
                    let c_ty = c_type_name(prefix, type_name);
                    if !predeclared {
                        writeln!(out, "{indent}var ptr{local} = IntPtr.Zero;").unwrap();
                    }
                    writeln!(out, "{indent}if ({name} is {{ }} value{local})").unwrap();
                    writeln!(out, "{indent}{{").unwrap();
                    writeln!(out, "{indent}    var raw{local} = value{local}.ToRaw();").unwrap();
                    writeln!(
                        out,
                        "{indent}    ptr{local} = Marshal.AllocHGlobal(Marshal.SizeOf<{c_ty}>());"
                    )
                    .unwrap();
                    writeln!(
                        out,
                        "{indent}    Marshal.StructureToPtr(raw{local}, ptr{local}, false);"
                    )
                    .unwrap();
                    writeln!(out, "{indent}}}").unwrap();
                    Binding::StructPtr
                }
                TypeRef::Callback { params: args } => {
                    let delegate = delegate_name(owner, &param.name);
                    register_delegate(delegates, &delegate, args, prefix);
                    writeln!(out, "{indent}{delegate}? native{local} = null;").unwrap();
                    writeln!(out, "{indent}if ({name} is {{ }} body{local})").unwrap();
                    writeln!(out, "{indent}{{").unwrap();
                    writeln!(
                        out,
                        "{indent}    native{local} = {};",
                        trampoline_lambda(args, &format!("body{local}"))
                    )
                    .unwrap();
                    writeln!(out, "{indent}}}").unwrap();
                    Binding::Callback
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
            Binding::StructRaw => {
                if let TypeRef::Struct { name, .. } = param.ty.unwrap_optional() {
                    if struct_owns_memory(api, name) {
                        writeln!(out, "{indent}if (hasRaw{local}) {name}.ReleaseRaw(ref raw{local});").unwrap();
                    }
                }
            }
            Binding::StructPtr => {
                writeln!(out, "{indent}if (ptr{local} != IntPtr.Zero)").unwrap();
                writeln!(out, "{indent}{{").unwrap();
                if let TypeRef::Struct { name, .. } = param.ty.unwrap_optional() {
                    if struct_owns_memory(api, name) {
                        writeln!(
                            out,
                            "{indent}    var owned{local} = Marshal.PtrToStructure<{}>(ptr{local});",
                            c_type_name("native_", name)
                        )
                        .unwrap();
                        writeln!(out, "{indent}    {name}.ReleaseRaw(ref owned{local});").unwrap();
                    }
                }
                writeln!(out, "{indent}    Marshal.FreeHGlobal(ptr{local});").unwrap();
                writeln!(out, "{indent}}}").unwrap();
            }
            Binding::StructList => {
                if let TypeRef::Vector { element } = &param.ty {
                    if let TypeRef::Struct { name, .. } = element.as_ref() {
                        if struct_owns_memory(api, name) {
                            writeln!(out, "{indent}if (raw{local}Items is not null)").unwrap();
                            writeln!(out, "{indent}{{").unwrap();
                            writeln!(
                                out,
                                "{indent}    for (var i = 0; i < built{local}Count; ++i)"
                            )
                            .unwrap();
                            writeln!(
                                out,
                                "{indent}        {name}.ReleaseRaw(ref raw{local}Items[i]);"
                            )
                            .unwrap();
                            writeln!(out, "{indent}}}").unwrap();
                        }
                    }
                }
                writeln!(out, "{indent}if (ptr{local} != IntPtr.Zero)").unwrap();
                writeln!(out, "{indent}{{").unwrap();
                writeln!(out, "{indent}    Marshal.FreeHGlobal(ptr{local});").unwrap();
                writeln!(out, "{indent}}}").unwrap();
            }
            Binding::StringList => {
                writeln!(out, "{indent}if (items{local} is not null) Interop.FreeUtf8Array(items{local});").unwrap();
                writeln!(out, "{indent}if (block{local} != IntPtr.Zero) Marshal.FreeHGlobal(block{local});").unwrap();
            }
            Binding::StringMap => {
                writeln!(out, "{indent}if (keyItems{local} is not null) Interop.FreeUtf8Array(keyItems{local});").unwrap();
                writeln!(out, "{indent}if (valueItems{local} is not null) Interop.FreeUtf8Array(valueItems{local});").unwrap();
                writeln!(out, "{indent}if (keyBlock{local} != IntPtr.Zero) Marshal.FreeHGlobal(keyBlock{local});").unwrap();
                writeln!(out, "{indent}if (valueBlock{local} != IntPtr.Zero) Marshal.FreeHGlobal(valueBlock{local});").unwrap();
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
                _ => args.push(name),
            },
            _ => args.push(name),
        }
    }
    args.join(", ")
}

/// Converts `rawResult` into the public return value.
fn render_return(out: &mut String, api: &Api, ty: &TypeRef, prefix: &str, indent: &str) {
    match ty {
        TypeRef::Void => {}
        TypeRef::String | TypeRef::CString => {
            writeln!(out, "{indent}return Interop.ConsumeString(rawResult);").unwrap();
        }
        TypeRef::Struct { name, .. } => {
            if struct_owns_memory(api, name) {
                writeln!(out, "{indent}var result = {name}.FromRaw(in rawResult);").unwrap();
                writeln!(
                    out,
                    "{indent}Interop.{}(ref rawResult);",
                    c_free_symbol(prefix, name)
                )
                .unwrap();
                writeln!(out, "{indent}return result;").unwrap();
            } else {
                writeln!(out, "{indent}return {name}.FromRaw(in rawResult);").unwrap();
            }
        }
        TypeRef::Enum { name, .. } => {
            writeln!(out, "{indent}return ({name})rawResult;").unwrap();
        }
        TypeRef::Object { name, .. } => {
            writeln!(
                out,
                "{indent}return rawResult == 0 ? null : new {name}(rawResult);"
            )
            .unwrap();
        }
        TypeRef::Vector { element } => match element.as_ref() {
            TypeRef::Object { name, .. } => {
                let field = c_list_field(name);
                writeln!(
                    out,
                    "{indent}var count = rawResult.{field} == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);"
                )
                .unwrap();
                writeln!(out, "{indent}var items = new {name}[count];").unwrap();
                writeln!(out, "{indent}for (var i = 0; i < count; i++)").unwrap();
                writeln!(out, "{indent}{{").unwrap();
                writeln!(
                    out,
                    "{indent}    items[i] = new {name}((ulong)Marshal.ReadInt64(rawResult.{field}, i * 8));"
                )
                .unwrap();
                writeln!(out, "{indent}}}").unwrap();
                writeln!(
                    out,
                    "{indent}// The handles now belong to `items`; free just the array."
                )
                .unwrap();
                writeln!(
                    out,
                    "{indent}Interop.{}(ref rawResult);",
                    c_list_release_symbol(prefix, name)
                )
                .unwrap();
                writeln!(out, "{indent}return items;").unwrap();
            }
            TypeRef::Enum { name, .. } => {
                writeln!(
                    out,
                    "{indent}var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);"
                )
                .unwrap();
                writeln!(out, "{indent}var items = new {name}[count];").unwrap();
                writeln!(out, "{indent}for (var i = 0; i < count; i++)").unwrap();
                writeln!(out, "{indent}{{").unwrap();
                writeln!(
                    out,
                    "{indent}    items[i] = ({name})Marshal.ReadInt32(rawResult.values, i * sizeof(int));"
                )
                .unwrap();
                writeln!(out, "{indent}}}").unwrap();
                writeln!(
                    out,
                    "{indent}Interop.{}(ref rawResult);",
                    c_list_free_symbol(prefix, name)
                )
                .unwrap();
                writeln!(out, "{indent}return items;").unwrap();
            }
            _ => {
                writeln!(
                    out,
                    "{indent}return Interop.ConsumeStringList(ref rawResult);"
                )
                .unwrap();
            }
        },
        TypeRef::Map { .. } => {
            writeln!(
                out,
                "{indent}return Interop.ConsumeStringMap(ref rawResult);"
            )
            .unwrap();
        }
        TypeRef::Optional { inner } => render_return(out, api, inner, prefix, indent),
        TypeRef::Int { name } if int_needs_conv(name) => {
            writeln!(out, "{indent}return {};", int_from_raw(name, "rawResult")).unwrap();
        }
        _ => {
            writeln!(out, "{indent}return rawResult;").unwrap();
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
        TypeRef::Enum { .. } => "int".to_string(),
        TypeRef::Struct { name, .. } => c_type_name(prefix, name),
        TypeRef::Object { .. } => "ulong".to_string(),
        TypeRef::Alias { underlying, .. } => cs_raw_field_type(underlying, prefix),
        TypeRef::Vector { element } if matches!(element.as_ref(), TypeRef::String) => {
            "native_string_list_t".to_string()
        }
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
    let ident = name.to_snake_case().to_lower_camel_case();
    if CSHARP_KEYWORDS.contains(&ident.as_str()) {
        format!("@{ident}")
    } else {
        format!("{ident}")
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
            writeln!(ctx.public, "    {declaration}\n    {{\n        var completion = new System.Threading.Tasks.TaskCompletionSource<{ty}>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);\n        {name}((success, value) => {{ if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException(\"Clipboard operation failed\")); }});\n        return completion.Task;\n    }}").unwrap();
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

/// A positional parameter of an event variant record.
fn event_field_decl(field: &codegen_shared::ir::Field) -> String {
    format!("{} {}", cs_event_field_type(&field.ty), pascal(&field.name))
}

fn event_variant_decl(group: &EventGroup, variant: &codegen_shared::ir::EventVariant) -> String {
    let fields: Vec<String> = group
        .common
        .iter()
        .chain(variant.fields.iter())
        .map(event_field_decl)
        .collect();
    if fields.is_empty() {
        format!(
            "public sealed record {} : {};",
            pascal(&variant.discriminant),
            group.name
        )
    } else {
        format!(
            "public sealed record {}({}) : {};",
            pascal(&variant.discriminant),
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
            (!group.variants.is_empty()).then(|| (pascal(&field.name), event_field_decl(field)))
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
            _group: &EventGroup,
            _variant: &EventVariant,
            field: &Field,
        ) -> Option<(String, String)> {
            Some((pascal(&field.name), event_field_decl(field)))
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
