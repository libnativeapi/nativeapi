// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [NetworkConnectivity].
extension NetworkConnectivityNativeRaw on NetworkConnectivity {
  /// The corresponding raw C enum value.
  c.native_network_connectivity_t get raw =>
      c.native_network_connectivity_t.fromValue(value);
}

/// Raw C enum conversion for [NetworkTransport].
extension NetworkTransportNativeRaw on NetworkTransport {
  /// The corresponding raw C enum value.
  c.native_network_transport_t get raw =>
      c.native_network_transport_t.fromValue(value);
}

/// Raw C enum conversion for [CellularGeneration].
extension CellularGenerationNativeRaw on CellularGeneration {
  /// The corresponding raw C enum value.
  c.native_cellular_generation_t get raw =>
      c.native_cellular_generation_t.fromValue(value);
}

/// Pure POD snapshot of current network state (zero heap ownership across Event C ABI).
class NetworkState {
  /// Creates a [NetworkState] value.
  const NetworkState({
    required this.connectivity,
    required this.primaryTransport,
    required this.cellularGeneration,
    required this.isOnline,
    required this.isMetered,
    required this.isConstrained,
    required this.isVpnActive,
  });

  /// Overall connectivity level reported by the OS.
  final NetworkConnectivity connectivity;

  /// Primary active transport medium.
  final NetworkTransport primaryTransport;

  /// Active cellular generation when on cellular and permitted, otherwise Unknown.
  final CellularGeneration cellularGeneration;

  /// True when the device has an active network route (Local or Validated).
  final bool isOnline;

  /// True on cellular links or personal Wi-Fi hotspots marked metered/expensive by the OS.
  final bool isMetered;

  /// True when OS Low Data Mode (iOS/macOS) or Data Saver (Android) is active.
  final bool isConstrained;

