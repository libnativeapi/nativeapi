// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";
import { RunningApplication } from "./application.ts";

export interface AudioCaptureOptions {
  processId: number;
  applicationIdentifier: string;
  excludeOwnAudio: boolean;
  sampleRate: number;
  channelCount: number;
  deliverOnAudioThread: boolean;
}

export type AudioCaptureEvent =
  | { type: "samples"; pcmBase64: string | null }
  | { type: "stopped"; message: string | null };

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

  setPcmCallback(callback: (arg0: Uint8Array) => void): boolean {
    return native.native_audio_capturer_set_pcm_callback(this.nativeHandle, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  clearPcmCallback(): boolean {
    return native.native_audio_capturer_clear_pcm_callback(this.nativeHandle);
  }

  start(processId: number, excludeOwnAudio: boolean): boolean {
    return native.native_audio_capturer_start(this.nativeHandle, processId, excludeOwnAudio);
  }

  startWithOptions(options: AudioCaptureOptions): boolean {
    return native.native_audio_capturer_start_with_options(this.nativeHandle, options);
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

  get sampleRate(): number {
    return native.native_audio_capturer_get_sample_rate(this.nativeHandle);
  }

  get channelCount(): number {
    return native.native_audio_capturer_get_channel_count(this.nativeHandle);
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
