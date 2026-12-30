// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';

/// Raw C enum conversion for [ContactPickStatus].
extension ContactPickStatusNativeRaw on ContactPickStatus {
  /// The corresponding raw C enum value.
  c.native_contact_pick_status_t get raw =>
      c.native_contact_pick_status_t.fromValue(value);
}

/// Immutable user-selected contact entry returned by ContactPicker.
///
/// Data is populated strictly from the contact(s) explicitly chosen by the user in the system picker UI, without requesting global address-book permissions (`READ_CONTACTS`, `NSContactsUsageDescription`, or `ohos.permission.READ_CONTACTS`).
///
/// ```cpp
/// ContactPicker::GetInstance().PickContacts(
///     false, [](std::shared_ptr<ContactPickSession> session) {
///       if (session && session->GetStatus() == ContactPickStatus::Ok) {
///         for (const auto& contact : session->GetContacts()) {
///           auto name = contact->GetDisplayName();
///           auto phones = contact->GetPhoneNumbers();
///         }
///       }
///     });
/// ```
class PickedContact extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  PickedContact.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_picked_contact_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  PickedContact.borrowed(super.nativeHandle) : super.borrowed();

  /// Gets the platform contact identifier, or an empty string if unavailable.
  ///
  /// On iOS/macOS this is `CNContact.identifier`, on Android the lookup key or contact ID, and on OpenHarmony the contact `key`.
  String? get identifier {
    final resultPointer = c.native_picked_contact_get_identifier(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the contact's formatted display name, or an empty string if unavailable.
  String? get displayName {
    final resultPointer = c.native_picked_contact_get_display_name(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the phone numbers associated with the contact, or an empty list if none.
  List<String> get phoneNumbers {
    final list = c.native_picked_contact_get_phone_numbers(nativeHandle);
    return NativeFfi.consumeStringList(list);
  }

  /// Gets the email addresses associated with the contact, or an empty list if none.
  List<String> get emails {
    final list = c.native_picked_contact_get_emails(nativeHandle);
    return NativeFfi.consumeStringList(list);
  }
}

/// Immutable snapshot of a completed system contact picker session.
///
/// Inspect GetStatus() to determine whether the user picked contacts, cancelled the picker, encountered an error, or ran on an unsupported platform.
class ContactPickSession extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ContactPickSession.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_contact_pick_session_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ContactPickSession.borrowed(super.nativeHandle) : super.borrowed();

  /// Gets the completion status of the picker session.
  ContactPickStatus get status {
    final raw = c.native_contact_pick_session_get_status(nativeHandle);
    return ContactPickStatus.fromValue(raw.value);
  }

  /// Gets a diagnostic error message when GetStatus() is Failed or Unsupported, or an empty string otherwise.
  String? get errorMessage {
    final resultPointer = c.native_contact_pick_session_get_error_message(
      nativeHandle,
    );
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Gets the selected contacts when GetStatus() is Ok, or an empty list otherwise.
  List<PickedContact> get contacts {
    final list = c.native_contact_pick_session_get_contacts(nativeHandle);
    final items = <PickedContact>[];
    if (list.picked_contacts != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final handle = list.picked_contacts[i];
        if (handle != 0) items.add(PickedContact.fromHandle(handle));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_picked_contact_list_t>();
    listPointer.ref = list;
    // The handles now belong to `items`; free just the array.
    c.native_picked_contact_list_release(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }
}

/// Zero-permission system contact picker singleton.
///
/// Presents the operating system's out-of-process contact picker so the user can explicitly share one or more contacts with the application without granting broad address-book read permissions.
///
/// ```cpp
/// if (ContactPicker::IsSupported()) {
///   ContactPicker::GetInstance().PickContacts(
///       true, [](std::shared_ptr<ContactPickSession> session) {
///         if (session && session->GetStatus() == ContactPickStatus::Ok) {
///           auto contacts = session->GetContacts();
///         }
///       });
/// }
/// ```
///
/// **Note:** Platform availability:
/// - macOS: ⚠️ `CNContactPicker` popover anchored to the active window (single-contact selection; zero `NSContactsUsageDescription`)
/// - Windows: ❌ Not supported - IsSupported() returns false; callback receives ContactPickStatus::Unsupported
/// - Linux: ❌ Not supported - IsSupported() returns false; callback receives ContactPickStatus::Unsupported
/// - Android: ✅ `Intent.ACTION_PICK` via `ContactsContract.Contacts.CONTENT_URI` with temporary URI grant (zero `READ_CONTACTS`)
/// - iOS: ✅ `CNContactPickerViewController` modal supporting single and multiple selection (zero `NSContactsUsageDescription`)
/// - OpenHarmony: ✅ `@kit.ContactsKit` `contact.selectContacts` modal supporting single and multiple selection (zero `ohos.permission.READ_CONTACTS`)
class ContactPicker {
  const ContactPicker._();

  /// The shared instance backed by the native singleton.
  static const ContactPicker instance = ContactPicker._();

  /// Checks whether system contact picking is supported on the current platform.
  ///
  /// Returns: true when the system picker backend is available, false otherwise.
  bool isSupported() {
    return c.native_contact_picker_is_supported();
  }

  /// Presents the system contact picker asynchronously.
  ///
  /// Only one picker session may be active at a time; overlapping requests complete with ContactPickStatus::Failed. An empty callback is ignored. Completions are delivered on the main/UI thread when main-thread dispatch is available.
  ///
  /// - `allowMultiple`: Whether to allow selecting multiple contacts when supported by the platform picker.
  /// - `callback`: Completion callback receiving the immutable ContactPickSession.
  void pickContacts(
    bool allowMultiple,
    void Function(ContactPickSession?) callback,
  ) {
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Uint64, ffi.Uint64, ffi.Pointer<ffi.Void>)
        >.listener((int arg0, int delivery, ffi.Pointer<ffi.Void> _) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            callback(
              NativeFfi.retainOwned(arg0, ContactPickSession.fromHandle),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_contact_picker_pick_contacts(
      allowMultiple,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
  }
}
