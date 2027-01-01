// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, deliverEvent } from "./runtime.ts";

export const AudioPlayerState = {
  Idle: 0,
  Loading: 1,
  Ready: 2,
  Playing: 3,
  Paused: 4,
  Completed: 5,
  Error: 6,
} as const;
export type AudioPlayerState = (typeof AudioPlayerState)[keyof typeof AudioPlayerState];

export type AudioPlayerEvent =
  | { type: "stateChanged"; state: AudioPlayerState }
  | { type: "completed" }
  | { type: "failed"; message: string | null };

/** A native AudioPlayer, held through an owned handle. */
export class AudioPlayer extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_audio_player_free : undefined);
  }

  static create(): AudioPlayer | null {
    const handle: bigint = native.native_audio_player_create();
    return handle ? new AudioPlayer(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_audio_player_is_supported();
  }

  setSourceFile(filePath: string): boolean {
    return native.native_audio_player_set_source_file(this.nativeHandle, filePath);
  }

  setSourceUrl(url: string): boolean {
    return native.native_audio_player_set_source_url(this.nativeHandle, url);
  }

  play(): boolean {
    return native.native_audio_player_play(this.nativeHandle);
  }

  pause(): boolean {
    return native.native_audio_player_pause(this.nativeHandle);
  }

  stop(): boolean {
    return native.native_audio_player_stop(this.nativeHandle);
  }

  seek(positionSeconds: number): boolean {
    return native.native_audio_player_seek(this.nativeHandle, positionSeconds);
  }

  setVolume(volume: number): void {
    native.native_audio_player_set_volume(this.nativeHandle, volume);
  }

  get volume(): number {
    return native.native_audio_player_get_volume(this.nativeHandle);
  }

  setPlaybackRate(rate: number): boolean {
    return native.native_audio_player_set_playback_rate(this.nativeHandle, rate);
  }

  get playbackRate(): number {
    return native.native_audio_player_get_playback_rate(this.nativeHandle);
  }

  setLooping(isLooping: boolean): void {
    native.native_audio_player_set_looping(this.nativeHandle, isLooping);
  }

  get isLooping(): boolean {
    return native.native_audio_player_is_looping(this.nativeHandle);
  }

  get duration(): number {
    return native.native_audio_player_get_duration(this.nativeHandle);
  }

  get position(): number {
    return native.native_audio_player_get_position(this.nativeHandle);
  }

  get state(): AudioPlayerState {
    return native.native_audio_player_get_state(this.nativeHandle);
  }

  get isPlaying(): boolean {
    return native.native_audio_player_is_playing(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: AudioPlayerEvent) => void | Promise<void>): number {
    return native.native_audio_player_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as AudioPlayerEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_audio_player_remove_listener(this.nativeHandle, listenerId);
  }
}
