// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [Permission].
extension PermissionNativeRaw on Permission {
  /// The corresponding raw C enum value.
  c.native_permission_t get raw => c.native_permission_t.fromValue(value);
}

/// Raw C enum conversion for [PermissionStatus].
extension PermissionStatusNativeRaw on PermissionStatus {
  /// The corresponding raw C enum value.
  c.native_permission_status_t get raw =>
      c.native_permission_status_t.fromValue(value);
}

/// Single entry in a batch permission request passed to RequestMultiple().
class PermissionRequestItem {
  /// Creates a [PermissionRequestItem] value.
  const PermissionRequestItem({required this.permission});

  /// Target permission to request.
  final Permission permission;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionRequestItem && other.permission == permission);

  @override
  int get hashCode => permission.hashCode;

  @override
  String toString() => 'PermissionRequestItem(permission: $permission)';

  /// Reads a [PermissionRequestItem] from its native C form.
  factory PermissionRequestItem.fromNative(
    c.native_permission_request_item_t raw,
  ) => PermissionRequestItem(
    permission: Permission.fromValue(raw.permissionAsInt),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_permission_request_item_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_permission_request_item_t>();
    pointer.ref.permissionAsInt = permission.value;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_permission_request_item_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Outcome of a single asynchronous permission request.
class PermissionResult {
  /// Creates a [PermissionResult] value.
  const PermissionResult({
    required this.permission,
    required this.status,
    required this.errorMessage,
  });

  /// Requested permission.
  final Permission permission;

  /// Resulting authorization status after the request settles.
  final PermissionStatus status;

  /// Optional diagnostic error message; empty when no operational error occurred.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionResult &&
          other.permission == permission &&
          other.status == status &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(permission, status, errorMessage);

  @override
  String toString() =>
      'PermissionResult(permission: $permission, status: $status, errorMessage: $errorMessage)';

  /// Reads a [PermissionResult] from its native C form.
  factory PermissionResult.fromNative(c.native_permission_result_t raw) =>
      PermissionResult(
        permission: Permission.fromValue(raw.permissionAsInt),
        status: PermissionStatus.fromValue(raw.statusAsInt),
        errorMessage: NativeFfi.fromCString(raw.error_message),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_permission_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_permission_result_t>();
    pointer.ref.permissionAsInt = permission.value;
    pointer.ref.statusAsInt = status.value;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_permission_result_t> pointer) {
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Immutable snapshot of a batch permission request (IdTypeTag = 45).
///
/// Preserves the exact order and length of the items supplied to PermissionManager::RequestMultiple().
///
/// ```cpp
/// auto& pm = nativeapi::PermissionManager::GetInstance();
/// pm.RequestMultiple(
///     {{nativeapi::Permission::Camera}, {nativeapi::Permission::Microphone}},
///     [](std::shared_ptr<nativeapi::PermissionBatchResult> batch) {
///       if (batch && batch->IsAllGranted()) {
///         // Both camera and microphone are authorized.
///       }
///     });
/// ```
class PermissionBatchResult extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  PermissionBatchResult.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_permission_batch_result_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  PermissionBatchResult.borrowed(super.nativeHandle) : super.borrowed();

  /// Returns the requested permissions in the original request order.
  List<Permission> get permissions {
    final list = c.native_permission_batch_result_get_permissions(nativeHandle);
    final items = <Permission>[];
    if (list.values != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        items.add(Permission.fromValue(list.values[i]));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_permission_list_t>();
    listPointer.ref = list;
    c.native_permission_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Returns the resolved statuses aligned by index with GetPermissions().
  List<PermissionStatus> get statuses {
    final list = c.native_permission_batch_result_get_statuses(nativeHandle);
    final items = <PermissionStatus>[];
    if (list.values != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        items.add(PermissionStatus.fromValue(list.values[i]));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_permission_status_list_t>();
    listPointer.ref = list;
    c.native_permission_status_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Looks up the resolved status for `permission` in this batch.
  ///
  /// - `permission`: Permission to look up.
  ///
  /// Returns: The resolved status, or PermissionStatus::NotDetermined if absent.
  PermissionStatus getStatusFor(Permission permission) {
    final raw = c.native_permission_batch_result_get_status_for(
      nativeHandle,
      permission.raw,
    );
    return PermissionStatus.fromValue(raw.value);
  }

  /// Checks if every permission in the batch resolved to PermissionStatus::Granted and no batch-level error occurred.
  ///
  /// Returns: true when no error occurred and all items are Granted (including an empty batch); false otherwise.
  bool get isAllGranted {
    return c.native_permission_batch_result_is_all_granted(nativeHandle);
  }

  /// Returns any batch-level diagnostic error message, or empty string if none.
  String? get errorMessage {
    final resultPointer = c.native_permission_batch_result_get_error_message(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }
}

/// Unified cross-platform runtime permission query, async request, and system settings navigation manager.
///
/// Queries and requests OS runtime permissions (Android Runtime Permissions, Apple TCC, OpenHarmony ATManager / NotificationKit, Windows AppCapability) without blocking the UI thread. Every asynchronous callback is delivered once on the main thread via RunOnMainThread().
///
/// ```cpp
/// auto& pm = nativeapi::PermissionManager::GetInstance();
/// if (nativeapi::PermissionManager::IsSupported()) {
///   auto status = pm.GetStatus(nativeapi::Permission::Camera);
///   if (status == nativeapi::PermissionStatus::NotDetermined) {
///     pm.Request(nativeapi::Permission::Camera, [](const nativeapi::PermissionResult& res) {
///       if (res.status == nativeapi::PermissionStatus::PermanentlyDenied) {
///         nativeapi::PermissionManager::GetInstance().OpenAppSettingsAsync([](bool) {});
///       }
///     });
///   }
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AVFoundation, Photos, CoreLocation, UserNotifications, CoreBluetooth, Contacts, EventKit, and System Settings privacy pane
/// - Windows: ⚠️ Partial - WinRT AppCapability for Camera/Microphone/Location and ms-settings:privacy; other desktop capabilities are unrestricted
/// - Linux: ❌ Not supported - Safe stub returning NotDetermined and false
/// - Android: ✅ Fully supported - SDK-aware runtime permission mapping, SharedPreferences rationale/permanent-denial tracking, and App Details Settings intent
/// - iOS: ✅ Fully supported - AVFoundation, Photos (including Limited), CoreLocation, UserNotifications, CoreBluetooth, Contacts, EventKit, CoreMotion, and Info.plist preflight guards
/// - OpenHarmony: ✅ Fully supported - abilityAccessCtrl ATManager, NotificationKit, and API 12+ requestPermissionOnSetting with Settings fallback
class PermissionManager {
  const PermissionManager._();

  /// The shared instance backed by the native singleton.
  static const PermissionManager instance = PermissionManager._();

  /// Checks whether runtime permission management is supported on this platform.
  ///
  /// Returns: true on Android, iOS, macOS, OpenHarmony, and Windows; false on Linux and WASI.
  bool isSupported() {
    return c.native_permission_manager_is_supported();
  }

  /// Checks whether `permission` is supported on the current platform and build.
  ///
  /// - `permission`: Permission domain to query.
  ///
  /// Returns: true if this platform/build handles `permission`; false otherwise.
  bool isPermissionSupported(Permission permission) {
    return c.native_permission_manager_is_permission_supported(permission.raw);
  }

  /// Queries the current authorization status for `permission` without prompting.
  ///
  /// - `permission`: Permission domain to check.
  ///
  /// Returns: Current normalized PermissionStatus.
  PermissionStatus getStatus(Permission permission) {
    final raw = c.native_permission_manager_get_status(permission.raw);
    return PermissionStatus.fromValue(raw.value);
  }

  /// Checks whether the OS recommends showing an in-app rationale before requesting.
  ///
  /// - `permission`: Permission domain to check.
  ///
  /// Returns: true on Android when `shouldShowRequestPermissionRationale()` returns true; false on all other platforms.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ❌ Not applicable - Always returns false
  /// - Windows: ❌ Not applicable - Always returns false
  /// - Linux: ❌ Not applicable - Always returns false
  /// - Android: ✅ Fully supported - Queries Activity.shouldShowRequestPermissionRationale()
  /// - iOS: ❌ Not applicable - Always returns false
  /// - OpenHarmony: ❌ Not applicable - Always returns false
  bool isRationaleRecommended(Permission permission) {
    return c.native_permission_manager_is_rationale_recommended(permission.raw);
  }

  /// Asynchronously requests `permission` from the user without blocking the UI thread.
  ///
  /// The `callback` is always invoked exactly once on the main thread via RunOnMainThread(). On iOS/macOS, missing mandatory Info.plist usage descriptions return PermissionStatus::Restricted instead of crashing.
  ///
  /// - `permission`: Permission domain to request.
  /// - `callback`: Completion callback receiving the resolved PermissionResult.
  void request(
    Permission permission,
    void Function(PermissionResult) callback,
  ) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              PermissionResult.fromNative(
                arg0.cast<c.native_permission_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_permission_manager_request(
      permission.raw,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Asynchronously requests multiple permissions without blocking the UI thread.
  ///
  /// The `callback` is always invoked exactly once on the main thread via RunOnMainThread() with a non-null PermissionBatchResult matching `items` order.
  ///
  /// - `items`: Permissions to request.
  /// - `callback`: Completion callback receiving the immutable PermissionBatchResult.
  void requestMultiple(
    List<PermissionRequestItem> items,
    void Function(PermissionBatchResult?) callback,
  ) {
    final itemsItemPointers = [for (final item in items) item.allocNative()];
    final itemsBuffer = items.isEmpty
        ? ffi.nullptr.cast<c.native_permission_request_item_t>()
        : pkg_ffi.calloc<c.native_permission_request_item_t>(items.length);
    for (var i = 0; i < items.length; i++) {
      itemsBuffer[i] = itemsItemPointers[i].ref;
    }
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              NativeFfi.retainOwned(arg0, PermissionBatchResult.fromHandle),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_permission_manager_request_multiple(
      itemsBuffer,
      items.length,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    for (final itemPointer in itemsItemPointers) {
      PermissionRequestItem.freeNative(itemPointer);
    }
    if (itemsBuffer != ffi.nullptr) {
      pkg_ffi.calloc.free(itemsBuffer);
    }
  }

  /// Opens the OS permission settings sheet (OHOS API 12+ requestPermissionOnSetting) or this application's system settings details page.
  ///
  /// The `callback` is always invoked exactly once on the main thread via RunOnMainThread() with true if navigation succeeded, or false otherwise.
  ///
  /// - `callback`: Completion callback receiving whether settings could be opened.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Opens System Settings Privacy & Security pane
  /// - Windows: ✅ Opens ms-settings:privacy via ShellExecuteW
  /// - Linux: ❌ Not supported - Always reports false
  /// - Android: ✅ Opens Settings.ACTION_APPLICATION_DETAILS_SETTINGS for the current package
  /// - iOS: ✅ Opens UIApplicationOpenSettingsURLString
  /// - OpenHarmony: ✅ Prefers API 12+ requestPermissionOnSetting for denied permissions, falling back to system Settings app info page
  void openAppSettingsAsync(void Function(bool) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_permission_manager_open_app_settings_async(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }
}
