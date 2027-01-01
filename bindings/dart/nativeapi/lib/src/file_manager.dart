// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [FilePathKind].
extension FilePathKindNativeRaw on FilePathKind {
  /// The corresponding raw C enum value.
  c.native_file_path_kind_t get raw =>
      c.native_file_path_kind_t.fromValue(value);
}

/// Raw C enum conversion for [FileReadTextStatus].
extension FileReadTextStatusNativeRaw on FileReadTextStatus {
  /// The corresponding raw C enum value.
  c.native_file_read_text_status_t get raw =>
      c.native_file_read_text_status_t.fromValue(value);
}

/// Result of reading a small UTF-8 text file via FileManager::ReadUtf8TextFile().
class FileReadTextResult {
  /// Creates a [FileReadTextResult] value.
  const FileReadTextResult({required this.status, required this.content});

  /// Outcome of the read operation.
  final FileReadTextStatus status;

  /// UTF-8 file contents when status is Ok; empty otherwise.
  final String? content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileReadTextResult &&
          other.status == status &&
          other.content == content);

  @override
  int get hashCode => Object.hash(status, content);

  @override
  String toString() => 'FileReadTextResult(status: $status, content: $content)';

  /// Reads a [FileReadTextResult] from its native C form.
  factory FileReadTextResult.fromNative(c.native_file_read_text_result_t raw) =>
      FileReadTextResult(
        status: FileReadTextStatus.fromValue(raw.statusAsInt),
        content: NativeFfi.fromCString(raw.content),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_file_read_text_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_file_read_text_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.content = content == null
        ? ffi.nullptr
        : content!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_file_read_text_result_t> pointer,
  ) {
    if (pointer.ref.content != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.content);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// A snapshot of filesystem space in bytes.
///
/// Reserved blocks may make available_bytes smaller than total_bytes minus used_bytes. Volumes can share a storage pool, so do not sum their sizes.
class DiskSpace {
  /// Creates a [DiskSpace] value.
  const DiskSpace({
    required this.success,
    required this.totalBytes,
    required this.usedBytes,
    required this.availableBytes,
  });

  /// False if the query failed or is unsupported. All counts are then zero.
  final bool success;

  /// Capacity reported by the filesystem, subject to user quotas on Windows.
  final int totalBytes;

  /// Allocated bytes, excluding free blocks reserved by the filesystem.
  final int usedBytes;

  /// Free bytes available to the caller. This does not imply write permission.
  final int availableBytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiskSpace &&
          other.success == success &&
          other.totalBytes == totalBytes &&
          other.usedBytes == usedBytes &&
          other.availableBytes == availableBytes);

  @override
  int get hashCode =>
      Object.hash(success, totalBytes, usedBytes, availableBytes);

  @override
  String toString() =>
      'DiskSpace(success: $success, totalBytes: $totalBytes, usedBytes: $usedBytes, availableBytes: $availableBytes)';

  /// Reads a [DiskSpace] from its native C form.
  factory DiskSpace.fromNative(c.native_disk_space_t raw) => DiskSpace(
    success: raw.success,
    totalBytes: raw.total_bytes,
    usedBytes: raw.used_bytes,
    availableBytes: raw.available_bytes,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_disk_space_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_disk_space_t>();
    pointer.ref.success = success;
    pointer.ref.total_bytes = totalBytes;
    pointer.ref.used_bytes = usedBytes;
    pointer.ref.available_bytes = availableBytes;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_disk_space_t> pointer) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Result of importing a file or virtual URI into the app cache directory.
class FileImportResult {
  /// Creates a [FileImportResult] value.
  const FileImportResult({
    required this.status,
    required this.localPath,
    required this.displayName,
    required this.mimeType,
    required this.byteSize,
  });

  /// Outcome of the import operation.
  final FileReadTextStatus status;

  /// Local readable file path inside the cache directory when status is Ok; empty otherwise.
  final String? localPath;

  /// Display file name reported by the OS or derived from the source path or URI.
  final String? displayName;

  /// MIME type reported by the OS or inferred from the file extension, if available.
  final String? mimeType;

  /// Byte size of the imported file, or -1 if unknown or failed.
  final int byteSize;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileImportResult &&
          other.status == status &&
          other.localPath == localPath &&
          other.displayName == displayName &&
          other.mimeType == mimeType &&
          other.byteSize == byteSize);

  @override
  int get hashCode =>
      Object.hash(status, localPath, displayName, mimeType, byteSize);

  @override
  String toString() =>
      'FileImportResult(status: $status, localPath: $localPath, displayName: $displayName, mimeType: $mimeType, byteSize: $byteSize)';

  /// Reads a [FileImportResult] from its native C form.
  factory FileImportResult.fromNative(c.native_file_import_result_t raw) =>
      FileImportResult(
        status: FileReadTextStatus.fromValue(raw.statusAsInt),
        localPath: NativeFfi.fromCString(raw.local_path),
        displayName: NativeFfi.fromCString(raw.display_name),
        mimeType: NativeFfi.fromCString(raw.mime_type),
        byteSize: raw.byte_size,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_file_import_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_file_import_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.local_path = localPath == null
        ? ffi.nullptr
        : localPath!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.display_name = displayName == null
        ? ffi.nullptr
        : displayName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.mime_type = mimeType == null
        ? ffi.nullptr
        : mimeType!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.byte_size = byteSize;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_file_import_result_t> pointer) {
    if (pointer.ref.local_path != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.local_path);
    }
    if (pointer.ref.display_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.display_name);
    }
    if (pointer.ref.mime_type != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.mime_type);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for file manager directory watch notifications.
