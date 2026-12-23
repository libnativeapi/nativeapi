// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class DeviceInfo
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static DeviceInfo Shared { get; } = new DeviceInfo();
    private DeviceInfo() { }

    public string? GetName() => Interop.ConsumeString(Interop.native_device_info_get_name());

    public string? GetModel() => Interop.ConsumeString(Interop.native_device_info_get_model());

    public string? GetManufacturer() => Interop.ConsumeString(Interop.native_device_info_get_manufacturer());

    public string? GetOsName() => Interop.ConsumeString(Interop.native_device_info_get_os_name());

    public string? GetOsVersion() => Interop.ConsumeString(Interop.native_device_info_get_os_version());

    public string? GetKernelVersion() => Interop.ConsumeString(Interop.native_device_info_get_kernel_version());

    public string? GetArchitecture() => Interop.ConsumeString(Interop.native_device_info_get_architecture());

}

