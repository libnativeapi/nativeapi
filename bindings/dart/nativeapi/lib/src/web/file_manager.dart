// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'support.dart';
import 'unsupported.dart';

/// Identifier for an active directory watch registered with FileManager.
typedef FileWatchId = int;

/// Status code returned by FileManager::ReadUtf8TextFile().
enum FileReadTextStatus {
  /// File was read successfully and contains valid UTF-8 (including empty files).
  ok(0),

  /// The requested path was empty or contained invalid NUL characters.
  invalidPath(1),

  /// The file does not exist.
  notFound(2),

  /// Access to the file was denied by the operating system.
  permissionDenied(3),

  /// The file exceeds the configured maximum byte size.
  tooLarge(4),

  /// The file contents are not valid UTF-8.
  invalidUtf8(5),

  /// The target path is not a regular readable file (for example, a directory).
  notAFile(6),

  /// Reading failed due to another operating system I/O error.
  ioError(7),

  /// Reading files through FileManager is not supported on this platform.
  unsupported(8);

  /// Creates a [FileReadTextStatus] with its native integer [value].
  const FileReadTextStatus(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [FileReadTextStatus] matching [value], falling back to [FileReadTextStatus.ok].
  static FileReadTextStatus fromValue(int value) => switch (value) {
    0 => FileReadTextStatus.ok,
    1 => FileReadTextStatus.invalidPath,
    2 => FileReadTextStatus.notFound,
    3 => FileReadTextStatus.permissionDenied,
    4 => FileReadTextStatus.tooLarge,
    5 => FileReadTextStatus.invalidUtf8,
    6 => FileReadTextStatus.notAFile,
    7 => FileReadTextStatus.ioError,
    8 => FileReadTextStatus.unsupported,
    _ => FileReadTextStatus.ok,
  };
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
}

/// Base class for file manager directory watch notifications.
sealed class FileWatchEvent {
  /// Creates a [FileWatchEvent].
  const FileWatchEvent();

  /// Gets the watch identifier returned by FileManager::WatchDirectory().
  FileWatchId get watchId;

  /// Gets the watched directory path as registered with WatchDirectory().
  String? get path;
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

/// Interacts with the operating system's file manager and default path handlers.
///
/// **Note:** Platform availability:
/// - macOS: ✅ NSWorkspace Finder reveal/launch and FSEvents directory watching.
/// - Windows: ✅ Shell32 Explorer selection/launch and ReadDirectoryChangesW directory watching.
/// - Linux: ✅ freedesktop FileManager1/GIO launch and inotify directory watching.
/// - Android: ❌ Not implemented in this native layer.
/// - iOS: ❌ Not implemented in this native layer.
/// - OpenHarmony: ❌ Not implemented in this native layer.
/// - WebAssembly: ❌ Not implemented in this native layer.
class FileManager {
  const FileManager._();

  /// The shared instance backed by the native singleton.
  static const FileManager instance = FileManager._();

  /// Returns true if file manager operations are supported on this platform.
  bool isSupported() => unsupported();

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
  bool isDirectoryWatchingSupported() => unsupported();

  /// Reveals a file or directory in the platform file manager (Finder, Explorer, or the desktop file manager), selecting the item when supported.
  bool reveal(String path) => unsupported();

  /// Opens a local file or directory with the system's default application.
  bool openPath(String path) => unsupported();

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
  FileWatchId watchDirectory(String path) => unsupported();

  /// Stops an active directory watch and releases all underlying OS handles.
  ///
  /// Synchronizes with the watcher thread/queue before returning (unless called re-entrantly from inside the watch callback itself), guaranteeing that no further FileWatchChangedEvent notifications for watch_id are delivered after this call returns.
  ///
  /// - `watchId`: Identifier returned by WatchDirectory().
  ///
  /// Returns: true if the watch was active and stopped; false if watch_id was not active.
  ///
  /// **See also:** WatchDirectory() for platform availability.
  bool unwatchDirectory(FileWatchId watchId) => unsupported();

  /// Checks whether a directory watch identifier is currently active.
  ///
  /// - `watchId`: Identifier returned by WatchDirectory().
  ///
  /// Returns: true if watch_id is currently active; false otherwise.
  ///
  /// **See also:** WatchDirectory() for platform availability.
  bool isWatchingDirectory(FileWatchId watchId) => unsupported();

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
  /// - Android: ❌ Not applicable - Returns FileReadTextStatus::Unsupported; host supplies file contents.
  /// - iOS: ❌ Not applicable - Returns FileReadTextStatus::Unsupported; host supplies file contents.
  /// - OpenHarmony: ❌ Not applicable - Returns FileReadTextStatus::Unsupported; host supplies file contents.
  /// - WebAssembly: ❌ Not applicable - Returns FileReadTextStatus::Unsupported.
  FileReadTextResult readUtf8TextFile(String path, int maxBytes) =>
      unsupported();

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
  /// - Android: ❌ Not applicable - Returns empty string; host provides app storage paths.
  /// - iOS: ❌ Not applicable - Returns empty string; host provides app container paths.
  /// - OpenHarmony: ❌ Not applicable - Returns empty string; host provides context paths.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getUserConfigDirectory() => unsupported();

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
  /// - Android: ❌ Not applicable - Returns empty string; host provides app storage paths.
  /// - iOS: ❌ Not applicable - Returns empty string; host provides app container paths.
  /// - OpenHarmony: ❌ Not applicable - Returns empty string; host provides context paths.
  /// - WebAssembly: ❌ Not applicable - Returns empty string.
  String? getUserStateDirectory() => unsupported();

  /// Registers [callback] for every `FileWatchEvent` this `FileManager` emits.
  ListenerId addListener(FutureOr<void> Function(FileWatchEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
