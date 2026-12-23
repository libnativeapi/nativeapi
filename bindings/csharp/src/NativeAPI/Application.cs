// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum LogLevel
{
    Off = 0,
    Error = 1,
    Warning = 2,
    Info = 3,
    Debug = 4,
    Trace = 5,
}

public enum SystemShutdownReason
{
    Unknown = 0,
    Shutdown = 1,
    Logoff = 2,
}

public enum SystemSessionChangeReason
{
    Unknown = 0,
    ConsoleConnect = 1,
    ConsoleDisconnect = 2,
    RemoteConnect = 3,
    RemoteDisconnect = 4,
    SessionLogon = 5,
    SessionLogoff = 6,
    SessionLock = 7,
    SessionUnlock = 8,
    RemoteControl = 9,
}

/// <summary>One ApplicationEvent, in its concrete form.</summary>
public abstract record ApplicationEvent
{
    private ApplicationEvent() { }

    public sealed record Started : ApplicationEvent;
    public sealed record Exiting(int ExitCode) : ApplicationEvent;
    public sealed record Activated : ApplicationEvent;
    public sealed record Deactivated : ApplicationEvent;
    public sealed record QuitRequested(EventRequest Request) : ApplicationEvent;
    public sealed record SystemBrightnessChanged(Brightness Brightness) : ApplicationEvent;
    public sealed record SecondInstance(string?[] Arguments, string? WorkingDirectory) : ApplicationEvent;
    public sealed record Reopened(bool HasVisibleWindows) : ApplicationEvent;
    public sealed record SystemShutdown(SystemShutdownReason ShutdownReason) : ApplicationEvent;
    public sealed record SystemSessionChanged(SystemSessionChangeReason SessionChangeReason, int SessionId) : ApplicationEvent;

    internal static ApplicationEvent? FromRaw(in native_application_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Started();
            case 1: return new Exiting(raw.data.exiting.exit_code);
            case 2: return new Activated();
            case 3: return new Deactivated();
            case 4: return new QuitRequested(new EventRequest(raw.data.quit_requested.request, ownsHandle: false));
            case 5: return new SystemBrightnessChanged((Brightness)raw.data.system_brightness_changed.brightness);
            case 6: return new SecondInstance(Interop.ReadStringList(in raw.data.second_instance.arguments), Marshal.PtrToStringUTF8(raw.data.second_instance.working_directory));
            case 7: return new Reopened(raw.data.reopened.has_visible_windows != 0);
            case 8: return new SystemShutdown((SystemShutdownReason)raw.data.system_shutdown.shutdown_reason);
            case 9: return new SystemSessionChanged((SystemSessionChangeReason)raw.data.system_session_changed.session_change_reason, raw.data.system_session_changed.session_id);
            default: return null;
        }
    }
}

