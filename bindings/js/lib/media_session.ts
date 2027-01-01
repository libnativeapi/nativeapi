// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";
import { Image } from "./image.ts";

export const MediaPlaybackState = {
  None: 0,
  Stopped: 1,
  Paused: 2,
  Playing: 3,
  Buffering: 4,
} as const;
export type MediaPlaybackState = (typeof MediaPlaybackState)[keyof typeof MediaPlaybackState];

export const MediaRemoteCommand = {
  None: 0,
  Play: 1,
  Pause: 2,
  TogglePlayPause: 3,
  Stop: 4,
  NextTrack: 5,
  PreviousTrack: 6,
  SeekForward: 7,
  SeekBackward: 8,
  SeekTo: 9,
} as const;
export type MediaRemoteCommand = (typeof MediaRemoteCommand)[keyof typeof MediaRemoteCommand];

export interface NowPlayingMetadata {
  title: string;
  artist: string;
  album: string;
  durationSeconds: number;
  elapsedSeconds: number;
  playbackRate: number;
  artwork?: Image | null;
}

export type MediaSessionEvent =
  | { type: "mediaRemoteCommand"; command: MediaRemoteCommand; seekPositionSeconds: number };

export class MediaSession {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_media_session_is_supported();
  }

  static setMetadata(metadata: NowPlayingMetadata): void {
    native.native_media_session_set_metadata(({ ...metadata, artwork: metadata.artwork?.nativeHandle ?? 0n }));
  }

  static setPlaybackState(state: MediaPlaybackState): void {
    native.native_media_session_set_playback_state(state);
  }

  static getPlaybackState(): MediaPlaybackState {
    return native.native_media_session_get_playback_state();
  }

  static setCommandEnabled(command: MediaRemoteCommand, isEnabled: boolean): void {
    native.native_media_session_set_command_enabled(command, isEnabled);
  }

  static isCommandEnabled(command: MediaRemoteCommand): boolean {
    return native.native_media_session_is_command_enabled(command);
  }

  static setActive(isActive: boolean): boolean {
    return native.native_media_session_set_active(isActive);
  }

  static isActive(): boolean {
    return native.native_media_session_is_active();
  }

  static clear(): void {
    native.native_media_session_clear();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: MediaSessionEvent) => void | Promise<void>): number {
    return native.native_media_session_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as MediaSessionEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_media_session_remove_listener(listenerId);
  }
}
