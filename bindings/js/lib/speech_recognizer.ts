// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export const SpeechAuthorizationStatus = {
  NotDetermined: 0,
  Authorized: 1,
  Denied: 2,
  Unavailable: 3,
} as const;
export type SpeechAuthorizationStatus = (typeof SpeechAuthorizationStatus)[keyof typeof SpeechAuthorizationStatus];

export const SpeechRecognizerErrorCode = {
  None: 0,
  MicrophonePermissionDenied: 1,
  SpeechPermissionDenied: 2,
  UnsupportedPlatform: 3,
  LanguageUnsupported: 4,
  RecognizerUnavailable: 5,
  AudioInputUnavailable: 6,
  StartFailed: 7,
  Interrupted: 8,
  RecognitionFailed: 9,
} as const;
export type SpeechRecognizerErrorCode = (typeof SpeechRecognizerErrorCode)[keyof typeof SpeechRecognizerErrorCode];

export interface SpeechAuthorizationResult {
  status: SpeechAuthorizationStatus;
}

export interface SpeechRecognitionOptions {
  language: string;
  reportPartialResults: boolean;
  enableAudioLevel: boolean;
}

export type SpeechRecognizerEvent =
  | { type: "speechRecognitionPartial"; transcript: string | null }
  | { type: "speechRecognitionFinal"; transcript: string | null }
  | { type: "speechRecognitionAudioLevel"; level: number }
  | { type: "speechRecognitionInterrupted"; partialTranscript: string | null }
  | { type: "speechRecognitionFailed"; errorCode: SpeechRecognizerErrorCode; errorMessage: string | null; partialTranscript: string | null };

/** A native SpeechRecognizer, held through an owned handle. */
export class SpeechRecognizer extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_speech_recognizer_free : undefined);
  }

  static create(): SpeechRecognizer | null {
    const handle: bigint = native.native_speech_recognizer_create();
    return handle ? new SpeechRecognizer(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_speech_recognizer_is_supported();
  }

  get authorizationStatus(): SpeechAuthorizationStatus {
    return native.native_speech_recognizer_get_authorization_status(this.nativeHandle);
  }

  requestAuthorization(callback: (arg0: SpeechAuthorizationResult) => void): void {
    native.native_speech_recognizer_request_authorization(this.nativeHandle, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  start(options: SpeechRecognitionOptions): boolean {
    return native.native_speech_recognizer_start(this.nativeHandle, options);
  }

  stop(): void {
    native.native_speech_recognizer_stop(this.nativeHandle);
  }

  cancel(): void {
    native.native_speech_recognizer_cancel(this.nativeHandle);
  }

  get isListening(): boolean {
    return native.native_speech_recognizer_is_listening(this.nativeHandle);
  }

  get transcript(): string {
    return native.native_speech_recognizer_get_transcript(this.nativeHandle);
  }

  get audioLevel(): number {
    return native.native_speech_recognizer_get_audio_level(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: SpeechRecognizerEvent) => void | Promise<void>): number {
    return native.native_speech_recognizer_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as SpeechRecognizerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_speech_recognizer_remove_listener(this.nativeHandle, listenerId);
  }
}