sealed class FileWatchEvent {
  /// Creates a [FileWatchEvent].
  const FileWatchEvent();

  /// Gets the watch identifier returned by FileManager::WatchDirectory().
  FileWatchId get watchId;

  /// Gets the watched directory path as registered with WatchDirectory().
  String? get path;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static FileWatchEvent? fromNative(c.native_file_watch_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_file_watch_event_type_t
            .NATIVE_FILE_WATCH_EVENT_TYPE_CHANGED
            .value) {
      return FileWatchChangedEvent(
        watchId: raw.watch_id,
        path: NativeFfi.fromCString(raw.path),
      );
    }
    return null;
  }
}

/// Emitted when a watched directory or its contents change.
///
/// Bursts of filesystem mutations are coalesced into a coarse-grained notification. Callers should re-read their target files after receiving this event rather than assuming a 1:1 mapping with individual write syscalls.
final class FileWatchChangedEvent extends FileWatchEvent {
  /// Creates a [FileWatchChangedEvent].
  const FileWatchChangedEvent({required this.watchId, required this.path});

  @override
  final FileWatchId watchId;
  @override
  final String? path;
}

/// Interacts with the operating system's file manager, sandbox directories, and streaming URI I/O.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace Finder reveal/launch, FSEvents watching, standard directories, UTF-8 text read, streaming URI copy, and disk space queries.
/// - Windows: ✅ Shell32 Explorer reveal/launch, ReadDirectoryChangesW watching, KnownFolders directories, UTF-8 text read, streaming URI copy, and disk space queries.
/// - Linux: ✅ freedesktop FileManager1/GIO launch, inotify watching, XDG directories, UTF-8 text read, streaming URI copy, and disk space queries.
/// - Android: ✅ Standard sandbox directories, local UTF-8 text read, disk space queries, and ContentResolver streaming URI import/export (Reveal/OpenPath/WatchDirectory unsupported).
/// - iOS: ✅ Standard sandbox directories, local UTF-8 text read, disk space queries, and security-scoped NSFileCoordinator streaming URI import/export (Reveal/OpenPath/WatchDirectory unsupported).
/// - OpenHarmony: ✅ Standard sandbox directories, local UTF-8 text read, disk space queries, and @ohos.file.fs streaming URI import/export (Reveal/OpenPath/WatchDirectory unsupported).
/// - WebAssembly: ❌ Not implemented in this native layer.
class FileManager {
  const FileManager._();

