// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum DeviceFormFactor
{
    Unknown = 0,
    Desktop = 1,
    Phone = 2,
    Tablet = 3,
    Foldable = 4,
    Wearable = 5,
    Tv = 6,
}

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

    public int GetOsApiLevel() => Interop.native_device_info_get_os_api_level();

    public DeviceFormFactor GetFormFactor() => (DeviceFormFactor)Interop.native_device_info_get_form_factor();

    public bool IsTouchInputDetectionSupported() => Interop.native_device_info_is_touch_input_detection_supported();

    public bool HasTouchInput() => Interop.native_device_info_has_touch_input();

    public string? GetKernelVersion() => Interop.ConsumeString(Interop.native_device_info_get_kernel_version());

    public string? GetArchitecture() => Interop.ConsumeString(Interop.native_device_info_get_architecture());

}

