// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum LocationAccuracy
{
    Reduced = 0,
    HundredMeters = 1,
    TenMeters = 2,
    Best = 3,
    BestForNavigation = 4,
}

public enum LocationStatus
{
    Ok = 0,
    Cancelled = 1,
    PermissionDenied = 2,
    ServiceDisabled = 3,
    Timeout = 4,
    NetworkError = 5,
    Failed = 6,
    Unsupported = 7,
}

public struct LocationOptions
{
    public LocationAccuracy Accuracy;
    public double DistanceFilterMeters;
    public long IntervalMs;
    public long TimeoutMs;
    public bool AllowBackground;

    public LocationOptions(LocationAccuracy accuracy, double distanceFilterMeters, long intervalMs, long timeoutMs, bool allowBackground)
    {
        Accuracy = accuracy;
        DistanceFilterMeters = distanceFilterMeters;
        IntervalMs = intervalMs;
        TimeoutMs = timeoutMs;
        AllowBackground = allowBackground;
    }

    internal static LocationOptions FromRaw(in native_location_options_t raw)
    {
        return new LocationOptions((LocationAccuracy)raw.accuracy, raw.distance_filter_meters, raw.interval_ms, raw.timeout_ms, raw.allow_background != 0);
    }

    internal native_location_options_t ToRaw()
    {
        var raw = new native_location_options_t();
        raw.accuracy = (int)Accuracy;
        raw.distance_filter_meters = DistanceFilterMeters;
        raw.interval_ms = IntervalMs;
        raw.timeout_ms = TimeoutMs;
        raw.allow_background = (byte)(AllowBackground ? 1 : 0);
        return raw;
    }
}

public struct Location
{
    public double Latitude;
    public double Longitude;
    public double Altitude;
    public double HorizontalAccuracy;
    public double VerticalAccuracy;
    public double SpeedMps;
    public double CourseDegrees;
    public long TimestampMs;
    public bool IsMock;

    public Location(double latitude, double longitude, double altitude, double horizontalAccuracy, double verticalAccuracy, double speedMps, double courseDegrees, long timestampMs, bool isMock)
    {
        Latitude = latitude;
        Longitude = longitude;
        Altitude = altitude;
        HorizontalAccuracy = horizontalAccuracy;
        VerticalAccuracy = verticalAccuracy;
        SpeedMps = speedMps;
        CourseDegrees = courseDegrees;
        TimestampMs = timestampMs;
        IsMock = isMock;
    }

    internal static Location FromRaw(in native_location_t raw)
    {
        return new Location(raw.latitude, raw.longitude, raw.altitude, raw.horizontal_accuracy, raw.vertical_accuracy, raw.speed_mps, raw.course_degrees, raw.timestamp_ms, raw.is_mock != 0);
    }

    internal native_location_t ToRaw()
    {
        var raw = new native_location_t();
        raw.latitude = Latitude;
        raw.longitude = Longitude;
        raw.altitude = Altitude;
        raw.horizontal_accuracy = HorizontalAccuracy;
        raw.vertical_accuracy = VerticalAccuracy;
        raw.speed_mps = SpeedMps;
        raw.course_degrees = CourseDegrees;
        raw.timestamp_ms = TimestampMs;
        raw.is_mock = (byte)(IsMock ? 1 : 0);
        return raw;
    }
}

public struct LocationQueryResult
{
    public LocationStatus Status;
    public Location Location;
    public string? ErrorMessage;

    public LocationQueryResult(LocationStatus status, Location location, string? errorMessage)
    {
        Status = status;
        Location = location;
        ErrorMessage = errorMessage;
    }

