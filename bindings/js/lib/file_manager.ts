// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export type FileWatchId = number;

export const FilePathKind = {
  Unknown: 0,
  File: 1,
  Directory: 2,
} as const;
export type FilePathKind = (typeof FilePathKind)[keyof typeof FilePathKind];

export const FileReadTextStatus = {
  Ok: 0,
  InvalidPath: 1,
  NotFound: 2,
  PermissionDenied: 3,
  TooLarge: 4,
  InvalidUtf8: 5,
  NotAFile: 6,
  IoError: 7,
  Unsupported: 8,
} as const;
export type FileReadTextStatus = (typeof FileReadTextStatus)[keyof typeof FileReadTextStatus];

export interface FileReadTextResult {
  status: FileReadTextStatus;
  content: string;
}

export interface DiskSpace {
  success: boolean;
  totalBytes: number;
  usedBytes: number;
  availableBytes: number;
}

export interface FileImportResult {
  status: FileReadTextStatus;
  localPath: string;
  displayName: string;
  mimeType: string;
  byteSize: number;
}

export type FileWatchEvent =
  | { type: "changed"; watchId: FileWatchId; path: string | null };

export class FileManager {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_file_manager_is_supported();
  }

  static getPathKind(path: string): FilePathKind {
    for (const ch of path) { const cp = ch.codePointAt(0)!; if (cp === 0 || (cp >= 0xd800 && cp <= 0xdfff)) return FilePathKind.Unknown; }
    return native.native_file_manager_get_path_kind(path);
  }

  static isDiskSpaceSupported(): boolean {
    return native.native_file_manager_is_disk_space_supported();
  }

  static getDiskMountPoints(): string[] {
    return native.native_file_manager_get_disk_mount_points();
  }

  static getDiskSpaceForPath(path: string): DiskSpace {
    return native.native_file_manager_get_disk_space_for_path(path);
  }

  static isDirectoryWatchingSupported(): boolean {
    return native.native_file_manager_is_directory_watching_supported();
  }

  static reveal(path: string): boolean {
    return native.native_file_manager_reveal(path);
  }

  static openPath(path: string): boolean {
    return native.native_file_manager_open_path(path);
  }

  static moveToTrash(path: string): boolean {
    return native.native_file_manager_move_to_trash(path);
  }

  static openPathWithApplication(path: string, applicationPath: string): boolean {
    return native.native_file_manager_open_path_with_application(path, applicationPath);
  }

  static watchDirectory(path: string): FileWatchId {
    return native.native_file_manager_watch_directory(path);
  }

  static unwatchDirectory(watchId: FileWatchId): boolean {
    return native.native_file_manager_unwatch_directory(watchId);
  }

  static isWatchingDirectory(watchId: FileWatchId): boolean {
    return native.native_file_manager_is_watching_directory(watchId);
  }

  static readUtf8TextFile(path: string, maxBytes: number): FileReadTextResult {
    return native.native_file_manager_read_utf8_text_file(path, maxBytes);
  }

  static writePrivateUtf8TextFileAtomically(path: string, text: string): boolean {
    return native.native_file_manager_write_private_utf8_text_file_atomically(path, text);
  }

  static getUserConfigDirectory(): string {
    return native.native_file_manager_get_user_config_directory();
  }

  static getUserStateDirectory(): string {
    return native.native_file_manager_get_user_state_directory();
  }

  static getDocumentsDirectory(): string {
    return native.native_file_manager_get_documents_directory();
  }

  static getCacheDirectory(): string {
    return native.native_file_manager_get_cache_directory();
  }

  static getTempDirectory(): string {
    return native.native_file_manager_get_temp_directory();
  }

  static importUriToCacheAsync(uri: string, callback: (arg0: FileImportResult) => void): void {
    native.native_file_manager_import_uri_to_cache_async(uri, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static exportFileToUriAsync(sourcePath: string, destinationUri: string, callback: (arg0: boolean) => void): void {
    native.native_file_manager_export_file_to_uri_async(sourcePath, destinationUri, callback);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: FileWatchEvent) => void | Promise<void>): number {
    return native.native_file_manager_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as FileWatchEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_file_manager_remove_listener(listenerId);
  }
}
