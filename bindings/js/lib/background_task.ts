// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";

export type BackgroundTaskId = number;

export class BackgroundTaskManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_background_task_manager_is_supported();
  }

  static beginTask(reason: string, onExpiration: () => void): BackgroundTaskId {
    return native.native_background_task_manager_begin_task(reason, onExpiration);
  }

  static endTask(taskId: BackgroundTaskId): boolean {
    return native.native_background_task_manager_end_task(taskId);
  }

  static getRemainingTimeMs(taskId: BackgroundTaskId): number {
    return native.native_background_task_manager_get_remaining_time_ms(taskId);
  }
}
