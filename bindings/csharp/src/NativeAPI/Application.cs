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

public enum ApplicationLifecyclePhase
{
    Active = 0,
    Inactive = 1,
    Background = 2,
}

public enum MemoryPressureLevel
{
    Moderate = 0,
    Low = 1,
    Critical = 2,
}

public struct ApplicationMetadata
{
    public string? Identifier;
    public string? Name;
    public Image? Icon;

    public ApplicationMetadata(string? identifier, string? name, Image? icon)
    {
        Identifier = identifier;
        Name = name;
        Icon = icon;
    }

    internal static ApplicationMetadata FromRaw(in native_application_metadata_t raw)
    {
        return new ApplicationMetadata(Marshal.PtrToStringUTF8(raw.identifier), Marshal.PtrToStringUTF8(raw.name), Interop.RetainOwned(raw.icon, static h => new Image(h)));
    }

    internal native_application_metadata_t ToRaw()
    {
        var raw = new native_application_metadata_t();
        raw.identifier = Marshal.StringToCoTaskMemUTF8(Identifier);
        raw.name = Marshal.StringToCoTaskMemUTF8(Name);
        raw.icon = Icon?.NativeHandle ?? 0;
        return raw;
    }

    internal static void ReleaseRaw(ref native_application_metadata_t raw)
    {
        Marshal.FreeCoTaskMem(raw.identifier);
        raw.identifier = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.name);
        raw.name = IntPtr.Zero;
    }
}

public struct FrontmostApplication
{
    public ulong ProcessId;
    public string? Identifier;
    public string? Name;

    public FrontmostApplication(ulong processId, string? identifier, string? name)
    {
        ProcessId = processId;
        Identifier = identifier;
        Name = name;
    }

    internal static FrontmostApplication FromRaw(in native_frontmost_application_t raw)
    {
        return new FrontmostApplication((ulong)raw.process_id.Value, Marshal.PtrToStringUTF8(raw.identifier), Marshal.PtrToStringUTF8(raw.name));
    }

    internal native_frontmost_application_t ToRaw()
    {
        var raw = new native_frontmost_application_t();
        raw.process_id = new CULong(checked((nuint)ProcessId));
        raw.identifier = Marshal.StringToCoTaskMemUTF8(Identifier);
        raw.name = Marshal.StringToCoTaskMemUTF8(Name);
        return raw;
    }

    internal static void ReleaseRaw(ref native_frontmost_application_t raw)
    {
        Marshal.FreeCoTaskMem(raw.identifier);
        raw.identifier = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.name);
        raw.name = IntPtr.Zero;
    }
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
    public sealed record RunningApplicationLaunched(RunningApplication Application) : ApplicationEvent;
    public sealed record RunningApplicationTerminated(RunningApplication Application) : ApplicationEvent;
    public sealed record LifecyclePhaseChanged(ApplicationLifecyclePhase Phase) : ApplicationEvent;
    public sealed record MemoryWarning(MemoryPressureLevel Level) : ApplicationEvent;
    public sealed record LocaleChanged(string? Locale) : ApplicationEvent;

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
            case 10: return new RunningApplicationLaunched(new RunningApplication(raw.data.running_application_launched.application, ownsHandle: false));
            case 11: return new RunningApplicationTerminated(new RunningApplication(raw.data.running_application_terminated.application, ownsHandle: false));
            case 12: return new LifecyclePhaseChanged((ApplicationLifecyclePhase)raw.data.lifecycle_phase_changed.phase);
            case 13: return new MemoryWarning((MemoryPressureLevel)raw.data.memory_warning.level);
            case 14: return new LocaleChanged(Marshal.PtrToStringUTF8(raw.data.locale_changed.locale));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native RunningApplication.</summary>
public sealed partial class RunningApplication : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public RunningApplication(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~RunningApplication() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_running_application_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_running_application_free); GC.SuppressFinalize(this); }

    public ulong ProcessId => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_running_application_get_process_id(__h).Value);

    public string? Identifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_running_application_get_identifier(__h)));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_running_application_get_name(__h)));

    public Image? Icon => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_running_application_get_icon(__h), static __h => new Image(__h)));

    public bool IsFrontmost => Interop.WithHandle(this, NativeHandle, __h => Interop.native_running_application_is_frontmost(__h));

}

