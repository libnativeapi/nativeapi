// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export const AudioRecordFormat = {
  AacM4a: 0,
  WavPcm16: 1,
  OpusOgg: 2,
} as const;
export type AudioRecordFormat = (typeof AudioRecordFormat)[keyof typeof AudioRecordFormat];

export const AudioRecorderState = {
  Idle: 0,
  Recording: 1,
  Paused: 2,
  Stopping: 3,
  Error: 4,
} as const;
export type AudioRecorderState = (typeof AudioRecorderState)[keyof typeof AudioRecorderState];

export interface AudioFileRecordOptions {
  outputPath: string;
  format: AudioRecordFormat;
  sampleRate: number;
  channels: number;
  bitRate: number;
  meterIntervalMs: number;
}

export interface AudioStreamRecordOptions {
  sampleRate: number;
  channels: number;
  frameDurationMs: number;
  meterIntervalMs: number;
}

export type AudioRecorderEvent =
  | { type: "started" }
  | { type: "samples"; pcmBase64: string | null; sampleRate: number; channels: number; frameCount: number }
  | { type: "meter"; peakDecibels: number; rmsDecibels: number }
  | { type: "completed"; filePath: string | null; duration: number }
  | { type: "cancelled" }
  | { type: "failed"; message: string | null };

/** A native AudioRecorder, held through an owned handle. */
export class AudioRecorder extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_audio_recorder_free : undefined);
  }

  static create(): AudioRecorder | null {
    const handle: bigint = native.native_audio_recorder_create();
    return handle ? new AudioRecorder(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_audio_recorder_is_supported();
  }

  static isFormatSupported(format: AudioRecordFormat): boolean {
    return native.native_audio_recorder_is_format_supported(format);
  }

  startToFile(options: AudioFileRecordOptions): boolean {
    return native.native_audio_recorder_start_to_file(this.nativeHandle, options);
  }

  startStream(options: AudioStreamRecordOptions): boolean {
    return native.native_audio_recorder_start_stream(this.nativeHandle, options);
  }

  pause(): boolean {
    return native.native_audio_recorder_pause(this.nativeHandle);
  }

  resume(): boolean {
    return native.native_audio_recorder_resume(this.nativeHandle);
  }

  stop(): boolean {
    return native.native_audio_recorder_stop(this.nativeHandle);
  }

  cancel(): boolean {
    return native.native_audio_recorder_cancel(this.nativeHandle);
  }

  get state(): AudioRecorderState {
    return native.native_audio_recorder_get_state(this.nativeHandle);
  }

  get isActive(): boolean {
    return native.native_audio_recorder_is_active(this.nativeHandle);
  }

  get duration(): number {
    return native.native_audio_recorder_get_duration(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: AudioRecorderEvent) => void | Promise<void>): number {
    return native.native_audio_recorder_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as AudioRecorderEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_audio_recorder_remove_listener(this.nativeHandle, listenerId);
  }
}