    internal static LocationQueryResult FromRaw(in native_location_query_result_t raw)
    {
        return new LocationQueryResult((LocationStatus)raw.status, Location.FromRaw(in raw.location), Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_location_query_result_t ToRaw()
    {
        var raw = new native_location_query_result_t();
        raw.status = (int)Status;
        raw.location = Location.ToRaw();
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_location_query_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

/// <summary>One LocationEvent, in its concrete form.</summary>
public abstract record LocationEvent
{
    private LocationEvent() { }

    public sealed record Updated(Location Location) : LocationEvent;
    public sealed record Failed(LocationStatus Status, string? Message) : LocationEvent;

    internal static LocationEvent? FromRaw(in native_location_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Updated(Location.FromRaw(in raw.data.updated.location));
            case 1: return new Failed((LocationStatus)raw.data.failed.status, Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native GeoPlace.</summary>
public sealed partial class GeoPlace : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public GeoPlace(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~GeoPlace() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_geo_place_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_geo_place_free); GC.SuppressFinalize(this); }

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_name(__h)));

    public string? FormattedAddress => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_formatted_address(__h)));

    public string? Country => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_country(__h)));

    public string? CountryCode => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_country_code(__h)));

    public string? AdministrativeArea => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_administrative_area(__h)));

    public string? Locality => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_locality(__h)));

    public string? SubLocality => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_sub_locality(__h)));

    public string? Thoroughfare => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_thoroughfare(__h)));

    public string? PostalCode => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geo_place_get_postal_code(__h)));

    public double Latitude => Interop.WithHandle(this, NativeHandle, __h => Interop.native_geo_place_get_latitude(__h));

    public double Longitude => Interop.WithHandle(this, NativeHandle, __h => Interop.native_geo_place_get_longitude(__h));

}

/// <summary>Owned handle to a native GeocodeSession.</summary>
public sealed partial class GeocodeSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public GeocodeSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~GeocodeSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_geocode_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_geocode_session_free); GC.SuppressFinalize(this); }

    public LocationStatus Status => Interop.WithHandle(this, NativeHandle, __h => (LocationStatus)Interop.native_geocode_session_get_status(__h));

    public string? ErrorMessage => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_geocode_session_get_error_message(__h)));

    public GeoPlace[] Places
    {
        get
        {
            try
            {
                var rawResult = Interop.native_geocode_session_get_places(NativeHandle);
                var count = rawResult.geo_places == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new GeoPlace[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new GeoPlace((ulong)Marshal.ReadInt64(rawResult.geo_places, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_geo_place_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

public sealed partial class LocationManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static LocationManager Shared { get; } = new LocationManager();
    private LocationManager() { }

    public bool IsSupported() => Interop.native_location_manager_is_supported();

    public bool IsGeocodingSupported() => Interop.native_location_manager_is_geocoding_supported();

    public bool IsLocationServiceEnabled() => Interop.native_location_manager_is_location_service_enabled();

    public ulong RequestSingleLocation(LocationOptions options, Action<LocationQueryResult> callback)
    {
        var rawOptions = options.ToRaw();
        LocationManagerRequestSingleLocationCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_location_query_result_t>(arg0); callback(LocationQueryResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        var rawResult = Interop.native_location_manager_request_single_location(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        return rawResult;
    }

    public bool CancelSingleLocation(ulong requestId) => Interop.native_location_manager_cancel_single_location(requestId);

    public bool IsSingleLocationPending(ulong requestId) => Interop.native_location_manager_is_single_location_pending(requestId);

    public bool StartUpdating(LocationOptions options)
    {
        var rawOptions = options.ToRaw();
        var rawResult = Interop.native_location_manager_start_updating(rawOptions);
        return rawResult;
    }

    public void StopUpdating() => Interop.native_location_manager_stop_updating();

    public bool IsUpdating() => Interop.native_location_manager_is_updating();

    public void ReverseGeocode(double latitude, double longitude, string locale, Action<GeocodeSession?> callback)
    {
        LocationManagerReverseGeocodeCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new GeocodeSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_location_manager_reverse_geocode(latitude, longitude, locale, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void GeocodeAddress(string address, string locale, Action<GeocodeSession?> callback)
    {
        LocationManagerGeocodeAddressCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new GeocodeSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_location_manager_geocode_address(address, locale, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    /// <summary>Registers <paramref name="callback"/> for every LocationEvent this LocationManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<LocationEvent> callback)
    {
        LocationEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = LocationEvent.FromRaw(Marshal.PtrToStructure<native_location_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_location_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_location_manager_remove_listener(listenerId);
    }

}

