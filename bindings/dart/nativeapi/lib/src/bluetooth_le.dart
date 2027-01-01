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

/// Raw C enum conversion for [BleAdapterState].
extension BleAdapterStateNativeRaw on BleAdapterState {
  /// The corresponding raw C enum value.
  c.native_ble_adapter_state_t get raw =>
      c.native_ble_adapter_state_t.fromValue(value);
}

/// Raw C enum conversion for [BleConnectionState].
extension BleConnectionStateNativeRaw on BleConnectionState {
  /// The corresponding raw C enum value.
  c.native_ble_connection_state_t get raw =>
      c.native_ble_connection_state_t.fromValue(value);
}

/// Base class for events emitted by a BlePeripheral.
sealed class BlePeripheralEvent {
  /// Creates a [BlePeripheralEvent].
  const BlePeripheralEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static BlePeripheralEvent? fromNative(c.native_ble_peripheral_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_ble_peripheral_event_type_t
            .NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CONNECTION_STATE_CHANGED
            .value) {
      return BleConnectionStateChangedEvent(
        state: BleConnectionState.fromValue(
          raw.data.ble_connection_state_changed.stateAsInt,
        ),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_ble_peripheral_event_type_t
            .NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CHARACTERISTIC_CHANGED
            .value) {
      return BleCharacteristicChangedEvent(
        serviceUuid: NativeFfi.fromCString(
          raw.data.ble_characteristic_changed.service_uuid,
        ),
        characteristicUuid: NativeFfi.fromCString(
          raw.data.ble_characteristic_changed.characteristic_uuid,
        ),
        valueBase64: NativeFfi.fromCString(
          raw.data.ble_characteristic_changed.value_base64,
        ),
      );
    }
    return null;
  }
}

/// Emitted when a BlePeripheral's GATT connection state changes.
final class BleConnectionStateChangedEvent extends BlePeripheralEvent {
  /// Creates a [BleConnectionStateChangedEvent].
  const BleConnectionStateChangedEvent({required this.state});

  /// Returns the new GATT connection state.
  final BleConnectionState state;
}

/// Emitted when a subscribed GATT characteristic sends a notification or indication.
final class BleCharacteristicChangedEvent extends BlePeripheralEvent {
  /// Creates a [BleCharacteristicChangedEvent].
  const BleCharacteristicChangedEvent({
    required this.serviceUuid,
    required this.characteristicUuid,
    required this.valueBase64,
  });

  /// Returns the canonical lowercase 128-bit UUID of the owning GATT service.
  final String? serviceUuid;

  /// Returns the canonical lowercase 128-bit UUID of the changed characteristic.
  final String? characteristicUuid;

  /// Returns the characteristic payload encoded as standard Base64.
  final String? valueBase64;
}

/// Base class for events emitted by BleCentralManager.
sealed class BleEvent {
  /// Creates a [BleEvent].
  const BleEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static BleEvent? fromNative(c.native_ble_event_t raw) {
    if (raw.typeAsInt ==
        c.native_ble_event_type_t.NATIVE_BLE_EVENT_TYPE_STATE_CHANGED.value) {
      return BleStateChangedEvent(
        state: BleAdapterState.fromValue(raw.data.state_changed.stateAsInt),
      );
    }
    if (raw.typeAsInt ==
        c
            .native_ble_event_type_t
            .NATIVE_BLE_EVENT_TYPE_PERIPHERAL_DISCOVERED
            .value) {
      return BlePeripheralDiscoveredEvent(
        peripheral: BlePeripheral.borrowed(
          raw.data.peripheral_discovered.peripheral,
        ),
        rssi: raw.data.peripheral_discovered.rssi,
        serviceUuids: NativeFfi.readStringList(
          raw.data.peripheral_discovered.service_uuids,
        ),
      );
    }
    return null;
  }
}

/// Emitted when the local Bluetooth LE adapter state changes.
final class BleStateChangedEvent extends BleEvent {
  /// Creates a [BleStateChangedEvent].
  const BleStateChangedEvent({required this.state});

  /// Returns the updated local adapter state.
  final BleAdapterState state;
}

/// Emitted when a BLE peripheral advertisement is observed during scanning.
final class BlePeripheralDiscoveredEvent extends BleEvent {
  /// Creates a [BlePeripheralDiscoveredEvent].
  const BlePeripheralDiscoveredEvent({
    required this.peripheral,
    required this.rssi,
    required this.serviceUuids,
  });

  /// Returns the discovered peripheral handle.
  final BlePeripheral peripheral;