  /// The shared instance backed by the native singleton.
  static const FileManager instance = FileManager._();

  /// Checks for desktop file manager operations. See IsDiskSpaceSupported() for storage.
  bool isSupported() {
    return c.native_file_manager_is_supported();
  }

  /// Classifies a local filesystem path as a regular file or directory, following symlinks.
  ///
  /// Inspects filesystem metadata without reading file contents. Returns FilePathKind::Unknown for empty paths, paths with interior NUL bytes or invalid UTF-8, missing or inaccessible paths, special files (such as FIFOs, sockets, or device nodes), and unsupported platforms.
  ///
  /// - `path`: Local UTF-8 filesystem path to inspect.
  ///
  /// Returns: FilePathKind::File for a regular file, FilePathKind::Directory for a directory, or FilePathKind::Unknown otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - POSIX stat() metadata query following symlinks.
  /// - Windows: ✅ Fully supported - Win32 UTF-16 metadata query following symlinks and reparse points.
  /// - Linux: ✅ Fully supported - POSIX stat() metadata query following symlinks.
  /// - Android: ✅ Fully supported - POSIX stat() metadata query on app-accessible local paths.
  /// - iOS: ✅ Fully supported - POSIX stat() metadata query on app-accessible local paths.
  /// - OpenHarmony: ✅ Fully supported - POSIX stat() metadata query on app-accessible local paths.
  /// - WebAssembly: ❌ Not applicable - Returns FilePathKind::Unknown.
  FilePathKind getPathKind(String path) {
    if (!NativeFfi.validUtf8String(path)) {
      return FilePathKind.unknown;
    }
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_file_manager_get_path_kind(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return FilePathKind.fromValue(raw.value);
  }

  /// Checks whether filesystem space queries are implemented.
  ///
  /// Returns: False on WebAssembly. Individual paths may still be inaccessible.
  bool isDiskSpaceSupported() {
    return c.native_file_manager_is_disk_space_supported();
  }

  /// Lists local disk mount paths visible to this process.
  ///
  /// Pass each path to GetDiskSpaceForPath() for current usage. A volume may have multiple mount paths and can disappear between calls.
  ///
  /// Returns: Unique absolute paths, or an empty list if none are accessible.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Local mounted volumes, including separate APFS data volumes.
  /// - Windows: ✅ Fixed and removable volumes with drive letters or mounted folders.
  /// - Linux: ✅ Local disk mounts in the process mount namespace.
  /// - Android: ⚠️ Visible disk and shared storage mounts, subject to sandbox restrictions.
  /// - iOS: ⚠️ Only local mounts accessible from the sandbox.
  /// - OpenHarmony: ⚠️ Only mounts visible in the process mount table.
  /// - WebAssembly: ❌ Returns an empty list.
  List<String> getDiskMountPoints() {
    final list = c.native_file_manager_get_disk_mount_points();
    return NativeFfi.consumeStringList(list);
  }

  /// Queries the filesystem containing an existing directory, following links.
  ///
  /// This synchronous query works independently of mount enumeration. Use the intended write directory to account for nested mounts and shared storage.
  ///
  /// - `path`: Absolute or relative UTF-8 directory path.
  ///
  /// Returns: A fresh snapshot, with success false for an invalid or inaccessible directory, an unsupported platform or a failed query.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Reports filesystem space including shared APFS capacity.
  /// - Windows: ✅ Reports capacity and available space for the calling user.
  /// - Linux: ✅ Excludes reserved blocks from available space.
  /// - Android: ✅ Accessible directories, including app-specific external storage.
  /// - iOS: ✅ Accessible directories in the app sandbox.
  /// - OpenHarmony: ✅ Accessible directories in the app sandbox.
  /// - WebAssembly: ❌ Returns a failed snapshot.
  DiskSpace getDiskSpaceForPath(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_file_manager_get_disk_space_for_path(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return DiskSpace.fromNative(raw);
  }

  /// Checks whether directory change watching is supported on this platform.
  ///
  /// Returns: true on platforms that implement WatchDirectory(); false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreServices FSEvents (path-based).
  /// - Windows: ✅ Fully supported - Overlapped ReadDirectoryChangesW on nearest existing ancestor.
  /// - Linux: ✅ Fully supported - inotify with automatic re-arming across atomic replacements.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  /// - WebAssembly: ❌ Not applicable - Always returns false.
  bool isDirectoryWatchingSupported() {
    return c.native_file_manager_is_directory_watching_supported();
  }

  /// Reveals a file or directory in the platform file manager (Finder, Explorer, or the desktop file manager), selecting the item when supported.
  bool reveal(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_reveal(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Opens a local file or directory with the system's default application.
  bool openPath(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_open_path(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Moves an existing local file or directory to the operating system trash / recycle bin.
  ///
  /// Rejects empty paths, non-absolute paths, embedded NUL bytes, invalid UTF-8, filesystem roots, trailing "." or ".." components, and Windows UNC, device-namespace, alternate data stream, dot/space-normalized alias, or non-recyclable volume paths. Never falls back to permanent deletion.
  ///
  /// - `path`: Absolute local UTF-8 filesystem path to move to trash.
  ///
  /// Returns: true if the item was moved to trash; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSFileManager trashItemAtURL.
  /// - Windows: ✅ Fully supported - IFileOperation with FOFX_RECYCLEONDELETE and FOFX_EARLYFAILURE (recycle-only, silent).
  /// - Linux: ✅ Fully supported - GIO g_file_trash.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  /// - WebAssembly: ❌ Not applicable - Always returns false.
  bool moveToTrash(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_move_to_trash(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Opens a local file or directory with a specific application executable or bundle.
  ///
  /// Passes `path` as a single literal argument without shell or command-string interpolation. Rejects empty paths, non-absolute paths, embedded NUL bytes, invalid UTF-8, filesystem roots / trailing "." or ".." for `application_path`, and Windows UNC or device-namespace paths.
  ///
  /// Returning true indicates that the launch request was validated and accepted for submission by the operating system, not that the application has finished opening the target path.
  ///
  /// - `path`: Absolute local UTF-8 filesystem path to open.
  /// - `applicationPath`: Absolute local UTF-8 path to the application bundle (macOS) or executable (Windows .exe, Linux executable).
  ///
  /// Returns: true if the launch request was accepted/submitted; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - NSWorkspace explicit application bundle launch (asynchronous submission).
  /// - Windows: ✅ Fully supported - CreateProcessW with safely quoted literal .exe and path.
  /// - Linux: ✅ Fully supported - GLib g_spawn_async with explicit argv.
  /// - Android: ❌ Not applicable - Always returns false.
  /// - iOS: ❌ Not applicable - Always returns false.
  /// - OpenHarmony: ❌ Not applicable - Always returns false.
  /// - WebAssembly: ❌ Not applicable - Always returns false.
  bool openPathWithApplication(String path, String applicationPath) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final applicationPathNative = applicationPath
        .toNativeUtf8()
        .cast<ffi.Char>();
    final result = c.native_file_manager_open_path_with_application(
      pathNative,
      applicationPathNative,
    );
    pkg_ffi.calloc.free(pathNative);
    pkg_ffi.calloc.free(applicationPathNative);
    return result;
  }

  /// Starts watching a directory path for changes, surviving atomic replacements.
  ///
  /// Observes in-place file modifications, renames, atomic replacement of the entire directory (for example, renaming a staged directory over the watched path or swapping a symlink), and deletion followed by recreation. The path does not need to exist when WatchDirectory() is called: the watcher observes the nearest existing ancestor until the target path appears.
  ///
  /// Rapid bursts of filesystem changes are coalesced over a short window (~50 ms) and delivered as FileWatchChangedEvent on a background watcher thread/queue. UI consumers should marshal updates to the UI thread if needed.
  ///
  /// - `path`: Local filesystem path of the directory to observe.
  ///
  /// Returns: A non-zero FileWatchId on success, or 0 (IdAllocator::kInvalidId) if the path is invalid or watching is unavailable.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Path-based FSEvents stream on the nearest existing ancestor.
  /// - Windows: ✅ Fully supported - Overlapped ReadDirectoryChangesW on the nearest existing ancestor without locking the target directory.
  /// - Linux: ✅ Fully supported - inotify on target and parent/ancestor with automatic re-arming on replacement or recreation.
  /// - Android: ❌ Not applicable - Returns 0.
  /// - iOS: ❌ Not applicable - Returns 0.
  /// - OpenHarmony: ❌ Not applicable - Returns 0.
  /// - WebAssembly: ❌ Not applicable - Returns 0.
  FileWatchId watchDirectory(String path) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_file_manager_watch_directory(pathNative);
    pkg_ffi.calloc.free(pathNative);
    return result;
  }

  /// Stops an active directory watch and releases all underlying OS handles.
  ///
  /// Synchronizes with the watcher thread/queue before returning (unless called re-entrantly from inside the watch callback itself), guaranteeing that no further FileWatchChangedEvent notifications for watch_id are delivered after this call returns.
  ///
  /// - `watchId`: Identifier returned by WatchDirectory().
  ///
  /// Returns: true if the watch was active and stopped; false if watch_id was not active.
  ///
  /// **See also:** WatchDirectory() for platform availability.
  bool unwatchDirectory(FileWatchId watchId) {
    return c.native_file_manager_unwatch_directory(watchId);
  }

  /// Checks whether a directory watch identifier is currently active.
  ///
  /// - `watchId`: Identifier returned by WatchDirectory().
  ///
  /// Returns: true if watch_id is currently active; false otherwise.
  ///
  /// **See also:** WatchDirectory() for platform availability.
  bool isWatchingDirectory(FileWatchId watchId) {
    return c.native_file_manager_is_watching_directory(watchId);
  }

  /// Reads a small local UTF-8 text file synchronously with a strict size limit.
  ///
  /// Intended for small configuration and theme text files (parsing such as TOML or JSON remains the caller's responsibility). The read executes synchronously on the calling thread and does not require the UI thread; callers on a UI thread should dispatch to a background thread if the path may reside on slow or network storage.
  ///
  /// Empty files succeed with FileReadTextStatus::Ok and an empty content string, distinct from NotFound, PermissionDenied, TooLarge, and InvalidUtf8. Strict RFC 3629 UTF-8 validation is enforced.
  ///
  /// - `path`: Local filesystem path to read.
  /// - `maxBytes`: Maximum file size in bytes. Passing 0 uses the default limit of 1 MiB (1,048,576 bytes). Values above 16 MiB (16,777,216 bytes) are clamped to 16 MiB.
  ///
  /// Returns: A FileReadTextResult containing the status and, on Ok, the UTF-8 text.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Bounded POSIX file read with strict UTF-8 validation.
  /// - Windows: ✅ Fully supported - Bounded Win32 CreateFileW/ReadFile with strict UTF-8 validation.
  /// - Linux: ✅ Fully supported - Bounded POSIX file read with strict UTF-8 validation.
  /// - Android: ✅ Fully supported - Bounded POSIX file read on app-accessible local sandbox paths.
  /// - iOS: ✅ Fully supported - Bounded POSIX file read on app-accessible local sandbox paths.
  /// - OpenHarmony: ✅ Fully supported - Bounded POSIX file read on app-accessible local sandbox paths.
  /// - WebAssembly: ❌ Not applicable - Returns FileReadTextStatus::Unsupported.
  FileReadTextResult readUtf8TextFile(String path, int maxBytes) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_file_manager_read_utf8_text_file(pathNative, maxBytes);
    pkg_ffi.calloc.free(pathNative);
    final result = FileReadTextResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_file_read_text_result_t>();
    rawPointer.ref = raw;
    c.native_file_read_text_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Atomically writes a UTF-8 text file with private owner-only permissions.
  ///
  /// Validates that `path` is non-empty, contains no embedded NUL bytes, and is valid UTF-8, and that `text` contains no embedded NUL bytes and is valid UTF-8 (empty `text` is permitted).
  ///
  /// Precondition: the parent directory of `path` must already exist, be writable by the caller, and be a private, trusted directory (not a world-writable shared directory where other local users can race symlinks or directory replacements). Missing parent directories are never created.
  ///
  /// Success guarantees: when this method returns true, the full `text` has been written to a freshly created exclusive temporary file in the same directory with verified private owner-only permissions (mode 0600 on POSIX; a protected owner-only DACL on Windows), its contents have been flushed to storage (fsync / FlushFileBuffers), and it has been atomically installed at `path`. Parent directory durability is best effort. On failure, returns false, attempts to clean up any created temporary file, and leaves any pre-existing file at `path` intact. No insecure fallback is ever used.
  ///
  /// - `path`: Local UTF-8 filesystem path of the target file.
  /// - `text`: Valid UTF-8 text content without embedded NUL bytes.
  ///
  /// Returns: true if the file contents were flushed and atomically installed; false otherwise.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Exclusive 0600 temp file, fsync, and atomic rename.
  /// - Windows: ✅ Fully supported - Exclusive owner-only DACL temp file, FlushFileBuffers, and atomic MoveFileExW replace.
  /// - Linux: ✅ Fully supported - Exclusive 0600 temp file, fsync, and atomic rename.
  /// - Android: ✅ Fully supported - Exclusive 0600 temp file, fsync, and atomic rename on app-accessible sandbox paths.
  /// - iOS: ✅ Fully supported - Exclusive 0600 temp file, fsync, and atomic rename on app-accessible sandbox paths.
  /// - OpenHarmony: ✅ Fully supported - Exclusive 0600 temp file, fsync, and atomic rename on app-accessible sandbox paths.
  /// - WebAssembly: ❌ Not applicable - Always returns false.
  bool writePrivateUtf8TextFileAtomically(String path, String text) {
    final pathNative = path.toNativeUtf8().cast<ffi.Char>();
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final result = c
        .native_file_manager_write_private_utf8_text_file_atomically(
          pathNative,
          textNative,
        );
    pkg_ffi.calloc.free(pathNative);
    pkg_ffi.calloc.free(textNative);
    return result;
  }

  /// Returns the user-level configuration root directory without creating it.
  ///
  /// This returns the shared user configuration root rather than an application-specific subdirectory; callers that need app-scoped storage should append their own directory name. The query never creates directories on disk.
  ///
  /// Returns: The absolute path to the user configuration root directory, or an empty string if unavailable on this platform or in the current environment.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns NSApplicationSupportDirectory (typically ~/Library/Application Support).
  /// - Windows: ✅ Fully supported - Returns FOLDERID_RoamingAppData (%APPDATA%) via SHGetKnownFolderPath with KF_FLAG_DONT_VERIFY.
  /// - Linux: ✅ Fully supported - Returns $XDG_CONFIG_HOME when set to an absolute path, otherwise $HOME/.config.
  /// - Android: ✅ Fully supported - Returns Context.getFilesDir() from the initialized ApplicationContext.
  /// - iOS: ✅ Fully supported - Returns NSApplicationSupportDirectory inside the app container.
  /// - OpenHarmony: ✅ Fully supported - Returns context.preferencesDir (falling back to context.filesDir) from the attached AbilityContext.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getUserConfigDirectory() {
    final resultPointer = c.native_file_manager_get_user_config_directory();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the user-level persistent state root directory without creating it.
  ///
  /// State data holds persistent runtime state that is distinct from user-authored configuration and disposable caches (for example, active theme symlinks or session history). This returns the user-level root rather than an application-specific subdirectory, and never creates directories on disk.
  ///
  /// Returns: The absolute path to the user state root directory, or an empty string if unavailable on this platform or in the current environment.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns NSApplicationSupportDirectory (typically ~/Library/Application Support).
  /// - Windows: ✅ Fully supported - Returns FOLDERID_LocalAppData (%LOCALAPPDATA%) via SHGetKnownFolderPath with KF_FLAG_DONT_VERIFY.
  /// - Linux: ✅ Fully supported - Returns $XDG_STATE_HOME when set to an absolute path, otherwise $HOME/.local/state.
  /// - Android: ✅ Fully supported - Returns Context.getNoBackupFilesDir() (falling back to getFilesDir()).
  /// - iOS: ✅ Fully supported - Returns NSApplicationSupportDirectory inside the app container.
  /// - OpenHarmony: ✅ Fully supported - Returns context.filesDir from the attached AbilityContext.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getUserStateDirectory() {
    final resultPointer = c.native_file_manager_get_user_state_directory();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the user or app-sandbox documents directory without creating it.
  ///
  /// Returns: Absolute path to the documents directory, or an empty string if unavailable on this platform or in the current environment.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns NSDocumentDirectory (typically ~/Documents).
  /// - Windows: ✅ Fully supported - Returns FOLDERID_Documents via SHGetKnownFolderPath with KF_FLAG_DONT_VERIFY.
  /// - Linux: ✅ Fully supported - Returns $XDG_DOCUMENTS_DIR, GLib G_USER_DIRECTORY_DOCUMENTS, or $HOME/Documents.
  /// - Android: ✅ Fully supported - Returns Context.getFilesDir() from the initialized ApplicationContext.
  /// - iOS: ✅ Fully supported - Returns NSDocumentDirectory inside the app container.
  /// - OpenHarmony: ✅ Fully supported - Returns context.filesDir from the attached AbilityContext.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getDocumentsDirectory() {
    final resultPointer = c.native_file_manager_get_documents_directory();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the user or app-sandbox cache directory without creating it.
  ///
  /// Returns: Absolute path to the cache directory, or an empty string if unavailable on this platform or in the current environment.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns NSCachesDirectory (typically ~/Library/Caches).
  /// - Windows: ✅ Fully supported - Returns FOLDERID_LocalAppData via SHGetKnownFolderPath with KF_FLAG_DONT_VERIFY.
  /// - Linux: ✅ Fully supported - Returns $XDG_CACHE_HOME when set to an absolute path, otherwise $HOME/.cache.
  /// - Android: ✅ Fully supported - Returns Context.getCacheDir() from the initialized ApplicationContext.
  /// - iOS: ✅ Fully supported - Returns NSCachesDirectory inside the app container.
  /// - OpenHarmony: ✅ Fully supported - Returns context.cacheDir from the attached AbilityContext.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getCacheDirectory() {
    final resultPointer = c.native_file_manager_get_cache_directory();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Returns the system or app-sandbox temporary directory without creating it.
  ///
  /// Returns: Absolute path to the temporary directory, or an empty string if unavailable on this platform or in the current environment.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - Returns NSTemporaryDirectory().
  /// - Windows: ✅ Fully supported - Returns GetTempPathW().
  /// - Linux: ✅ Fully supported - Returns $TMPDIR when set to an absolute path, otherwise GLib g_get_tmp_dir() / "/tmp".
  /// - Android: ✅ Fully supported - Returns java.io.tmpdir or Context.getCacheDir().
  /// - iOS: ✅ Fully supported - Returns NSTemporaryDirectory() inside the app container.
  /// - OpenHarmony: ✅ Fully supported - Returns context.tempDir (falling back to context.cacheDir).
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getTempDirectory() {
    final resultPointer = c.native_file_manager_get_temp_directory();
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Asynchronously streams a file path or virtual URI into a local cache file.
  ///
  /// Reads `uri` in 64 KB chunks on a worker thread and writes a local copy inside GetCacheDirectory() without loading the entire file into memory. Invokes `callback` on the main thread when main-thread dispatch is available.
  ///
  /// - `uri`: Local file path, file:// URL, Android SAF content:// URI, OpenHarmony document URI, or iOS security-scoped file URL.
  /// - `callback`: Completion receiving a FileImportResult describing the outcome.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - 64 KB chunked POSIX stream copy into cache directory.
  /// - Windows: ✅ Fully supported - 64 KB chunked Win32 stream copy into cache directory.
  /// - Linux: ✅ Fully supported - 64 KB chunked POSIX stream copy into cache directory.
  /// - Android: ✅ Fully supported - ContentResolver 64 KB chunked stream copy for content:// URIs or POSIX copy for local paths.
  /// - iOS: ✅ Fully supported - Security-scoped NSFileCoordinator 64 KB chunked stream copy into app Caches.
  /// - OpenHarmony: ✅ Fully supported - @ohos.file.fs descriptor 64 KB chunked stream copy into app cacheDir.
  /// - WebAssembly: ❌ Not applicable - Invokes callback with FileReadTextStatus::Unsupported.
  void importUriToCacheAsync(
    String uri,
    void Function(FileImportResult) callback,
  ) {
    final uriNative = uri.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> arg0,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          var accept = false;
          try {
            if (!c.native_event_delivery_is_active(delivery)) return;
            if (arg0 == ffi.nullptr) return;
            callback(
              FileImportResult.fromNative(
                arg0.cast<c.native_file_import_result_t>().ref,
              ),
            );
            accept = true;
          } finally {
            c.native_event_delivery_complete(delivery, accept);
          }
        });
    c.native_file_manager_import_uri_to_cache_async(
      uriNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(uriNative);
  }

  /// Asynchronously streams a local source file to a destination path or virtual URI.
  ///
  /// Reads `source_path` in 64 KB chunks on a worker thread and writes it to `destination_uri` without loading the entire file into memory. Invokes `callback` on the main thread when main-thread dispatch is available.
  ///
  /// - `sourcePath`: Local readable file path.
  /// - `destinationUri`: Local file path, file:// URL, Android SAF content:// URI, or OpenHarmony document URI.
  /// - `callback`: Completion receiving true on success or false on failure.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - 64 KB chunked POSIX stream copy.
  /// - Windows: ✅ Fully supported - 64 KB chunked Win32 stream copy.
  /// - Linux: ✅ Fully supported - 64 KB chunked POSIX stream copy.
  /// - Android: ✅ Fully supported - ContentResolver OutputStream 64 KB chunked copy for content:// URIs or POSIX copy for local paths.
  /// - iOS: ✅ Fully supported - Security-scoped NSFileCoordinator 64 KB chunked stream copy.
  /// - OpenHarmony: ✅ Fully supported - @ohos.file.fs descriptor 64 KB chunked stream copy.
  /// - WebAssembly: ❌ Not applicable - Invokes callback with false.
  void exportFileToUriAsync(
    String sourcePath,
    String destinationUri,
    void Function(bool) callback,
  ) {
    final sourcePathNative = sourcePath.toNativeUtf8().cast<ffi.Char>();
    final destinationUriNative = destinationUri.toNativeUtf8().cast<ffi.Char>();
    final callbackCallable =
        ffi.NativeCallable<
          ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
        >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
          callback(arg0);
        });
    c.native_file_manager_export_file_to_uri_async(
      sourcePathNative,
      destinationUriNative,
      callbackCallable.nativeFunction.cast(),
      NativeCallbacks.userData(callbackCallable),
      NativeCallbacks.release,
    );
    pkg_ffi.calloc.free(sourcePathNative);
    pkg_ffi.calloc.free(destinationUriNative);
  }

  /// Registers [callback] for every `FileWatchEvent` this `FileManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(FileWatchEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : FileWatchEvent.fromNative(
                      event.cast<c.native_file_watch_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_file_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_file_manager_remove_listener(listenerId);
}
