// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const NotificationShortcutPolicy = {
  RequireCreate: 0,
  RequireNoCreate: 1,
  Ignore: 2,
} as const;
export type NotificationShortcutPolicy = (typeof NotificationShortcutPolicy)[keyof typeof NotificationShortcutPolicy];

export const NotificationCloseReason = {
  Unknown: 0,
  UserCanceled: 1,
  TimedOut: 2,
} as const;
export type NotificationCloseReason = (typeof NotificationCloseReason)[keyof typeof NotificationCloseReason];

export type NotificationEvent =
  | { type: "activated"; argument: string | null }
  | { type: "shown"; tag: string | null }
  | { type: "closed"; tag: string | null; reason: NotificationCloseReason }
  | { type: "failed"; tag: string | null; message: string | null };

export class NotificationManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_notification_manager_is_supported();
  }

  static initialize(): boolean {
    return native.native_notification_manager_initialize();
  }

  static initializeForApp(appName: string, shortcutPolicy: NotificationShortcutPolicy): boolean {
    return native.native_notification_manager_initialize_for_app(appName, shortcutPolicy);
  }

  static shutdown(): void {
    native.native_notification_manager_shutdown();
  }

  static show(title: string, message: string, tag: string, buttonLabel: string): boolean {
    return native.native_notification_manager_show(title, message, tag, buttonLabel);
  }

  static showLocal(tag: string, title: string, subtitle: string, message: string, isSilent: boolean, actions: string[]): boolean {
    return native.native_notification_manager_show_local(tag, title, subtitle, message, isSilent, actions);
  }

  static remove(tag: string): boolean {
    return native.native_notification_manager_remove(tag);
  }

  static getLastError(): string {
    return native.native_notification_manager_get_last_error();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: NotificationEvent) => void | Promise<void>): number {
    return native.native_notification_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as NotificationEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_notification_manager_remove_listener(listenerId);
  }
}
