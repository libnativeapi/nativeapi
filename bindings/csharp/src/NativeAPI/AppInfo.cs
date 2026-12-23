// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class AppInfo
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static AppInfo Shared { get; } = new AppInfo();
    private AppInfo() { }

    public string? GetName() => Interop.ConsumeString(Interop.native_app_info_get_name());

    public string? GetIdentifier() => Interop.ConsumeString(Interop.native_app_info_get_identifier());

    public string? GetVersion() => Interop.ConsumeString(Interop.native_app_info_get_version());

    public string? GetBuildNumber() => Interop.ConsumeString(Interop.native_app_info_get_build_number());

}

