// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export const NfcTnfType = {
  Empty: 0,
  WellKnown: 1,
  MimeMedia: 2,
  AbsoluteUri: 3,
  External: 4,
  Unknown: 5,
  Unchanged: 6,
} as const;
export type NfcTnfType = (typeof NfcTnfType)[keyof typeof NfcTnfType];

export const NfcSessionStopReason = {
  UserCancelled: 0,
  Completed: 1,
  Timeout: 2,
  SystemError: 3,
  Unsupported: 4,
} as const;
export type NfcSessionStopReason = (typeof NfcSessionStopReason)[keyof typeof NfcSessionStopReason];

export interface NfcNdefRecord {
  tnf: NfcTnfType;
  typeBase64: string;
  idBase64: string;
  payloadBase64: string;
  decodedTextOrUri: string;
}

export type NfcEvent =
  | { type: "tagDiscovered"; tag: NfcTag | null }
  | { type: "sessionStopped"; reason: NfcSessionStopReason; message: string | null };

/** A native NfcTag, held through an owned handle. */
export class NfcTag extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_nfc_tag_free : undefined);
  }

  get identifierHex(): string {
    return native.native_nfc_tag_get_identifier_hex(this.nativeHandle);
  }

  get isWritable(): boolean {
    return native.native_nfc_tag_is_writable(this.nativeHandle);
  }

  get maxCapacityBytes(): number {
    return native.native_nfc_tag_get_max_capacity_bytes(this.nativeHandle);
  }

  get recordCount(): number {
    return native.native_nfc_tag_get_record_count(this.nativeHandle);
  }

  getRecordAt(index: number): NfcNdefRecord {
    return native.native_nfc_tag_get_record_at(this.nativeHandle, index);
  }

  writeNdef(records: NfcNdefRecord[], callback: (arg0: boolean) => void): void {
    native.native_nfc_tag_write_ndef(this.nativeHandle, records, callback);
  }
}

export class NfcManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_nfc_manager_is_supported();
  }

  static isNdefWriteSupported(): boolean {
    return native.native_nfc_manager_is_ndef_write_supported();
  }

  static isEnabled(): boolean {
    return native.native_nfc_manager_is_enabled();
  }

  static startTagSession(alertMessage: string, invalidateAfterFirstRead: boolean): boolean {
    return native.native_nfc_manager_start_tag_session(alertMessage, invalidateAfterFirstRead);
  }

  static setSessionAlertMessage(alertMessage: string): void {
    native.native_nfc_manager_set_session_alert_message(alertMessage);
  }

  static stopTagSession(): void {
    native.native_nfc_manager_stop_tag_session();
  }

  static isSessionActive(): boolean {
    return native.native_nfc_manager_is_session_active();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: NfcEvent) => void | Promise<void>): number {
    return native.native_nfc_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        if (typeof event.tag === "bigint") {
          event.tag = event.tag ? new NfcTag(event.tag, false) : null;
        }
        return event as unknown as NfcEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_nfc_manager_remove_listener(listenerId);
  }
}
