// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export const SpeechSynthesizerState = {
  Idle: 0,
  Speaking: 1,
  Paused: 2,
} as const;
export type SpeechSynthesizerState = (typeof SpeechSynthesizerState)[keyof typeof SpeechSynthesizerState];

export interface SpeechSynthesisOptions {
  language: string;
  voiceId: string;
  rate: number;
  pitch: number;
  volume: number;
}

export type SpeechSynthesizerEvent =
  | { type: "stateChanged"; state: SpeechSynthesizerState }
  | { type: "completed" }
  | { type: "cancelled" }
  | { type: "failed"; message: string | null };

/** A native SpeechVoice, held through an owned handle. */
export class SpeechVoice extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_speech_voice_free : undefined);
  }

  get id(): string {
    return native.native_speech_voice_get_id(this.nativeHandle);
  }

  get name(): string {
    return native.native_speech_voice_get_name(this.nativeHandle);
  }

  get language(): string {
    return native.native_speech_voice_get_language(this.nativeHandle);
  }
}

/** A native SpeechSynthesizer, held through an owned handle. */
export class SpeechSynthesizer extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_speech_synthesizer_free : undefined);
  }

  static create(): SpeechSynthesizer | null {
    const handle: bigint = native.native_speech_synthesizer_create();
    return handle ? new SpeechSynthesizer(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_speech_synthesizer_is_supported();
  }

  speak(text: string, options: SpeechSynthesisOptions): boolean {
    return native.native_speech_synthesizer_speak(this.nativeHandle, text, options);
  }

  stop(): boolean {
    return native.native_speech_synthesizer_stop(this.nativeHandle);
  }

  pause(): boolean {
    return native.native_speech_synthesizer_pause(this.nativeHandle);
  }

  resume(): boolean {
    return native.native_speech_synthesizer_resume(this.nativeHandle);
  }

  get isSpeaking(): boolean {
    return native.native_speech_synthesizer_is_speaking(this.nativeHandle);
  }

  get isPaused(): boolean {
    return native.native_speech_synthesizer_is_paused(this.nativeHandle);
  }

  get state(): SpeechSynthesizerState {
    return native.native_speech_synthesizer_get_state(this.nativeHandle);
  }

  get availableVoices(): SpeechVoice[] {
    return (native.native_speech_synthesizer_get_available_voices(this.nativeHandle) as bigint[]).map((handle) => new SpeechVoice(handle));
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: SpeechSynthesizerEvent) => void | Promise<void>): number {
    return native.native_speech_synthesizer_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as SpeechSynthesizerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_speech_synthesizer_remove_listener(this.nativeHandle, listenerId);
  }
}
