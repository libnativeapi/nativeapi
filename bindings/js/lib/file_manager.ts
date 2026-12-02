// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";

export class FileManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_file_manager_is_supported();
  }

  static reveal(path: string): boolean {
    return native.native_file_manager_reveal(path);
  }

  static openPath(path: string): boolean {
    return native.native_file_manager_open_path(path);
  }
}