  /// True when a VPN interface is active.
  final bool isVpnActive;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NetworkState &&
          other.connectivity == connectivity &&
          other.primaryTransport == primaryTransport &&
          other.cellularGeneration == cellularGeneration &&
          other.isOnline == isOnline &&
          other.isMetered == isMetered &&
          other.isConstrained == isConstrained &&
          other.isVpnActive == isVpnActive);

  @override
  int get hashCode => Object.hash(
    connectivity,
    primaryTransport,
    cellularGeneration,
    isOnline,
    isMetered,
    isConstrained,
    isVpnActive,
  );

  @override
  String toString() =>
      'NetworkState(connectivity: $connectivity, primaryTransport: $primaryTransport, cellularGeneration: $cellularGeneration, isOnline: $isOnline, isMetered: $isMetered, isConstrained: $isConstrained, isVpnActive: $isVpnActive)';

  /// Reads a [NetworkState] from its native C form.
  factory NetworkState.fromNative(c.native_network_state_t raw) => NetworkState(
    connectivity: NetworkConnectivity.fromValue(raw.connectivityAsInt),
    primaryTransport: NetworkTransport.fromValue(raw.primary_transportAsInt),
    cellularGeneration: CellularGeneration.fromValue(
      raw.cellular_generationAsInt,
    ),
    isOnline: raw.is_online,
    isMetered: raw.is_metered,
    isConstrained: raw.is_constrained,
    isVpnActive: raw.is_vpn_active,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_network_state_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_network_state_t>();
    pointer.ref.connectivityAsInt = connectivity.value;
    pointer.ref.primary_transportAsInt = primaryTransport.value;
    pointer.ref.cellular_generationAsInt = cellularGeneration.value;
    pointer.ref.is_online = isOnline;
    pointer.ref.is_metered = isMetered;
    pointer.ref.is_constrained = isConstrained;
    pointer.ref.is_vpn_active = isVpnActive;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_network_state_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for network monitoring events.
sealed class NetworkEvent {
  /// Creates a [NetworkEvent].
  const NetworkEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static NetworkEvent? fromNative(c.native_network_event_t raw) {
    if (raw.typeAsInt ==
        c.native_network_event_type_t.NATIVE_NETWORK_EVENT_TYPE_CHANGED.value) {
      return NetworkChangedEvent(
        state: NetworkState.fromNative(raw.data.changed.state),
      );
    }
    return null;
  }
}

/// Emitted when the system network connectivity, transport, or cost/saver state changes.
final class NetworkChangedEvent extends NetworkEvent {
  /// Creates a [NetworkChangedEvent].
  const NetworkChangedEvent({required this.state});

  /// Gets the updated network state snapshot.
  final NetworkState state;
}

/// Monitors system network connectivity, transport media, metered/low-data state, and delivers deduplicated change notifications on the platform main thread.
///
/// Queries are non-blocking and return a snapshot of the current OS connectivity state. Native OS callbacks are registered lazily when the first listener is added and unregistered when the last listener is removed. Subscribing does not emit an initial event; only substantive changes to NetworkState emit NetworkChangedEvent.
///
/// ```cpp
/// auto& monitor = NetworkMonitor::GetInstance();
/// if (NetworkMonitor::IsSupported()) {
///   NetworkState state = monitor.GetState();
///   if (state.is_online && !state.is_metered && !state.is_constrained) {
///     // Safe to prefetch large assets.
///   }
///   size_t id = monitor.AddListener<NetworkChangedEvent>([](const NetworkChangedEvent& event) {
///     NetworkState updated = event.GetState();
///     (void)updated;
///   });
///   monitor.RemoveListener(id);
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - Network.framework nw_path_monitor_t (macOS 10.14+); no permissions required; cellular_generation is always Unknown
/// - Windows: ✅ Fully supported - WinRT NetworkInformation (GetInternetConnectionProfile, GetConnectionCost, NetworkStatusChanged)
/// - Linux: ✅ Fully supported - GIO GNetworkMonitor (connectivity, network-metered, network-changed) combined with active network interface inspection
/// - Android: ⚠️ Host initialization & ACCESS_NETWORK_STATE required - ConnectivityManager registerDefaultNetworkCallback + NetworkCapabilities; cellular_generation is populated only when READ_PHONE_STATE is already granted (never requested automatically)
/// - iOS: ✅ Fully supported - Network.framework nw_path_monitor_t + CoreTelephony CTTelephonyNetworkInfo for cellular generation; no permissions required
/// - OpenHarmony: ⚠️ GET_NETWORK_INFO permission required - Pure C NDK OH_NetConn_* (libnet_connection.so); returns Unknown when permission is not declared
/// - WASI: ❌ Not applicable - IsSupported() returns false; GetState() returns default Unknown state
class NetworkMonitor {
  const NetworkMonitor._();

  /// The shared instance backed by the native singleton.
  static const NetworkMonitor instance = NetworkMonitor._();

  /// Checks if network monitoring is supported in the current runtime environment.
  bool isSupported() {
    return c.native_network_monitor_is_supported();
  }

  /// Queries a snapshot of the current system network state.
  ///
  /// Returns: Current network state, or a default state with NetworkConnectivity::Unknown when unsupported or lacking required OS permissions.
  NetworkState getState() {
    final raw = c.native_network_monitor_get_state();
    return NetworkState.fromNative(raw);
  }

  /// Gets all currently active network transports in priority order without duplicates.
  ///
  /// Returns: Active transport list, or an empty vector when offline or unsupported.
  List<NetworkTransport> getActiveTransports() {
    final list = c.native_network_monitor_get_active_transports();
    final items = <NetworkTransport>[];
    if (list.values != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        items.add(NetworkTransport.fromValue(list.values[i]));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_network_transport_list_t>();
    listPointer.ref = list;
    c.native_network_transport_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Checks if the device currently has an active network route (Local or Validated).
  bool isOnline() {
    return c.native_network_monitor_is_online();
  }

  /// Checks if the active network is marked metered/expensive by the OS.
  bool isMetered() {
    return c.native_network_monitor_is_metered();
  }

  /// Checks if OS Low Data Mode or Data Saver is currently constraining traffic.
  bool isConstrained() {
    return c.native_network_monitor_is_constrained();
  }

  /// Registers [callback] for every `NetworkEvent` this `NetworkMonitor` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(NetworkEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : NetworkEvent.fromNative(
                      event.cast<c.native_network_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_network_monitor_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_network_monitor_remove_listener(listenerId);
}
