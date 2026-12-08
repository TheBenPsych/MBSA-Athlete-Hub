import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'pin_service.dart';

/// Settings card to turn the PIN lock on or off and change the PIN.
class PinSettingsCard extends StatefulWidget {
  const PinSettingsCard({super.key, required this.db});

  final AppDatabase db;

  @override
  State<PinSettingsCard> createState() => _PinSettingsCardState();
}

class _PinSettingsCardState extends State<PinSettingsCard> {
  late final PinService _pin = PinService(widget.db);
  bool? _on;

  @override
  void initState() {
    super.initState();
    _pin.isEnabled().then((v) {
      if (mounted) setState(() => _on = v);
    });
  }

  /// Asks for a new PIN twice. Returns it, or null if cancelled.
  Future<String?> _askNewPin() async {
    final a = TextEditingController();
    final b = TextEditingController();
    String? error;
    return showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text('Choose a PIN'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('4 to 8 numbers.'),
              const SizedBox(height: Space.md),
              _pinField(a, 'New PIN', key: 'new-pin'),
              const SizedBox(height: Space.md),
              _pinField(b, 'Type it again', key: 'repeat-pin'),
              if (error != null)
                Padding(
                  padding: const EdgeInsets.only(top: Space.sm),
                  child: Text(
                    error!,
                    style: const TextStyle(color: AppColors.danger),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (!PinService.isValidPin(a.text)) {
                  setD(() => error = 'Use 4 to 8 numbers.');
                } else if (a.text != b.text) {
                  setD(() => error = 'The two PINs do not match.');
                } else {
                  Navigator.of(ctx).pop(a.text);
                }
              },
              child: const Text('Save PIN'),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmCurrent() async {
    final c = TextEditingController();
    final pin = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter your current PIN'),
        content: _pinField(c, 'Current PIN', key: 'current-pin'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(c.text),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (pin == null) return false;
    final ok = await _pin.verify(pin);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Wrong PIN.')));
    }
    return ok;
  }

  Widget _pinField(TextEditingController c, String label, {String? key}) =>
      TextField(
        key: key == null ? null : ValueKey(key),
        controller: c,
        obscureText: true,
        keyboardType: TextInputType.number,
        maxLength: 8,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(labelText: label, counterText: ''),
      );

  Future<void> _turnOn() async {
    final pin = await _askNewPin();
    if (pin == null) return;
    final code = await _pin.setPin(pin);
    if (!mounted) return;
    setState(() => _on = true);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Write down your recovery code'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'If you forget your PIN, this code is the only way back in. '
              'Write it down and keep it somewhere safe. It will not be '
              'shown again.',
            ),
            const SizedBox(height: Space.md),
            Center(
              child: SelectableText(
                code,
                key: const ValueKey('recovery-code'),
                style: kStatNumberStyle.copyWith(letterSpacing: 4),
              ),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('I wrote it down'),
          ),
        ],
      ),
    );
  }

  Future<void> _turnOff() async {
    if (!await _confirmCurrent()) return;
    await _pin.disable();
    if (mounted) setState(() => _on = false);
  }

  Future<void> _change() async {
    if (!await _confirmCurrent()) return;
    final pin = await _askNewPin();
    if (pin == null) return;
    await _pin.changePin(pin);
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('PIN changed.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = _on;
    return SectionCard(
      icon: Icons.lock_outline,
      title: 'PIN lock',
      subtitle:
          'Ask for a PIN when the app opens, and after '
          '${PinService.relockMinutes} minutes away.',
      child: on == null
          ? null
          : Column(
              children: [
                SwitchListTile(
                  key: const ValueKey('pin-switch'),
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Use a PIN'),
                  value: on,
                  onChanged: (v) => v ? _turnOn() : _turnOff(),
                ),
                if (on)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _change,
                      icon: const Icon(Icons.password),
                      label: const Text('Change PIN'),
                    ),
                  ),
              ],
            ),
    );
  }
}
