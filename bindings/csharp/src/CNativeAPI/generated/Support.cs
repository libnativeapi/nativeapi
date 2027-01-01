// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

public static class Libraries
{
    public const string NativeApi = "nativeapi";
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ReleaseUserDataNativeCallback(IntPtr userData);

/// <summary>
/// Keeps each callback delegate alive for as long as the core may call it.
/// The user_data passed with a delegate is a GCHandle to it; the core hands
/// it back to <see cref="Release"/> once it lets the callback go.
/// </summary>
public static class CallbackKeeper
{
    /// <summary>The user_data for <paramref name="callback"/>; zero for null.</summary>
    public static IntPtr Hold(Delegate? callback) =>
        callback is null ? IntPtr.Zero : GCHandle.ToIntPtr(GCHandle.Alloc(callback));

    /// <summary>The release function passed with every callback. Static, so it outlives them all.</summary>
    public static readonly ReleaseUserDataNativeCallback Release = userData =>
    {
        if (userData != IntPtr.Zero)
        {
            try
            {
                GCHandle.FromIntPtr(userData).Free();
            }
            catch (Exception)
            {
            }
        }
    };

    /// <summary><see cref="Release"/> as a function pointer, for struct fields.</summary>
    public static readonly IntPtr ReleasePointer = Marshal.GetFunctionPointerForDelegate(Release);
}

[StructLayout(LayoutKind.Sequential)]
public struct native_bytes_view_t
{
    public IntPtr data;
    public nuint length;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_bytes_t
{
    public IntPtr data;
    public nuint length;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_string_list_t
{
    public IntPtr items;
    public CLong count;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_string_map_t
{
    public IntPtr keys;
    public IntPtr values;
    public CLong count;
}

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void free_native_bytes(native_bytes_t bytes);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void free_c_str(IntPtr str);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_string_list_free(ref native_string_list_t list);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_string_map_free(ref native_string_map_t map);

    /// <summary>Reads an owned C string and frees it.</summary>
    public static string? ConsumeString(IntPtr value)
    {
        if (value == IntPtr.Zero)
        {
            return null;
        }
        try
        {
            return Marshal.PtrToStringUTF8(value);
        }
        finally
        {
            free_c_str(value);
        }
    }

    /// <summary>Copies a borrowed C byte buffer into a managed byte array.</summary>
    public static byte[] ReadBytes(in native_bytes_t bytes)
    {
        if (bytes.data == IntPtr.Zero || bytes.length == 0)
        {
            return Array.Empty<byte>();
        }
        var length = checked((int)bytes.length);
        var result = new byte[length];
        Marshal.Copy(bytes.data, result, 0, length);
        return result;
    }

    /// <summary>Copies a borrowed C byte view into a managed byte array.</summary>
    public static byte[] ReadBytesView(in native_bytes_view_t bytes)
    {
        if (bytes.data == IntPtr.Zero || bytes.length == 0)
        {
            return Array.Empty<byte>();
        }
        var length = checked((int)bytes.length);
        var result = new byte[length];
        Marshal.Copy(bytes.data, result, 0, length);
        return result;
    }

    /// <summary>Reads an owned C byte buffer and frees it.</summary>
    public static byte[] ConsumeBytes(native_bytes_t bytes)
    {
        try
        {
            return ReadBytes(in bytes);
        }
        finally
        {
            free_native_bytes(bytes);
        }
    }

    /// <summary>Copies managed bytes into unmanaged memory; returns IntPtr.Zero for null/empty.</summary>
    public static IntPtr AllocBytes(byte[]? values)
    {
        if (values is null || values.Length == 0)
        {
            return IntPtr.Zero;
        }
        var ptr = Marshal.AllocCoTaskMem(values.Length);
        Marshal.Copy(values, 0, ptr, values.Length);
        return ptr;
    }

    /// <summary>Reads an owned C string list and frees it.</summary>
    public static string[] ConsumeStringList(ref native_string_list_t list)
    {
        var items = ReadStringList(in list);
        native_string_list_free(ref list);
        return items;
    }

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
    {
        try { return call(handle); }
        finally { GC.KeepAlive(owner); }
    }

    /// <summary>Executes a void instance call while keeping the managed wrapper alive.</summary>
    public static void WithHandle(object owner, ulong handle, Action<ulong> call)
    {
        try { call(handle); }
        finally { GC.KeepAlive(owner); }
    }

    /// <summary>Releases an owned native handle once, routing finalizers through the async C finalizer.</summary>
    public static void ReleaseHandle(ref ulong slot, bool ownsHandle, bool finalizing, Action<ulong> free)
    {
        if (!ownsHandle) return;
        var handle = Interlocked.Exchange(ref slot, 0);
        if (handle == 0) return;
        if (finalizing) native_handle_finalize_u64(handle);
        else free(handle);
    }

    /// <summary>Wraps a newly owned handle or returns null when zero.</summary>
    public static T? WrapOwned<T>(ulong handle, Func<ulong, T> create) where T : class
        => handle == 0 ? null : create(handle);

    /// <summary>Rejects strings containing interior NUL characters or lone surrogates.</summary>
    public static bool ValidUtf8String(string? value)
    {
        if (value is null) return true;
        if (value.IndexOf((char)0) >= 0) return false;
        try { new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }
        catch (System.Text.EncoderFallbackException) { return false; }
    }

    /// <summary>Rejects strings containing interior NUL characters or lone surrogates.</summary>
    public static bool ValidClipboardText(string? value) => ValidUtf8String(value);

    /// <summary>Retains a native handle and wraps it, or returns null when invalid.</summary>
    public static T? RetainOwned<T>(ulong handle, Func<ulong, T> create) where T : class
    {
        if (handle == 0)
        {
            return null;
        }
        var retained = native_handle_retain(handle);
        return retained == 0 ? null : create(retained);
    }

    /// <summary>Copies a borrowed C string list, leaving it to its owner.</summary>
    public static string[] ReadStringList(in native_string_list_t list)
    {
        var count = list.items == IntPtr.Zero ? 0 : checked((int)list.count.Value);
        var items = new string[count];
        for (var i = 0; i < count; i++)
        {
            var ptr = Marshal.ReadIntPtr(list.items, i * IntPtr.Size);
            items[i] = ptr == IntPtr.Zero ? string.Empty : Marshal.PtrToStringUTF8(ptr) ?? string.Empty;
        }
        return items;
    }

    /// <summary>Copies a borrowed C string map, leaving it to its owner.</summary>
    public static Dictionary<string, string> ReadStringMap(in native_string_map_t map)
    {
        var count = map.keys == IntPtr.Zero || map.values == IntPtr.Zero
            ? 0
            : checked((int)map.count.Value);
        var entries = new Dictionary<string, string>(count);
        for (var i = 0; i < count; i++)
        {
            var keyPtr = Marshal.ReadIntPtr(map.keys, i * IntPtr.Size);
            if (keyPtr == IntPtr.Zero)
            {
                continue;
            }
            var valuePtr = Marshal.ReadIntPtr(map.values, i * IntPtr.Size);
            var value = valuePtr == IntPtr.Zero ? string.Empty : Marshal.PtrToStringUTF8(valuePtr) ?? string.Empty;
            entries[Marshal.PtrToStringUTF8(keyPtr) ?? string.Empty] = value;
        }
        return entries;
    }

    /// <summary>Reads an owned C string map and frees it.</summary>
    public static Dictionary<string, string> ConsumeStringMap(ref native_string_map_t map)
    {
        var entries = ReadStringMap(in map);
        native_string_map_free(ref map);
        return entries;
    }

    /// <summary>Copies a managed string map into unmanaged CoTaskMem memory.</summary>
    public static native_string_map_t AllocStringMap(IReadOnlyDictionary<string, string>? values)
    {
        if (values is null || values.Count == 0)
        {
            return default;
        }
        var count = values.Count;
        var keys = Marshal.AllocCoTaskMem(IntPtr.Size * count);
        var vals = IntPtr.Zero;
        var written = 0;
        try
        {
            vals = Marshal.AllocCoTaskMem(IntPtr.Size * count);
            foreach (var entry in values)
            {
                var keyPtr = Marshal.StringToCoTaskMemUTF8(entry.Key);
                IntPtr valPtr;
                try
                {
                    valPtr = Marshal.StringToCoTaskMemUTF8(entry.Value);
                }
                catch
                {
                    Marshal.FreeCoTaskMem(keyPtr);
                    throw;
                }
                Marshal.WriteIntPtr(keys, written * IntPtr.Size, keyPtr);
                Marshal.WriteIntPtr(vals, written * IntPtr.Size, valPtr);
                written++;
            }
            return new native_string_map_t { keys = keys, values = vals, count = new CLong(written) };
        }
        catch
        {
            var partial = new native_string_map_t { keys = keys, values = vals, count = new CLong(written) };
            FreeStringMap(ref partial);
            throw;
        }
    }

    /// <summary>Frees a native string map allocated by <see cref="AllocStringMap"/>.</summary>
    public static void FreeStringMap(ref native_string_map_t map)
    {
        var count = checked((int)map.count.Value);
        if (map.keys != IntPtr.Zero)
        {
            for (var i = 0; i < count; i++)
            {
                Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(map.keys, i * IntPtr.Size));
            }
            Marshal.FreeCoTaskMem(map.keys);
        }
        if (map.values != IntPtr.Zero)
        {
            for (var i = 0; i < count; i++)
            {
                Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(map.values, i * IntPtr.Size));
            }
            Marshal.FreeCoTaskMem(map.values);
        }
        map = default;
    }

    /// <summary>Copies strings into unmanaged UTF-8 buffers.</summary>
    public static IntPtr[] AllocUtf8Array(IReadOnlyList<string> values)
    {
        var ptrs = new IntPtr[values.Count];
        for (var i = 0; i < values.Count; i++)
        {
            ptrs[i] = Marshal.StringToCoTaskMemUTF8(values[i]);
        }
        return ptrs;
    }

    /// <summary>Copies a pointer array into one unmanaged block.</summary>
    public static IntPtr AllocPointerArray(IntPtr[] values)
    {
        var block = Marshal.AllocHGlobal(IntPtr.Size * Math.Max(values.Length, 1));
        Marshal.Copy(values, 0, block, values.Length);
        return block;
    }

    public static void FreeUtf8Array(IntPtr[] values)
    {
        foreach (var ptr in values)
        {
            if (ptr != IntPtr.Zero)
            {
                Marshal.FreeCoTaskMem(ptr);
            }
        }
    }
}
