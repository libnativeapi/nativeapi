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

export const NotificationPermissionStatus = {
  NotDetermined: 0,
  Granted: 1,
  Denied: 2,
  PermanentlyDenied: 3,
  Provisional: 4,
  Unsupported: 5,
} as const;
export type NotificationPermissionStatus = (typeof NotificationPermissionStatus)[keyof typeof NotificationPermissionStatus];

export const NotificationImportance = {
  Default: 0,
  Min: 1,
  Low: 2,
  High: 3,
} as const;
export type NotificationImportance = (typeof NotificationImportance)[keyof typeof NotificationImportance];

export interface NotificationPermissionOptions {
  allowAlert: boolean;
  allowSound: boolean;
  allowBadge: boolean;
  allowProvisional: boolean;
}

export interface NotificationPermissionResult {
  status: NotificationPermissionStatus;
}

export interface NotificationChannel {
  id: string;
  name: string;
  description: string;
  importance: NotificationImportance;
  enableSound: boolean;
  enableVibration: boolean;
  showBadge: boolean;
}

export interface NotificationRequest {
  tag: string;
  title: string;
  subtitle: string;
  body: string;
  channelId: string;
  payload: string;
  actions?: string[];
  isSilent: boolean;
  badgeNumber: number;
  delayMs: number;
}

export type NotificationEvent =
  | { type: "activated"; argument: string | null; tag: string | null; actionIndex: number; payload: string | null }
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

  static getPermissionStatusAsync(callback: (arg0: NotificationPermissionResult) => void): void {
    native.native_notification_manager_get_permission_status_async((arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static requestPermissionAsync(options: NotificationPermissionOptions, callback: (arg0: NotificationPermissionResult) => void): void {
    native.native_notification_manager_request_permission_async(options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static registerChannel(channel: NotificationChannel): boolean {
    return native.native_notification_manager_register_channel(channel);
  }

  static postAsync(request: NotificationRequest, callback: (arg0: boolean) => void): void {
    native.native_notification_manager_post_async(request, callback);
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

  static removeAll(): boolean {
    return native.native_notification_manager_remove_all();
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
