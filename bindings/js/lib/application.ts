// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, runEventLoop, quitEventLoop, deliverEvent } from "./runtime.ts";
import { EventRequest } from "./event_request.ts";
import { Image } from "./image.ts";
import { Menu } from "./menu.ts";
import { Brightness, Window } from "./window.ts";

export const LogLevel = {
  Off: 0,
  Error: 1,
  Warning: 2,
  Info: 3,
  Debug: 4,
  Trace: 5,
} as const;
export type LogLevel = (typeof LogLevel)[keyof typeof LogLevel];

export const SystemShutdownReason = {
  Unknown: 0,
  Shutdown: 1,
  Logoff: 2,
} as const;
export type SystemShutdownReason = (typeof SystemShutdownReason)[keyof typeof SystemShutdownReason];

export const SystemSessionChangeReason = {
  Unknown: 0,
  ConsoleConnect: 1,
  ConsoleDisconnect: 2,
  RemoteConnect: 3,
  RemoteDisconnect: 4,
  SessionLogon: 5,
  SessionLogoff: 6,
  SessionLock: 7,
  SessionUnlock: 8,
  RemoteControl: 9,
} as const;
export type SystemSessionChangeReason = (typeof SystemSessionChangeReason)[keyof typeof SystemSessionChangeReason];

export const ApplicationLifecyclePhase = {
  Active: 0,
  Inactive: 1,
  Background: 2,
} as const;
export type ApplicationLifecyclePhase = (typeof ApplicationLifecyclePhase)[keyof typeof ApplicationLifecyclePhase];

export const MemoryPressureLevel = {
  Moderate: 0,
  Low: 1,
  Critical: 2,
} as const;
export type MemoryPressureLevel = (typeof MemoryPressureLevel)[keyof typeof MemoryPressureLevel];

export interface ApplicationMetadata {
  identifier: string;
  name: string;
  icon?: Image | null;
}

export interface FrontmostApplication {
  processId: number;
  identifier: string;
  name: string;
}

export type ApplicationEvent =
  | { type: "started" }
  | { type: "exiting"; exitCode: number }
  | { type: "activated" }
  | { type: "deactivated" }
  | { type: "quitRequested"; request: EventRequest | null }
  | { type: "systemBrightnessChanged"; brightness: Brightness }
  | { type: "secondInstance"; arguments: string[]; workingDirectory: string | null }
  | { type: "reopened"; hasVisibleWindows: boolean }
  | { type: "systemShutdown"; shutdownReason: SystemShutdownReason }
  | { type: "systemSessionChanged"; sessionChangeReason: SystemSessionChangeReason; sessionId: number }
  | { type: "runningApplicationLaunched"; application: RunningApplication | null }
  | { type: "runningApplicationTerminated"; application: RunningApplication | null }
  | { type: "lifecyclePhaseChanged"; phase: ApplicationLifecyclePhase }
  | { type: "memoryWarning"; level: MemoryPressureLevel }
  | { type: "localeChanged"; locale: string | null };

/** A native RunningApplication, held through an owned handle. */
export class RunningApplication extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_running_application_free : undefined);
  }

  get processId(): number {
    return native.native_running_application_get_process_id(this.nativeHandle);
  }

  get identifier(): string {
    return native.native_running_application_get_identifier(this.nativeHandle);
  }

  get name(): string {
    return native.native_running_application_get_name(this.nativeHandle);
  }

  get icon(): Image | null {
    return wrapHandle(Image, native.native_running_application_get_icon(this.nativeHandle));
  }

  get isFrontmost(): boolean {
    return native.native_running_application_is_frontmost(this.nativeHandle);
  }
}

export class Application {
  private constructor() {}

  static getEnvironmentValue(name: string): string | null {
    return native.native_application_get_environment_value(name);
  }

  static setIdentifier(identifier: string): boolean {
    for (const ch of identifier) { const cp = ch.codePointAt(0)!; if (cp === 0 || (cp >= 0xd800 && cp <= 0xdfff)) return false; }
    return native.native_application_set_identifier(identifier);
  }

  static getIdentifier(): string {
    return native.native_application_get_identifier();
  }

  /**
   * Runs the platform event loop until `quit()`; resolves with the exit code.
   *
   * The loop is pumped from the JS event loop, so timers, promises and I/O
   * keep running. With `window`, it is shown and made the primary window.
   */
  static run(window?: Window): Promise<number> {
    return runEventLoop(window?.nativeHandle ?? 0n);
  }

