// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Requests native in-app review prompts and opens platform app store listing pages.
///
/// InAppReview provides a zero-permission, cross-platform interface for triggering the operating system's native in-app rating and review flow or navigating directly to the application's store listing page for manual rating or updates.
///
/// Platform implementations:
/// - macOS: StoreKit `SKStoreReviewController` and Mac App Store `itms-apps://` listing URL.
/// - iOS: StoreKit `SKStoreReviewController` (using the active `UIWindowScene` on iOS 14+) and App Store `itms-apps://` listing URL.
/// - Android: Runtime reflection of Google Play In-App Review (`ReviewManagerFactory`) with graceful fallback (`false`) when Play Services/Review is absent; `market://details?id=` intent with HTTPS Google Play web fallback.
/// - OpenHarmony: `@kit.AppGalleryKit` `commentManager.showCommentDialog(uiAbilityContext)` and Huawei AppGallery `store://appgallery.huawei.com/app/detail?id=` listing dispatch.
/// - Windows: `Windows.Services.Store.StoreContext::RequestRateAndReviewAppAsync` and Microsoft Store `ms-windows-store://review/?ProductId=` URI dispatch.
/// - Linux / WASI: Unsupported stub (`IsSupported()` returns `false`, callbacks receive `false`).
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
///
/// if (InAppReview::IsSupported()) {
///   auto& review = InAppReview::GetInstance();
///   review.RequestReview([](bool completed) {
///     if (!completed) {
///       InAppReview::GetInstance().OpenStoreListing("123456789", [](bool opened) {
///         (void)opened;
///       });
///     }
///   });
/// }
/// ```
class InAppReview {
  const InAppReview._();

  /// The shared instance backed by the native singleton.
  static const InAppReview instance = InAppReview._();

  /// Checks whether in-app review or store listing navigation is supported on this platform.
  ///
  /// Returns: true on platforms with a native review/store integration; false on unsupported platforms where all operations invoke their callbacks with false.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - StoreKit review prompt and Mac App Store URL.
  /// - Windows: ✅ Fully supported - StoreContext review prompt (packaged apps) and Microsoft Store URI.
  /// - Linux: ❌ Not applicable - Always returns false.
  /// - Android: ✅ Fully supported - Play In-App Review (when integrated) and store Intent.
  /// - iOS: ✅ Fully supported - StoreKit review prompt and App Store URL.
  /// - OpenHarmony: ✅ Fully supported - AppGalleryKit comment dialog and AppGallery Want.
  bool isSupported() {
    return c.native_in_app_review_is_supported();
  }

  /// Requests the OS in-app review sheet (OS quota rules may silently suppress display).
  ///
  /// Completion indicates that the operating system accepted and finished the review request flow without an invocation error; platforms enforce their own display quotas and may choose not to render a visible prompt.
  ///
  /// - `callback`: Invoked with true if the OS review flow completed without error, or false when unsupported, uninitialized, or rejected by the OS. May be empty.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Invokes `SKStoreReviewController.requestReview` on the main thread.
  /// - Windows: ⚠️ Packaged apps only - Invokes `StoreContext.RequestRateAndReviewAppAsync`; fails with false for unpackaged Win32 apps or elevated processes.
  /// - Linux: ❌ Not applicable - Invokes callback with false.
  /// - Android: ⚠️ Requires Play In-App Review & GMS - Dynamically reflects `ReviewManagerFactory`; invokes callback with false on devices without GMS or when the library is not bundled.
  /// - iOS: ✅ Fully supported - Invokes `SKStoreReviewController.requestReviewInScene:` using the active `UIWindowScene` (iOS 14+) or `requestReview` on older iOS versions.
  /// - OpenHarmony: ✅ Fully supported - Invokes `@kit.AppGalleryKit` `commentManager.showCommentDialog` via the initialized UIAbilityContext.
  void requestReview(void Function(bool) callback) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_in_app_review_request_review(
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }

  /// Opens the app's store listing page for manual rating or updates.
  ///
  /// - `appId`: Numeric Apple App Store ID on iOS/macOS, Microsoft Store ProductId on Windows, or empty string on Android/OpenHarmony to auto-use the current package/bundleName.
  /// - `callback`: Invoked with true if the store listing launch succeeded, or false if the identifier is invalid, unsupported, or the OS failed to open the store URI. May be empty.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Opens `itms-apps://itunes.apple.com/app/id<app_id>?action=write-review`.
  /// - Windows: ✅ Fully supported - Opens `ms-windows-store://review/?ProductId=<app_id>`.
  /// - Linux: ❌ Not applicable - Invokes callback with false.
  /// - Android: ✅ Fully supported - Launches `market://details?id=<package>` with HTTPS Play Store web fallback when no store client is installed.
  /// - iOS: ✅ Fully supported - Opens `itms-apps://itunes.apple.com/app/id<app_id>?action=write-review`.
  /// - OpenHarmony: ✅ Fully supported - Launches Huawei AppGallery via `store://appgallery.huawei.com/app/detail?id=<bundleName>`.
  void openStoreListing(String appId, void Function(bool) callback) {
    final appIdNative = appId.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_in_app_review_open_store_listing(
      appIdNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(appIdNative);
  }
}