  /// Returns the advertisement RSSI in dBm.
  final int rssi;

  /// Returns the normalized lowercase 128-bit advertised service UUIDs.
  final List<String> serviceUuids;
}

/// Remote BLE GATT peripheral handle (IdTypeTag = 58).
///
/// Obtained from BlePeripheralDiscoveredEvent or BleCentralManager::GetPeripheral(). Supports asynchronous GATT connection, service/characteristic discovery, Base64 characteristic reads/writes, and CCCD notification/indication subscriptions.
///
/// All UUIDs returned by discovery or events are normalized to canonical lowercase 128-bit UUID strings (for example, `"0000180d-0000-1000-8000-00805f9b34fb"`). Input UUIDs accept 16-bit (`"180D"`), 32-bit, or 128-bit forms in any case.
///
/// ```cpp
/// auto& central = nativeapi::BleCentralManager::GetInstance();
/// central.AddListener<nativeapi::BlePeripheralDiscoveredEvent>(
///     [](const nativeapi::BlePeripheralDiscoveredEvent& event) {
///       auto peripheral = event.GetPeripheral();
///       if (!peripheral) return;
///       peripheral->Connect([peripheral](bool ok) {
///         if (ok) {
///           peripheral->DiscoverServices([](bool discovered,
///                                           const std::vector<std::string>& uuids) {
///             (void)discovered;
///             (void)uuids;
///           });
///         }
///       });
///     });
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - CoreBluetooth CBPeripheral GATT client
/// - Windows: ✅ Fully supported - WinRT BluetoothLEDevice and GattDeviceService
/// - Linux: ✅ Fully supported - BlueZ org.bluez D-Bus GATT client API
/// - Android: ✅ Fully supported - BluetoothGatt with per-device FIFO command serialization and automatic MTU negotiation
/// - iOS: ✅ Fully supported - CoreBluetooth CBPeripheral GATT client
/// - OpenHarmony: ✅ Fully supported - @ohos.bluetooth.ble GattClientDevice
class BlePeripheral extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  BlePeripheral.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_ble_peripheral_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  BlePeripheral.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the platform-stable identifier for this peripheral.
  ///
  /// On Apple platforms this is the CBPeripheral UUID string; on Android, OpenHarmony, Windows, and Linux this is the Bluetooth device address.
  String? get identifier {
    final resultPointer = c.native_ble_peripheral_get_identifier(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the advertised or GAP device name, or empty string if unavailable.
  String? get name {
    final resultPointer = c.native_ble_peripheral_get_name(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the most recently observed RSSI in dBm, or 0 if unknown.
  int get rssi {
    return c.native_ble_peripheral_get_rssi(nativeHandle);
  }

  /// Returns the current GATT connection state of this peripheral.
  BleConnectionState get connectionState {
    final raw = c.native_ble_peripheral_get_connection_state(nativeHandle);
    return BleConnectionState.fromValue(raw.value);
  }

  /// Returns the negotiated ATT MTU in bytes (default 23 before negotiation).
  int get mtu {
    return c.native_ble_peripheral_get_mtu(nativeHandle);
  }

  /// Asynchronously opens a GATT connection to this peripheral.
  ///
  /// - `callback`: Invoked once on the main thread with true on success or false on failure.
  void connect(void Function(bool) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_ble_peripheral_connect(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Closes the active GATT connection and fails any queued GATT operations.
  void disconnect() {
    c.native_ble_peripheral_disconnect(nativeHandle);
  }

  /// Asynchronously discovers primary GATT services on the connected peripheral.
  ///
  /// - `callback`: Invoked once on the main thread with `(success, service_uuids)`.
  void discoverServices(void Function(bool, List<String>) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              NativeFfi.readStringList(arg1.cast<c.native_string_list_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_ble_peripheral_discover_services(
      nativeHandle,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Asynchronously discovers characteristics belonging to `service_uuid`.
  ///
  /// - `serviceUuid`: Target GATT service UUID (16-bit, 32-bit, or 128-bit).
  /// - `callback`: Invoked once on the main thread with `(success, characteristic_uuids)`.
  void discoverCharacteristics(
    String serviceUuid,
    void Function(bool, List<String>) callback,
  ) {
    final serviceUuidNative = serviceUuid.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Void> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg1 == ffi.nullptr) return;
            callback(
              arg0,
              NativeFfi.readStringList(arg1.cast<c.native_string_list_t>().ref),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_ble_peripheral_discover_characteristics(
      nativeHandle,
      serviceUuidNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(serviceUuidNative);
  }

  /// Asynchronously reads a GATT characteristic value encoded as Base64.
  ///
  /// - `serviceUuid`: Owning GATT service UUID.
  /// - `characteristicUuid`: Target GATT characteristic UUID.
  /// - `callback`: Invoked once on the main thread with `(success, value_base64)`.
  void readCharacteristicBase64(
    String serviceUuid,
    String characteristicUuid,
    void Function(bool, String?) callback,
  ) {
    final serviceUuidNative = serviceUuid.toNativeUtf8().cast<ffi.Char>();
    final characteristicUuidNative = characteristicUuid
        .toNativeUtf8()
        .cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Bool,
            ffi.Pointer<ffi.Char>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          bool arg0,
          ffi.Pointer<ffi.Char> arg1,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(arg0, NativeFfi.fromCString(arg1));
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_ble_peripheral_read_characteristic_base64(
      nativeHandle,
      serviceUuidNative,
      characteristicUuidNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(serviceUuidNative);
    pkg_ffi.calloc.free(characteristicUuidNative);
  }

  /// Asynchronously writes a Base64-encoded payload to a GATT characteristic.
  ///
  /// - `serviceUuid`: Owning GATT service UUID.
  /// - `characteristicUuid`: Target GATT characteristic UUID.
  /// - `valueBase64`: Standard RFC 4648 Base64 payload to decode and transmit.
  /// - `withResponse`: true for Write Request (with response); false for Write Command (without response).
  /// - `callback`: Invoked once on the main thread with true if the write succeeded, false otherwise.
  void writeCharacteristicBase64(
    String serviceUuid,
    String characteristicUuid,
    String valueBase64,
    bool withResponse,
    void Function(bool) callback,
  ) {
    final serviceUuidNative = serviceUuid.toNativeUtf8().cast<ffi.Char>();
    final characteristicUuidNative = characteristicUuid
        .toNativeUtf8()
        .cast<ffi.Char>();
    final valueBase64Native = valueBase64.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_ble_peripheral_write_characteristic_base64(
      nativeHandle,
      serviceUuidNative,
      characteristicUuidNative,
      valueBase64Native,
      withResponse,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(serviceUuidNative);
    pkg_ffi.calloc.free(characteristicUuidNative);
    pkg_ffi.calloc.free(valueBase64Native);
  }

  /// Enables or disables notifications/indications on a GATT characteristic.
  ///
  /// When enabled, incoming notifications are delivered as BleCharacteristicChangedEvent on this peripheral.
  ///
  /// - `serviceUuid`: Owning GATT service UUID.
  /// - `characteristicUuid`: Target GATT characteristic UUID.
  /// - `enabled`: true to subscribe (CCCD enable), false to unsubscribe.
  /// - `callback`: Invoked once on the main thread with true if subscription updated, false otherwise.
  void setCharacteristicNotification(
    String serviceUuid,
    String characteristicUuid,
    bool enabled,
    void Function(bool) callback,
  ) {
    final serviceUuidNative = serviceUuid.toNativeUtf8().cast<ffi.Char>();
    final characteristicUuidNative = characteristicUuid
        .toNativeUtf8()
        .cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_ble_peripheral_set_characteristic_notification(
      nativeHandle,
      serviceUuidNative,
      characteristicUuidNative,
      enabled,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(serviceUuidNative);
    pkg_ffi.calloc.free(characteristicUuidNative);
  }

  /// Asynchronous [Future]-based version of [discoverServices].
  ///
  /// Asynchronously discovers primary GATT services on the connected peripheral.
  Future<List<String>> discoverServicesAsync() {
    final completer = Completer<List<String>>();
    discoverServices((success, value) {
      if (success) {
        completer.complete(value);
      } else {
        completer.completeError(StateError('Clipboard operation failed'));
      }
    });
    return completer.future;
  }

  /// Registers [callback] for every `BlePeripheralEvent` this `BlePeripheral` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(BlePeripheralEvent) callback) {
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
                  : BlePeripheralEvent.fromNative(
                      event.cast<c.native_ble_peripheral_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_ble_peripheral_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_ble_peripheral_remove_listener(nativeHandle, listenerId);
}

/// Process-wide Bluetooth LE Central manager for adapter monitoring and scanning.
///
/// Wraps the native BLE central stack on each platform (CoreBluetooth on Apple, BluetoothLeScanner on Android, @ohos.bluetooth.ble on OpenHarmony, WinRT BluetoothLEAdvertisementWatcher on Windows, and BlueZ D-Bus on Linux).
///
/// ```cpp
/// auto& ble = nativeapi::BleCentralManager::GetInstance();
/// if (nativeapi::BleCentralManager::IsSupported() &&
///     ble.GetState() == nativeapi::BleAdapterState::PoweredOn) {
///   ble.StartScan({"180D"});
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - CoreBluetooth CBCentralManager (requires NSBluetoothAlwaysUsageDescription in app bundles)
/// - Windows: ✅ Fully supported - WinRT BluetoothLEAdvertisementWatcher and BluetoothAdapter
/// - Linux: ✅ Fully supported - BlueZ org.bluez.Adapter1 over system D-Bus
/// - Android: ✅ Fully supported - BluetoothLeScanner (API 31+ BLUETOOTH_SCAN/BLUETOOTH_CONNECT; API &lt;31 ACCESS_FINE_LOCATION)
/// - iOS: ✅ Fully supported - CoreBluetooth CBCentralManager (requires NSBluetoothAlwaysUsageDescription in Info.plist)
/// - OpenHarmony: ✅ Fully supported - @ohos.bluetooth.access and @ohos.bluetooth.ble (requires ohos.permission.ACCESS_BLUETOOTH)
class BleCentralManager {
  const BleCentralManager._();

  /// The shared instance backed by the native singleton.
  static const BleCentralManager instance = BleCentralManager._();

  /// Checks whether Bluetooth LE Central support is available on this platform.
  ///
  /// Returns: true on macOS, iOS, Android, OpenHarmony, Windows, and Linux; false on WASI.
  bool isSupported() {
    return c.native_ble_central_manager_is_supported();
  }

  /// Returns the current local Bluetooth LE adapter state.
  BleAdapterState getState() {
    final raw = c.native_ble_central_manager_get_state();
    return BleAdapterState.fromValue(raw.value);
  }

  /// Starts scanning for nearby BLE peripherals.
  ///
  /// - `serviceUuids`: Optional list of GATT service UUIDs to filter advertisements. Empty scans for all peripherals.
  ///
  /// Returns: true if scanning started (or was queued while adapter initializes); false if BLE is unsupported, unauthorized, powered off, or scan failed to start.
  bool startScan(List<String> serviceUuids) {
    final serviceUuidsItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      serviceUuids.length,
    );
    for (var i = 0; i < serviceUuids.length; i++) {
      serviceUuidsItems[i] = serviceUuids[i].toNativeUtf8().cast<ffi.Char>();
    }
    final serviceUuidsList = pkg_ffi.calloc<c.native_string_list_t>();
    serviceUuidsList.ref.items = serviceUuidsItems;
    serviceUuidsList.ref.count = serviceUuids.length;
    final result = c.native_ble_central_manager_start_scan(
      serviceUuidsList.ref,
    );
    for (var i = 0; i < serviceUuids.length; i++) {
      pkg_ffi.calloc.free(serviceUuidsItems[i]);
    }
    pkg_ffi.calloc.free(serviceUuidsItems);
    pkg_ffi.calloc.free(serviceUuidsList);
    return result;
  }

  /// Stops an active BLE peripheral scan.
  void stopScan() {
    c.native_ble_central_manager_stop_scan();
  }

  /// Checks if a BLE peripheral scan is currently active.
  bool isScanning() {
    return c.native_ble_central_manager_is_scanning();
  }

  /// Looks up a known or platform-cached peripheral by identifier.
  ///
  /// - `identifier`: Peripheral identifier (UUID on Apple; MAC address on Android/OHOS/Windows/Linux).
  ///
  /// Returns: Shared handle to the peripheral, or nullptr if not found.
  BlePeripheral? getPeripheral(String identifier) {
    final identifierNative = identifier.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_ble_central_manager_get_peripheral(
      identifierNative,
    );
    pkg_ffi.calloc.free(identifierNative);
    if (handle == 0) return null;
    return BlePeripheral.fromHandle(handle);
  }

  /// Returns all currently connected BLE peripherals tracked by this manager.
  List<BlePeripheral> getConnectedPeripherals() {
    final list = c.native_ble_central_manager_get_connected_peripherals();
    final items = <BlePeripheral>[];
    if (list.ble_peripherals != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.ble_peripherals[i];
        if (handle != 0) items.add(BlePeripheral.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_ble_peripheral_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_ble_peripheral_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Registers [callback] for every `BleEvent` this `BleCentralManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(BleEvent) callback) {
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
                  : BleEvent.fromNative(event.cast<c.native_ble_event_t>().ref),
              callback,
            ),
          );
        });
    return c.native_ble_central_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_ble_central_manager_remove_listener(listenerId);
}
