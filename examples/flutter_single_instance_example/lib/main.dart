import 'dart:io';

import 'package:dazzui_host/dazzui_host.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart'
    show
        Application,
        ApplicationSecondInstanceEvent,
        SizeToNative,
        WindowManager;

const String _kLockIdentifier = 'dev.libnativeapi.single_instance_example';

void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();

  final desktop = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  if (desktop) {
    final acquired = Application.instance.requestSingleInstanceLock(
      _kLockIdentifier,
      args,
    );
    if (!acquired) {
      // Arguments and working directory have been forwarded to the running
      // primary instance; exit cleanly without opening a second window.
      exit(0);
    }
  }

  runApp(SingleInstanceExampleApp(initialArgs: args));
}

class SingleInstanceExampleApp extends StatelessWidget {
  const SingleInstanceExampleApp({super.key, required this.initialArgs});

  final List<String> initialArgs;

  @override
  Widget build(BuildContext context) {
    return Host(
      title: 'Single Instance Example',
      home: SingleInstanceExamplePage(initialArgs: initialArgs),
    );
  }
}

class SingleInstanceExamplePage extends StatefulWidget {
  const SingleInstanceExamplePage({super.key, required this.initialArgs});

  final List<String> initialArgs;

  @override
  State<SingleInstanceExamplePage> createState() =>
      _SingleInstanceExamplePageState();
}

class _SingleInstanceExamplePageState extends State<SingleInstanceExamplePage> {
  final _argsController = TextEditingController(
    text: '--open sample.mp3 --from-second-instance',
  );

  int? _listenerId;
  bool _hasLock = false;
  bool _isSingleInstance = false;
  int _secondInstanceCount = 0;
  String _lastEvent = 'Waiting for a second instance launch...';
  final List<String> _log = [];

  @override
  void initState() {
    super.initState();
    _refreshState();

    _listenerId = Application.instance.addListener((event) {
      if (event is ApplicationSecondInstanceEvent) {
        _onSecondInstance(event);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      WindowManager.instance.getCurrent()?.contentSize = const Size(
        520,
        620,
      ).toNative();
    });
  }

  @override
  void dispose() {
    if (_listenerId != null) {
      Application.instance.removeListener(_listenerId!);
      _listenerId = null;
    }
    _argsController.dispose();
    super.dispose();
  }

  void _refreshState() {
    setState(() {
      _hasLock = Application.instance.hasSingleInstanceLock();
      _isSingleInstance = Application.instance.isSingleInstance();
    });
  }

  void _onSecondInstance(ApplicationSecondInstanceEvent event) {
    final window = WindowManager.instance.getCurrent();
    if (window != null) {
      if (!window.isVisible) window.show();
      if (window.isMinimized) window.restore();
      window.focus();
    }

    final count = ++_secondInstanceCount;
    final argsText = event.arguments.isEmpty
        ? '(none)'
        : event.arguments.join(' ');
    final cwdText = event.workingDirectory ?? '(unknown)';
    _report(
      'Second instance #$count blocked & focused primary window',
      '#$count args=[$argsText] cwd=$cwdText',
    );
  }

  Future<void> _spawnSecondInstance() async {
    final raw = _argsController.text.trim();
    final args = raw.isEmpty ? <String>[] : raw.split(RegExp(r'\s+'));
    try {
      final process = await Process.start(
        Platform.resolvedExecutable,
        args,
        mode: ProcessStartMode.detached,
      );
      _report(
        'Launched second process (PID ${process.pid})',
        'spawn pid=${process.pid} args=$args',
      );
    } on ProcessException catch (error) {
      _report('Failed to launch second process: ${error.message}');
    }
  }

  void _toggleLock(bool acquire) {
    if (acquire) {
      final ok = Application.instance.requestSingleInstanceLock(
        _kLockIdentifier,
        const [],
      );
      _refreshState();
      _report(
        ok ? 'Re-acquired single-instance lock.' : 'Failed to acquire lock.',
        'requestSingleInstanceLock("$_kLockIdentifier") → $ok',
      );
    } else {
      Application.instance.releaseSingleInstanceLock();
      _refreshState();
      _report('Released single-instance lock.', 'releaseSingleInstanceLock()');
    }
  }

  void _report(String message, [String? line]) {
    if (!mounted) return;
    setState(() {
      _lastEvent = message;
      _log.insert(0, line ?? message);
      if (_log.length > 50) _log.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vars = context.vars;
    final valueStyle = vars.mono.copyWith(color: vars.colorContent);

    Widget readBack(String label, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 112, child: Text(label, style: vars.muted)),
        Expanded(
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: valueStyle,
          ),
        ),
      ],
    );

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(vars.spacing4),
            child: Align(
              alignment: Alignment.topCenter,
              child: Preferences(
                children: [
                  PreferenceGroup(
                    title: 'Single Instance Example',
                    description:
                        'Acquires an OS-level single-instance lock on startup '
                        'and forwards arguments from secondary launches.',
                    action: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: vars.spacing1,
                      children: [
                        Badge(
                          size: WidgetSize.small,
                          variant: BadgeVariant.tinted,
                          tint: _hasLock
                              ? BadgeTint.success
                              : BadgeTint.warning,
                          child: Text(_hasLock ? 'Lock held' : 'Unlocked'),
                        ),
                        Badge(
                          size: WidgetSize.small,
                          variant: BadgeVariant.tinted,
                          tint: BadgeTint.primary,
                          child: Text('Received: $_secondInstanceCount'),
                        ),
                      ],
                    ),
                    children: [
                      PreferenceSection(
                        label: 'Status',
                        children: [
                          Card(
                            variant: CardVariant.sunken,
                            size: WidgetSize.small,
                            child: Column(
                              spacing: vars.spacing1,
                              children: [
                                readBack('Lock ID', _kLockIdentifier),
                                readBack('PID', '$pid'),
                                readBack('hasLock', '$_hasLock'),
                                readBack(
                                  'isSingleInstance',
                                  '$_isSingleInstance',
                                ),
                                readBack(
                                  'Initial args',
                                  widget.initialArgs.isEmpty
                                      ? '(none)'
                                      : widget.initialArgs.join(' '),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      PreferenceSection(
                        label: 'Lock control',
                        children: [
                          PreferenceRow(
                            title: 'Hold single-instance lock',
                            subtitle:
                                'Release to allow another process to acquire '
                                'the lock.',
                            trailing: Switch(
                              value: _hasLock,
                              onChanged: _toggleLock,
                            ),
                          ),
                        ],
                      ),
                      PreferenceSection(
                        label: 'Test second instance',
                        children: [
                          FormField(
                            label: 'Arguments to forward (space-separated)',
                            child: TextField(
                              controller: _argsController,
                              placeholder: '--open file.txt',
                              mono: true,
                              onSubmitted: (_) => _spawnSecondInstance(),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Button(
                              variant: ButtonVariant.filled,
                              onPressed: _spawnSecondInstance,
                              child: const Text('Spawn second instance'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        EventFooter(
          headline: _lastEvent,
          lines: _log,
          onClear: _log.isEmpty
              ? null
              : () => setState(() {
                  _log.clear();
                  _lastEvent = 'Log cleared';
                }),
        ),
      ],
    );
  }
}