  /** Requests quit; `run()` resolves with `exitCode` after confirmation accepts. */
  static quit(exitCode = 0): void {
    quitEventLoop(exitCode);
  }

  static isRunning(): boolean {
    return native.native_application_is_running();
  }

  static isSingleInstance(): boolean {
    return native.native_application_is_single_instance();
  }

  static requestSingleInstanceLock(identifier: string, arguments_: string[]): boolean {
    return native.native_application_request_single_instance_lock(identifier, arguments_);
  }

  static hasSingleInstanceLock(): boolean {
    return native.native_application_has_single_instance_lock();
  }

  static releaseSingleInstanceLock(): void {
    native.native_application_release_single_instance_lock();
  }

  static show(): boolean {
    return native.native_application_show();
  }

  static hide(): boolean {
    return native.native_application_hide();
  }

  static isVisible(): boolean {
    return native.native_application_is_visible();
  }

  static setIcon(iconPath: string): boolean {
    return native.native_application_set_icon(iconPath);
  }

  static setIconImage(image: Image | null): boolean {
    return native.native_application_set_icon_image(image?.nativeHandle ?? 0n);
  }

  static resetIcon(): boolean {
    return native.native_application_reset_icon();
  }

  static setTerminateAfterLastWindowClosed(isEnabled: boolean): boolean {
    return native.native_application_set_terminate_after_last_window_closed(isEnabled);
  }

  static shouldTerminateAfterLastWindowClosed(): boolean {
    return native.native_application_should_terminate_after_last_window_closed();
  }

  static isActive(): boolean {
    return native.native_application_is_active();
  }

  static getLifecyclePhase(): ApplicationLifecyclePhase {
    return native.native_application_get_lifecycle_phase();
  }

  static deactivate(): boolean {
    return native.native_application_deactivate();
  }

  static setDockIconVisible(visible: boolean): boolean {
    return native.native_application_set_dock_icon_visible(visible);
  }

  static setProgressBar(progress: number): boolean {
    return native.native_application_set_progress_bar(progress);
  }

  static setBadgeLabel(label: string): boolean {
    return native.native_application_set_badge_label(label);
  }

  static getBadgeLabel(): string {
    return native.native_application_get_badge_label();
  }

  static setBrightness(brightness: Brightness): boolean {
    return native.native_application_set_brightness(brightness);
  }

  static getSystemBrightness(): Brightness {
    return native.native_application_get_system_brightness();
  }

  static getSystemLocale(): string {
    return native.native_application_get_system_locale();
  }

  static getPreferredLanguages(): string[] {
    return native.native_application_get_preferred_languages();
  }

  static setMenuBar(menu: Menu | null): boolean {
    return native.native_application_set_menu_bar(menu?.nativeHandle ?? 0n);
  }

  static getPrimaryWindow(): Window | null {
    return wrapHandle(Window, native.native_application_get_primary_window());
  }

  static setPrimaryWindow(window: Window | null): void {
    native.native_application_set_primary_window(window?.nativeHandle ?? 0n);
  }

  static getAllWindows(): Window[] {
    return (native.native_application_get_all_windows() as bigint[]).map((handle) => new Window(handle));
  }

  static getFrontmostApplication(): FrontmostApplication {
    return native.native_application_get_frontmost_application();
  }

  static getRunningApplications(): RunningApplication[] {
    return (native.native_application_get_running_applications() as bigint[]).map((handle) => new RunningApplication(handle));
  }

  static resolveAppMetadata(identifierOrPath: string): ApplicationMetadata {
    return native.native_application_resolve_app_metadata(identifierOrPath);
  }

  static setLogLevel(level: LogLevel): void {
    native.native_application_set_log_level(level);
  }

  static getLogLevel(): LogLevel {
    return native.native_application_get_log_level();
  }

  static setLogFile(path: string): boolean {
    return native.native_application_set_log_file(path);
  }

  static getLogFile(): string {
    return native.native_application_get_log_file();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: ApplicationEvent) => void | Promise<void>): number {
    return native.native_application_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        if (typeof event.request === "bigint") {
          event.request = event.request ? new EventRequest(event.request, false) : null;
        }
        if (typeof event.application === "bigint") {
          event.application = event.application ? new RunningApplication(event.application, false) : null;
        }
        if (typeof event.application === "bigint") {
          event.application = event.application ? new RunningApplication(event.application, false) : null;
        }
        return event as unknown as ApplicationEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_application_remove_listener(listenerId);
  }
}
