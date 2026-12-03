// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'foundation/event_request.dart';
import 'menu.dart';
import 'window.dart';
import 'support.dart';
import 'unsupported.dart';

enum Brightness {
  system(0),
  light(1),
  dark(2);

  const Brightness(this.value);
  final int value;

  static Brightness fromValue(int value) => switch (value) {
    0 => Brightness.system,
    1 => Brightness.light,
    2 => Brightness.dark,
    _ => Brightness.system,
  };
}

enum LogLevel {
  off(0),
  error(1),
  warning(2),
  info(3),
  debug(4),
  trace(5);

  const LogLevel(this.value);
  final int value;

  static LogLevel fromValue(int value) => switch (value) {
    0 => LogLevel.off,
    1 => LogLevel.error,
    2 => LogLevel.warning,
    3 => LogLevel.info,
    4 => LogLevel.debug,
    5 => LogLevel.trace,
    _ => LogLevel.off,
  };
}

/// One `ApplicationEvent`, in its concrete form.
sealed class ApplicationEvent {
  const ApplicationEvent();
}

final class ApplicationStartedEvent extends ApplicationEvent {
  const ApplicationStartedEvent();
}

final class ApplicationExitingEvent extends ApplicationEvent {
  const ApplicationExitingEvent({required this.exitCode});

  final int exitCode;
}

final class ApplicationActivatedEvent extends ApplicationEvent {
  const ApplicationActivatedEvent();
}

final class ApplicationDeactivatedEvent extends ApplicationEvent {
  const ApplicationDeactivatedEvent();
}

final class ApplicationQuitRequestedEvent extends ApplicationEvent {
  const ApplicationQuitRequestedEvent({required this.request});

  final EventRequest request;
}

final class ApplicationSystemBrightnessChangedEvent extends ApplicationEvent {
  const ApplicationSystemBrightnessChangedEvent({required this.brightness});

  final Brightness brightness;
}

final class ApplicationSecondInstanceEvent extends ApplicationEvent {
  const ApplicationSecondInstanceEvent({
    required this.arguments,
    required this.workingDirectory,
  });

  final List<String> arguments;
  final String? workingDirectory;
}

class Application {
  const Application._();

  static const Application instance = Application._();

  int run() => unsupported();

  int runWithWindow(Window? window) => unsupported();

  void quit(int exitCode) => unsupported();

  bool isRunning() => unsupported();

  bool isSingleInstance() => unsupported();

  bool requestSingleInstanceLock(String identifier, List<String> arguments) =>
      unsupported();

  bool hasSingleInstanceLock() => unsupported();

  void releaseSingleInstanceLock() => unsupported();

  bool show() => unsupported();

  bool hide() => unsupported();

  bool isVisible() => unsupported();

  bool setIcon(String iconPath) => unsupported();

  bool setDockIconVisible(bool visible) => unsupported();

  bool setProgressBar(double progress) => unsupported();

  bool setBadgeLabel(String label) => unsupported();

  bool setBrightness(Brightness brightness) => unsupported();

  Brightness getSystemBrightness() => unsupported();

  bool setMenuBar(Menu? menu) => unsupported();

  Window? getPrimaryWindow() => unsupported();

  void setPrimaryWindow(Window? window) => unsupported();

  List<Window> getAllWindows() => unsupported();

  void setLogLevel(LogLevel level) => unsupported();

  LogLevel getLogLevel() => unsupported();

  bool setLogFile(String path) => unsupported();

  String? getLogFile() => unsupported();

  ListenerId addListener(FutureOr<void> Function(ApplicationEvent) callback) =>
      unsupported();

  bool removeListener(ListenerId listenerId) => unsupported();
}
