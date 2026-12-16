import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// One new personal best to celebrate, for example ("Jordan Rivera",
/// "Exit velo", "82.4 mph").
typedef NewPb = ({String athlete, String test, String value});

/// How long the celebration stays up unless it is tapped away.
const kPbCelebrationTime = Duration(milliseconds: 2800);

/// Shows a short gold "New personal best!" card over the app.
///
/// It sits on the app's top overlay, so it stays up while the entry screen
/// closes behind it. It goes away on its own or with a tap. With animations
/// turned off on the device it still shows, just without motion.
void celebratePersonalBests(BuildContext context, List<NewPb> pbs) {
  if (pbs.isEmpty) return;
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  late final OverlayEntry entry;
  var removed = false;
  void remove() {
    if (removed) return;
    removed = true;
    entry.remove();
  }

  entry = OverlayEntry(
    builder: (_) => PbCelebration(pbs: pbs, onDone: remove),
  );
  overlay.insert(entry);
}

class PbCelebration extends StatefulWidget {
  const PbCelebration({super.key, required this.pbs, required this.onDone});

  final List<NewPb> pbs;
  final VoidCallback onDone;

  @override
  State<PbCelebration> createState() => _PbCelebrationState();
}

class _PbCelebrationState extends State<PbCelebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: kPbCelebrationTime,
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _c.forward();
    _timer = Timer(kPbCelebrationTime, _close);
  }

  void _close() {
    _timer?.cancel();
    if (mounted) widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final shown = widget.pbs.take(4).toList();
    final more = widget.pbs.length - shown.length;
    return Positioned.fill(
      child: GestureDetector(
        key: const Key('pb-celebration'),
        behavior: HitTestBehavior.opaque,
        onTap: _close,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, child) {
            final t = _c.value;
            // In for the first 12%, out over the last 12%.
            final fade = still
                ? 1.0
                : (t < .12 ? t / .12 : (t > .88 ? (1 - t) / .12 : 1.0));
            final pop = still
                ? 1.0
                : Curves.easeOutBack.transform((t / .18).clamp(0.0, 1.0));
            return Opacity(
              opacity: fade.clamp(0.0, 1.0),
              child: ColoredBox(
                color: Colors.black.withValues(alpha: .55),
                child: Center(
                  child: Transform.scale(
                    scale: .8 + .2 * pop,
                    child: CustomPaint(
                      painter: still ? null : _Burst(progress: t),
                      child: child,
                    ),
                  ),
                ),
              ),
            );
          },
          child: _card(shown, more),
        ),
      ),
    );
  }

  Widget _card(List<NewPb> shown, int more) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 360),
      margin: const EdgeInsets.all(Space.lg),
      padding: const EdgeInsets.all(Space.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(Radii.md + 4),
        border: Border.all(color: AppColors.accent, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: .35),
            blurRadius: 40,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentFill,
                borderRadius: BorderRadius.circular(Radii.pill),
              ),
              child: Text(
                'NEW PB',
                style: TextStyle(
                  color: AppColors.onAccent,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              shown.length == 1 && more == 0
                  ? 'New personal best!'
                  : '${widget.pbs.length} new personal bests!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: Space.md),
            for (final pb in shown) ...[
              Text(
                pb.value,
                style: kStatNumberStyle.copyWith(fontSize: 40),
                textAlign: TextAlign.center,
              ),
              Text(
                '${pb.athlete} · ${pb.test}',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: Space.sm),
            ],
            if (more > 0)
              Text(
                'and $more more',
                style: TextStyle(color: AppColors.textSecondary),
              ),
          ],
        ),
      ),
    );
  }
}

/// Gold and teal sparks flying out from behind the card.
class _Burst extends CustomPainter {
  _Burst({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final t = (progress / .45).clamp(0.0, 1.0);
    if (t >= 1) return;
    final center = size.center(Offset.zero);
    final reach = size.shortestSide * .55 + 60;
    final paint = Paint()..strokeCap = StrokeCap.round;
    for (var i = 0; i < 18; i++) {
      final angle = i / 18 * 2 * math.pi;
      final d = reach * Curves.easeOut.transform(t);
      final dir = Offset(math.cos(angle), math.sin(angle));
      paint
        ..color = (i.isEven ? AppColors.accent : AppColors.accentAlt)
            .withValues(alpha: 1 - t)
        ..strokeWidth = 4 * (1 - t) + 1;
      canvas.drawLine(center + dir * (d * .7), center + dir * d, paint);
    }
  }

  @override
  bool shouldRepaint(_Burst old) => old.progress != progress;
}
