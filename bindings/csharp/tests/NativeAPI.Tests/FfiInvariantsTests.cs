using System.Runtime.InteropServices;
using CNativeAPI;
using NativeAPI;

namespace NativeAPI.Tests;

public class FfiInvariantsTests
{
    [Fact]
    public void ShortcutCallbackExceptionIsContainedAcrossReversePInvoke()
    {
        var options = new ShortcutOptions(
            "Ctrl+F19",
            () => throw new InvalidOperationException("intentional managed exception"),
            "csharp-exception-test",
            ShortcutScope.Application,
            true);
        using var shortcut = Shortcut.CreateWithIdAndOptions(401, options);
        Assert.NotNull(shortcut);

        // Must not unwind managed exception across native C ABI boundary.
        shortcut!.Invoke();

        var calls = 0;
        shortcut.SetCallback(() => calls++);
        shortcut.Invoke();
        Assert.Equal(1, calls);

        // Non-empty description round-trip.
        shortcut.SetDescription("updated");
        Assert.Equal("updated", shortcut.Description);
    }

    [Fact]
    public void FinalizerAndBorrowedDisposeAreSafe()
    {
        var scope = $"nativeapi-csharp-invariants-{Guid.NewGuid():N}";
        using var owned = Preferences.CreateWithScope(scope);
        Assert.NotNull(owned);

        try
        {
            // Borrowed handle disposal must not free the owned native handle.
            var borrowed = new Preferences(owned!.NativeHandle, ownsHandle: false);
            borrowed.Dispose();

            Assert.True(owned.Set("empty", ""));
            Assert.True(owned.Contains("empty"));
            Assert.NotEqual("fallback", owned.Get("empty", "fallback"));
            Assert.True(owned.Set("alive", "yes"));
            Assert.Equal("yes", owned.Get("alive", "fallback"));
        }
        finally
        {
            owned!.Clear();
        }

        // Exercise GC finalizer path (routed via native_handle_finalize_u64) without Dispose().
        CreateUnreferencedPreferences($"nativeapi-csharp-gc-{Guid.NewGuid():N}");
        GC.Collect();
        GC.WaitForPendingFinalizers();
        GC.Collect();
    }

    private static void CreateUnreferencedPreferences(string scope)
    {
        var prefs = Preferences.CreateWithScope(scope);
        Assert.NotNull(prefs);
        _ = prefs!.NativeHandle;
    }

    [Fact]
    public void StringListPreservesNullAndEmptyEntries()
    {
        var first = Marshal.StringToCoTaskMemUTF8("a");
        var third = Marshal.StringToCoTaskMemUTF8("b");
        var block = Interop.AllocPointerArray(new[] { first, IntPtr.Zero, third });
        try
        {
            var raw = new native_string_list_t
            {
                items = block,
                count = new CLong(3),
            };
            Assert.Equal(new[] { "a", "", "b" }, Interop.ReadStringList(in raw));
        }
        finally
        {
            Marshal.FreeHGlobal(block);
            Marshal.FreeCoTaskMem(first);
            Marshal.FreeCoTaskMem(third);
        }
    }

    [Fact]
    public void ClipboardRejectsNulIncludingRtf()
    {
        Assert.False(Clipboard.Shared.WriteText("a\0b"));
        Assert.False(Clipboard.Shared.WriteHtml("\ud800"));
        Assert.False(Clipboard.Shared.WriteRtf("{\\rtf1 a\0b}"));
        Assert.False(Clipboard.Shared.Write(new ClipboardData { Text = "\0" }));
        Assert.False(Clipboard.Shared.Write(new ClipboardData { Rtf = "{\\rtf1 \0}" }));
        Assert.False(Clipboard.Shared.WriteFilePaths(new[] { "/tmp/a\0b" }));
    }

    [Fact]
    public void BytesInteropPreservesEmbeddedNulAndEmpty()
    {
        var payload = new byte[] { 0x00, 0x01, 0x00, 0xFF, 0x42, 0x00 };
        var ptr = Interop.AllocBytes(payload);
        try
        {
            var raw = new native_bytes_t { data = ptr, length = (nuint)payload.Length };
            Assert.Equal(payload, Interop.ReadBytes(in raw));

            var view = new native_bytes_view_t { data = ptr, length = (nuint)payload.Length };
            Assert.Equal(payload, Interop.ReadBytesView(in view));
        }
        finally
        {
            if (ptr != IntPtr.Zero) Marshal.FreeCoTaskMem(ptr);
        }

        Assert.Equal(IntPtr.Zero, Interop.AllocBytes(Array.Empty<byte>()));
        var emptyRaw = default(native_bytes_t);
        Assert.Empty(Interop.ReadBytes(in emptyRaw));
        var emptyView = default(native_bytes_view_t);
        Assert.Empty(Interop.ReadBytesView(in emptyView));
        Interop.free_native_bytes(emptyRaw);
    }
}
