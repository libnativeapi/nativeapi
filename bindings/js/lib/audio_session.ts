// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export const AudioSessionCategory = {
  Ambient: 0,
  Playback: 1,
  Record: 2,
  PlayAndRecord: 3,
  VoicePrompt: 4,
} as const;
export type AudioSessionCategory = (typeof AudioSessionCategory)[keyof typeof AudioSessionCategory];

export const AudioRoute = {
  Unknown: 0,
  BuiltInEarpiece: 1,
  BuiltInSpeaker: 2,
  WiredHeadset: 3,
  Bluetooth: 4,
  Usb: 5,
  External: 6,
} as const;
export type AudioRoute = (typeof AudioRoute)[keyof typeof AudioRoute];

export const AudioInterruptionType = {
  Ended: 0,
  Began: 1,
} as const;
export type AudioInterruptionType = (typeof AudioInterruptionType)[keyof typeof AudioInterruptionType];

export const AudioRouteChangeReason = {
  Unknown: 0,
  NewDeviceAvailable: 1,
  OldDeviceUnavailable: 2,
  CategoryChange: 3,
  Override: 4,
} as const;
export type AudioRouteChangeReason = (typeof AudioRouteChangeReason)[keyof typeof AudioRouteChangeReason];

export type AudioSessionEvent =
  | { type: "interrupted"; interruptionType: AudioInterruptionType; shouldResume: boolean }
  | { type: "routeChanged"; reason: AudioRouteChangeReason; currentRoute: AudioRoute };

export class AudioSession {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_audio_session_is_supported();
  }

  static configure(category: AudioSessionCategory, duckOthers: boolean): boolean {
    return native.native_audio_session_configure(category, duckOthers);
  }

  static getCategory(): AudioSessionCategory {
    return native.native_audio_session_get_category();
  }

  static setActive(isActive: boolean): boolean {
    return native.native_audio_session_set_active(isActive);
  }

  static isActive(): boolean {
    return native.native_audio_session_is_active();
  }

  static setSpeakerphoneOn(isSpeakerphoneOn: boolean): boolean {
    return native.native_audio_session_set_speakerphone_on(isSpeakerphoneOn);
  }

  static isSpeakerphoneOn(): boolean {
    return native.native_audio_session_is_speakerphone_on();
  }

  static getCurrentRoute(): AudioRoute {
    return native.native_audio_session_get_current_route();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: AudioSessionEvent) => void | Promise<void>): number {
    return native.native_audio_session_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as AudioSessionEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_audio_session_remove_listener(listenerId);
  }
}
