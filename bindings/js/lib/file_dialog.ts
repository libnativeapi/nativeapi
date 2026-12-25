// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject } from "./runtime.ts";
import { DialogModality } from "./dialog.ts";
import { Window } from "./window.ts";

export const FileDialogMode = {
  OpenFile: 0,
  OpenFiles: 1,
  SaveFile: 2,
  SelectFolder: 3,
  SelectFolders: 4,
} as const;
export type FileDialogMode = (typeof FileDialogMode)[keyof typeof FileDialogMode];

export const FileDialogResult = {
  None: 0,
  Accepted: 1,
  Cancelled: 2,
  Failed: 3,
  PermissionDenied: 4,
  Unsupported: 5,
} as const;
export type FileDialogResult = (typeof FileDialogResult)[keyof typeof FileDialogResult];

/** A native FileDialog, held through an owned handle. */
export class FileDialog extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_file_dialog_free : undefined);
  }

  static create(mode: FileDialogMode): FileDialog | null {
    const handle: bigint = native.native_file_dialog_create(mode);
    return handle ? new FileDialog(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_file_dialog_is_supported();
  }

  static isModeSupported(mode: FileDialogMode): boolean {
    return native.native_file_dialog_is_mode_supported(mode);
  }

  setParentWindow(window: Window | null): boolean {
    return native.native_file_dialog_set_parent_window(this.nativeHandle, window?.nativeHandle ?? 0n);
  }

  setFileTypes(extensions: string[]): boolean {
    return native.native_file_dialog_set_file_types(this.nativeHandle, extensions);
  }

  setSuggestedFileName(name: string): boolean {
    return native.native_file_dialog_set_suggested_file_name(this.nativeHandle, name);
  }

  setPrompt(prompt: string): boolean {
    return native.native_file_dialog_set_prompt(this.nativeHandle, prompt);
  }

  get prompt(): string {
    return native.native_file_dialog_get_prompt(this.nativeHandle);
  }

  setMessage(message: string): boolean {
    return native.native_file_dialog_set_message(this.nativeHandle, message);
  }

  get message(): string {
    return native.native_file_dialog_get_message(this.nativeHandle);
  }

  setCanCreateDirectories(canCreateDirectories: boolean): boolean {
    return native.native_file_dialog_set_can_create_directories(this.nativeHandle, canCreateDirectories);
  }

  get canCreateDirectories(): boolean {
    return native.native_file_dialog_get_can_create_directories(this.nativeHandle);
  }

  get modality(): DialogModality {
    return native.native_file_dialog_get_modality(this.nativeHandle);
  }

  setModality(modality: DialogModality): void {
    native.native_file_dialog_set_modality(this.nativeHandle, modality);
  }

  open(): boolean {
    return native.native_file_dialog_open(this.nativeHandle);
  }

  openAsync(callback: (arg0: boolean) => void): void {
    native.native_file_dialog_open_async(this.nativeHandle, callback);
  }

  close(): boolean {
    return native.native_file_dialog_close(this.nativeHandle);
  }

  get result(): FileDialogResult {
    return native.native_file_dialog_get_result(this.nativeHandle);
  }

  get paths(): string[] {
    return native.native_file_dialog_get_paths(this.nativeHandle);
  }

  get selectedFileCount(): number {
    return native.native_file_dialog_get_selected_file_count(this.nativeHandle);
  }

  getSelectedFileName(index: number): string {
    return native.native_file_dialog_get_selected_file_name(this.nativeHandle, index);
  }

  getSelectedFileMimeType(index: number): string {
    return native.native_file_dialog_get_selected_file_mime_type(this.nativeHandle, index);
  }

  getSelectedFileDataBase64(index: number): string {
    return native.native_file_dialog_get_selected_file_data_base64(this.nativeHandle, index);
  }

  getSelectedFileSize(index: number): number {
    return native.native_file_dialog_get_selected_file_size(this.nativeHandle, index);
  }

  copySelectedFileToPathAsync(index: number, destinationPath: string, callback: (arg0: boolean) => void): void {
    native.native_file_dialog_copy_selected_file_to_path_async(this.nativeHandle, index, destinationPath, callback);
  }

  writeSavedFileFromPathAsync(sourcePath: string, callback: (arg0: boolean) => void): void {
    native.native_file_dialog_write_saved_file_from_path_async(this.nativeHandle, sourcePath, callback);
  }

  clearSelectedFiles(): void {
    native.native_file_dialog_clear_selected_files(this.nativeHandle);
  }

  get lastError(): string {
    return native.native_file_dialog_get_last_error(this.nativeHandle);
  }
}