public sealed partial class Application
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static Application Shared { get; } = new Application();
    private Application() { }

    public string? GetEnvironmentValue(string name) => Interop.ConsumeString(Interop.native_application_get_environment_value(name));

    public bool SetIdentifier(string identifier)
    {
        if (identifier is null || identifier.IndexOf('\0') >= 0) return false;
        var rawResult = Interop.native_application_set_identifier(identifier);
        return rawResult;
    }

    public string? GetIdentifier() => Interop.ConsumeString(Interop.native_application_get_identifier());

    public int Run() => Interop.native_application_run();

    public int RunWithWindow(Window? window) => Interop.native_application_run_with_window(window?.NativeHandle ?? 0);

    public void Quit(int exitCode) => Interop.native_application_quit(exitCode);

    public bool IsRunning() => Interop.native_application_is_running();

    public bool IsSingleInstance() => Interop.native_application_is_single_instance();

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

    public bool HasSingleInstanceLock() => Interop.native_application_has_single_instance_lock();

    public void ReleaseSingleInstanceLock() => Interop.native_application_release_single_instance_lock();

    public bool Show() => Interop.native_application_show();

    public bool Hide() => Interop.native_application_hide();

    public bool IsVisible() => Interop.native_application_is_visible();

    public bool SetIcon(string iconPath) => Interop.native_application_set_icon(iconPath);

    public bool SetIconImage(Image? image) => Interop.native_application_set_icon_image(image?.NativeHandle ?? 0);

    public bool ResetIcon() => Interop.native_application_reset_icon();

    public bool SetTerminateAfterLastWindowClosed(bool isEnabled) => Interop.native_application_set_terminate_after_last_window_closed(isEnabled);

    public bool ShouldTerminateAfterLastWindowClosed() => Interop.native_application_should_terminate_after_last_window_closed();

    public bool IsActive() => Interop.native_application_is_active();

    public ApplicationLifecyclePhase GetLifecyclePhase() => (ApplicationLifecyclePhase)Interop.native_application_get_lifecycle_phase();

    public bool Deactivate() => Interop.native_application_deactivate();

    public bool SetDockIconVisible(bool visible) => Interop.native_application_set_dock_icon_visible(visible);

    public bool SetProgressBar(double progress) => Interop.native_application_set_progress_bar(progress);

    public bool SetBadgeLabel(string label) => Interop.native_application_set_badge_label(label);

    public string? GetBadgeLabel() => Interop.ConsumeString(Interop.native_application_get_badge_label());

    public bool SetBrightness(Brightness brightness) => Interop.native_application_set_brightness((int)brightness);

    public Brightness GetSystemBrightness() => (Brightness)Interop.native_application_get_system_brightness();

    public string? GetSystemLocale() => Interop.ConsumeString(Interop.native_application_get_system_locale());

    public string[] GetPreferredLanguages()
    {
        var rawResult = Interop.native_application_get_preferred_languages();
        return Interop.ConsumeStringList(ref rawResult);
    }

    public bool SetMenuBar(Menu? menu) => Interop.native_application_set_menu_bar(menu?.NativeHandle ?? 0);

    public Window? GetPrimaryWindow() => Interop.WrapOwned(Interop.native_application_get_primary_window(), static __h => new Window(__h));

    public void SetPrimaryWindow(Window? window) => Interop.native_application_set_primary_window(window?.NativeHandle ?? 0);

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

    public FrontmostApplication GetFrontmostApplication()
    {
        var rawResult = Interop.native_application_get_frontmost_application();
        var result = FrontmostApplication.FromRaw(in rawResult);
        Interop.native_frontmost_application_free(ref rawResult);
        return result;
    }

    public RunningApplication[] GetRunningApplications()
    {
        var rawResult = Interop.native_application_get_running_applications();
        var count = rawResult.running_applications == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new RunningApplication[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = new RunningApplication((ulong)Marshal.ReadInt64(rawResult.running_applications, i * 8));
        }
        // The handles now belong to `items`; free just the array.
        Interop.native_running_application_list_release(ref rawResult);
        return items;
    }

    public ApplicationMetadata ResolveAppMetadata(string identifierOrPath)
    {
        var rawResult = Interop.native_application_resolve_app_metadata(identifierOrPath);
        var result = ApplicationMetadata.FromRaw(in rawResult);
        Interop.native_application_metadata_free(ref rawResult);
        return result;
    }

    public void SetLogLevel(LogLevel level) => Interop.native_application_set_log_level((int)level);

    public LogLevel GetLogLevel() => (LogLevel)Interop.native_application_get_log_level();

    public bool SetLogFile(string path) => Interop.native_application_set_log_file(path);

    public string? GetLogFile() => Interop.ConsumeString(Interop.native_application_get_log_file());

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

