import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'pin_service.dart';

/// Shows the PIN screen on start, and again after the app has been in the
/// background for [PinService.relockMinutes] minutes.
///
/// It sits around the whole app, not inside it, so it also covers pages and
/// pop-ups that were open when the app was left. They stay as they were
/// (typed results included) and show again after the right PIN.
class LockGate extends StatefulWidget {
  const LockGate({super.key, required this.db, required this.child});

  /// The time now. Tests swap it to skip ahead.
  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  final AppDatabase db;

  /// The whole app, with its own [Navigator].
  final Widget child;

  @override
  State<LockGate> createState() => _LockGateState();
}

class _LockGateState extends State<LockGate> with WidgetsBindingObserver {
  late final PinService _pin = PinService(widget.db);
  final _pinNavigator = GlobalKey<NavigatorState>();
  bool? _locked;

  /// The app is only built after the first unlock.
  bool _opened = false;
  DateTime? _leftAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pin.isEnabled().then((on) {
      if (mounted) {
        setState(() {
          _locked = on;
          _opened = !on;
        });
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _leftAt ??= LockGate.now();
    } else if (state == AppLifecycleState.resumed) {
      final left = _leftAt;
      _leftAt = null;
      if (left != null &&
          LockGate.now().difference(left).inMinutes >=
              PinService.relockMinutes) {
        _pin.isEnabled().then((on) {
          if (on && mounted) setState(() => _locked = true);
        });
      }
    }
  }

  /// While locked, Android's back button closes the "Forgot PIN" box or
  /// leaves the app. It never reaches the pages behind the lock.
  @override
  Future<bool> didPopRoute() async {
    if (_locked != true) return false;
    final closed = await _pinNavigator.currentState?.maybePop() ?? false;
    if (!closed) unawaited(SystemNavigator.pop());
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final locked = _locked;
    if (locked == null) return ColoredBox(color: AppColors.background);
    return Stack(
      textDirection: TextDirection.ltr,
      fit: StackFit.expand,
      children: [
        if (_opened)
          Offstage(
            key: const ValueKey('app'),
            offstage: locked,
            child: ExcludeFocus(
              excluding: locked,
              child: TickerMode(enabled: !locked, child: widget.child),
            ),
          ),
        if (locked)
          MaterialApp(
            key: const ValueKey('lock'),
            navigatorKey: _pinNavigator,
            debugShowCheckedModeBanner: false,
            theme: buildAppTheme(),
            home: PinScreen(
              service: _pin,
              onUnlocked: () => setState(() {
                _locked = false;
                _opened = true;
              }),
            ),
          ),
      ],
    );
  }
}

/// Number pad to unlock the app.
class PinScreen extends StatefulWidget {
  const PinScreen({super.key, required this.service, required this.onUnlocked});

  final PinService service;
  final VoidCallback onUnlocked;

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  String _entry = '';
  String? _error;
  int _fails = 0;
  DateTime? _waitUntil;
  Timer? _tick;

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  int get _waitSeconds {
    final w = _waitUntil;
    if (w == null) return 0;
    final s = w.difference(DateTime.now()).inSeconds;
    return s > 0 ? s + 1 : 0;
  }

  void _press(String d) {
    if (_waitSeconds > 0) return;
    if (_entry.length >= 8) return;
    setState(() {
      _entry += d;
      _error = null;
    });
  }

  void _back() {
    if (_entry.isEmpty) return;
    setState(() => _entry = _entry.substring(0, _entry.length - 1));
  }

  Future<void> _submit() async {
    if (_entry.length < 4 || _waitSeconds > 0) return;
    final ok = await widget.service.verify(_entry);
    if (!mounted) return;
    if (ok) {
      widget.onUnlocked();
      return;
    }
    _fails++;
    setState(() {
      _entry = '';
      _error = 'Wrong PIN';
      if (_fails >= 5) {
        _waitUntil = DateTime.now().add(const Duration(seconds: 30));
        _fails = 0;
        _tick?.cancel();
        _tick = Timer.periodic(const Duration(seconds: 1), (t) {
          if (!mounted || _waitSeconds == 0) t.cancel();
          if (mounted) setState(() {});
        });
      }
    });
  }

  Future<void> _forgot() async {
    final controller = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Forgot your PIN?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter the recovery code you wrote down when you set the PIN. '
              'The PIN lock will be turned off so you can set a new one in '
              'Settings.',
            ),
            const SizedBox(height: Space.md),
            TextField(
              controller: controller,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Recovery code',
                hintText: 'ABCD-1234',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final good = await widget.service.verifyRecovery(controller.text);
              if (ctx.mounted) Navigator.of(ctx).pop(good);
            },
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await widget.service.disable();
      widget.onUnlocked();
    } else if (ok == false && mounted) {
      setState(() => _error = 'That recovery code did not match.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final wait = _waitSeconds;
    Widget key(String label, {VoidCallback? onTap, Widget? child}) => Padding(
      padding: const EdgeInsets.all(6),
      child: SizedBox(
        width: 72,
        height: 72,
        child: Material(
          color: AppColors.surfaceRaised,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap ?? () => _press(label),
            child: Center(
              child:
                  child ??
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Space.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.accentFill,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.lock, color: AppColors.onAccent),
                ),
                const SizedBox(height: Space.md),
                Text('Enter PIN', style: text.headlineSmall),
                const SizedBox(height: Space.md),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (
                      var i = 0;
                      i < (_entry.length < 4 ? 4 : _entry.length);
                      i++
                    )
                      Container(
                        margin: const EdgeInsets.all(6),
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < _entry.length
                              ? AppColors.accent
                              : Colors.transparent,
                          border: Border.all(color: AppColors.accent),
                        ),
                      ),
                  ],
                ),
                SizedBox(
                  height: 24,
                  child: Text(
                    wait > 0 ? 'Too many tries. Wait $wait s.' : (_error ?? ''),
                    style: TextStyle(color: AppColors.danger),
                  ),
                ),
                for (final row in const [
                  ['1', '2', '3'],
                  ['4', '5', '6'],
                  ['7', '8', '9'],
                ])
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [for (final d in row) key(d)],
                  ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    key(
                      'back',
                      onTap: _back,
                      child: const Icon(Icons.backspace_outlined),
                    ),
                    key('0'),
                    key(
                      'ok',
                      onTap: _submit,
                      child: Icon(Icons.check, color: AppColors.accent),
                    ),
                  ],
                ),
                const SizedBox(height: Space.md),
                TextButton(
                  onPressed: _forgot,
                  child: const Text('Forgot PIN?'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
