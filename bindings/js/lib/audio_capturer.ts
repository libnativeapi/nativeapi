// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { Image } from "./image.ts";

export type AudioCaptureEvent =
  | { type: "samples"; pcmBase64: string | null }
  | { type: "stopped"; message: string | null };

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

/** A native AudioCapturer, held through an owned handle. */
export class AudioCapturer extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_audio_capturer_free : undefined);
  }

  static create(): AudioCapturer | null {
    const handle: bigint = native.native_audio_capturer_create();
    return handle ? new AudioCapturer(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_audio_capturer_is_supported();
  }

  static isApplicationCaptureSupported(): boolean {
    return native.native_audio_capturer_is_application_capture_supported();
  }

  static isOwnAudioExclusionSupported(): boolean {
    return native.native_audio_capturer_is_own_audio_exclusion_supported();
  }

  static getRunningApplications(): RunningApplication[] {
    return (native.native_audio_capturer_get_running_applications() as bigint[]).map((handle) => new RunningApplication(handle));
  }

  start(processId: number, excludeOwnAudio: boolean): boolean {
    return native.native_audio_capturer_start(this.nativeHandle, processId, excludeOwnAudio);
  }

  pause(): boolean {
    return native.native_audio_capturer_pause(this.nativeHandle);
  }

  resume(): boolean {
    return native.native_audio_capturer_resume(this.nativeHandle);
  }

  stop(): boolean {
    return native.native_audio_capturer_stop(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_audio_capturer_is_active(this.nativeHandle);
  }

  get isPaused(): boolean {
    return native.native_audio_capturer_is_paused(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: AudioCaptureEvent) => void | Promise<void>): number {
    return native.native_audio_capturer_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as AudioCaptureEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_audio_capturer_remove_listener(this.nativeHandle, listenerId);
  }
}