public sealed partial class Application
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static Application Shared { get; } = new Application();

    private Application() { }

    public int Run()
    {
        var rawResult = Interop.native_application_run();
        return rawResult;
    }

    public int RunWithWindow(Window? window)
    {
        var rawResult = Interop.native_application_run_with_window(window?.NativeHandle ?? 0);
        return rawResult;
    }

    public void Quit(int exitCode)
    {
        Interop.native_application_quit(exitCode);
    }

    public bool IsRunning()
    {
        var rawResult = Interop.native_application_is_running();
        return rawResult;
    }

    public bool IsSingleInstance()
    {
        var rawResult = Interop.native_application_is_single_instance();
        return rawResult;
    }

    public bool RequestSingleInstanceLock(string identifier, IReadOnlyList<string> arguments)
    {
        IntPtr[]? itemsArguments = null;
        var blockArguments = IntPtr.Zero;
        try
        {
            itemsArguments = Interop.AllocUtf8Array(arguments);
            blockArguments = Interop.AllocPointerArray(itemsArguments);
            var listArguments = new native_string_list_t { items = blockArguments, count = new CLong(itemsArguments.Length) };
            var rawResult = Interop.native_application_request_single_instance_lock(identifier, listArguments);
            return rawResult;
        }
        finally
        {
            if (itemsArguments is not null) Interop.FreeUtf8Array(itemsArguments);
            if (blockArguments != IntPtr.Zero) Marshal.FreeHGlobal(blockArguments);
        }
    }

    public bool HasSingleInstanceLock()
    {
        var rawResult = Interop.native_application_has_single_instance_lock();
        return rawResult;
    }

    public void ReleaseSingleInstanceLock()
    {
        Interop.native_application_release_single_instance_lock();
    }

    public bool Show()
    {
        var rawResult = Interop.native_application_show();
        return rawResult;
    }

    public bool Hide()
    {
        var rawResult = Interop.native_application_hide();
        return rawResult;
    }

    public bool IsVisible()
    {
        var rawResult = Interop.native_application_is_visible();
        return rawResult;
    }

    public bool SetIcon(string iconPath)
    {
        var rawResult = Interop.native_application_set_icon(iconPath);
        return rawResult;
    }

    public bool SetTerminateAfterLastWindowClosed(bool isEnabled)
    {
        var rawResult = Interop.native_application_set_terminate_after_last_window_closed(isEnabled);
        return rawResult;
    }

    public bool ShouldTerminateAfterLastWindowClosed()
    {
        var rawResult = Interop.native_application_should_terminate_after_last_window_closed();
        return rawResult;
    }

    public bool IsActive()
    {
        var rawResult = Interop.native_application_is_active();
        return rawResult;
    }

    public bool Deactivate()
    {
        var rawResult = Interop.native_application_deactivate();
        return rawResult;
    }

    public bool SetDockIconVisible(bool visible)
    {
        var rawResult = Interop.native_application_set_dock_icon_visible(visible);
        return rawResult;
    }

    public bool SetProgressBar(double progress)
    {
        var rawResult = Interop.native_application_set_progress_bar(progress);
        return rawResult;
    }

    public bool SetBadgeLabel(string label)
    {
        var rawResult = Interop.native_application_set_badge_label(label);
        return rawResult;
    }

    public bool SetBrightness(Brightness brightness)
    {
        var rawResult = Interop.native_application_set_brightness((int)brightness);
        return rawResult;
    }

    public Brightness GetSystemBrightness()
    {
        var rawResult = Interop.native_application_get_system_brightness();
        return (Brightness)rawResult;
    }

    public bool SetMenuBar(Menu? menu)
    {
        var rawResult = Interop.native_application_set_menu_bar(menu?.NativeHandle ?? 0);
        return rawResult;
    }

    public Window? GetPrimaryWindow()
    {
        var rawResult = Interop.native_application_get_primary_window();
        return rawResult == 0 ? null : new Window(rawResult);
    }

    public void SetPrimaryWindow(Window? window)
    {
        Interop.native_application_set_primary_window(window?.NativeHandle ?? 0);
    }

    public Window[] GetAllWindows()
    {
        var rawResult = Interop.native_application_get_all_windows();
        var count = rawResult.windows == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new Window[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new Window((ulong)Marshal.ReadInt64(rawResult.windows, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_window_list_release(ref rawResult);
        return items;
    }

    public void SetLogLevel(LogLevel level)
    {
        Interop.native_application_set_log_level((int)level);
    }

    public LogLevel GetLogLevel()
    {
        var rawResult = Interop.native_application_get_log_level();
        return (LogLevel)rawResult;
    }

    public bool SetLogFile(string path)
    {
        var rawResult = Interop.native_application_set_log_file(path);
        return rawResult;
    }

    public string? GetLogFile()
    {
        var rawResult = Interop.native_application_get_log_file();
        return Interop.ConsumeString(rawResult);
    }

    /// <summary>Registers <paramref name="callback"/> for every ApplicationEvent this Application emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ApplicationEvent> callback)
    {
        ApplicationEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ApplicationEvent.FromRaw(Marshal.PtrToStructure<native_application_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_application_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_application_remove_listener(listenerId);
    }

}

