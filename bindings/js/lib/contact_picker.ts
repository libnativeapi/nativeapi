// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";

export const ContactPickStatus = {
  Ok: 0,
  Cancelled: 1,
  Failed: 2,
  Unsupported: 3,
} as const;
export type ContactPickStatus = (typeof ContactPickStatus)[keyof typeof ContactPickStatus];

/** A native PickedContact, held through an owned handle. */
export class PickedContact extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_picked_contact_free : undefined);
  }

  get identifier(): string {
    return native.native_picked_contact_get_identifier(this.nativeHandle);
  }

  get displayName(): string {
    return native.native_picked_contact_get_display_name(this.nativeHandle);
  }

  get phoneNumbers(): string[] {
    return native.native_picked_contact_get_phone_numbers(this.nativeHandle);
  }

  get emails(): string[] {
    return native.native_picked_contact_get_emails(this.nativeHandle);
  }
}

/** A native ContactPickSession, held through an owned handle. */
export class ContactPickSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_contact_pick_session_free : undefined);
  }

  get status(): ContactPickStatus {
    return native.native_contact_pick_session_get_status(this.nativeHandle);
  }

  get errorMessage(): string {
    return native.native_contact_pick_session_get_error_message(this.nativeHandle);
  }

  get contacts(): PickedContact[] {
    return (native.native_contact_pick_session_get_contacts(this.nativeHandle) as bigint[]).map((handle) => new PickedContact(handle));
  }
}

export class ContactPicker {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_contact_picker_is_supported();
  }

  static pickContacts(allowMultiple: boolean, callback: (arg0: ContactPickSession | null) => void): void {
    native.native_contact_picker_pick_contacts(allowMultiple, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(ContactPickSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }
}
