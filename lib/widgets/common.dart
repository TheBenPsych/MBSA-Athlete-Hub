import 'package:material_ui/material_ui.dart';

import '../data/app_scope.dart';
import '../data/database.dart';
import '../photos/photos.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Round badge for an athlete: their photo, or gold initials when there is
/// none. Give [athleteId] to show the photo.
class AthleteAvatar extends StatelessWidget {
  const AthleteAvatar({
    super.key,
    required this.initials,
    this.athleteId,
    this.size = 44,
  });

  final String initials;
  final int? athleteId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final id = athleteId;
    final db = id == null ? null : AppScope.maybeOf(context);
    if (db == null) return _initials();
    return StreamBuilder<Map<int, AthletePhoto>>(
      stream: db.watchPhotos(),
      builder: (context, snap) {
        final bytes = photoBytes(snap.data?[id]);
        if (bytes == null) return _initials();
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accent, width: 1.5),
            image: DecorationImage(
              image: MemoryImage(bytes),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }

  Widget _initials() => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.surfaceRaised,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.accent, width: 1.5),
    ),
    child: Text(
      initials,
      style: TextStyle(
        color: AppColors.accent,
        fontWeight: FontWeight.w800,
        fontSize: size * 0.36,
      ),
    ),
  );
}

/// Card with a teal icon tile, a title and optional content below.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.child,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconTile(icon: icon),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: text.titleMedium),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: text.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
            if (child != null) ...[
              const SizedBox(height: Space.sm),
              const Divider(),
              const SizedBox(height: Space.xs),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}

class IconTile extends StatelessWidget {
  const IconTile({super.key, required this.icon, this.size = 40});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.accentAltSoft,
        borderRadius: BorderRadius.circular(Radii.sm),
      ),
      child: Icon(icon, size: size * 0.55, color: AppColors.accentAlt),
    );
  }
}

/// Centered message with an optional button, for empty lists.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Space.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.accentAltSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: AppColors.accentAlt),
              ),
              const SizedBox(height: Space.lg),
              Text(
                title,
                style: text.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.sm),
              Text(
                message,
                style: text.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.45,
                ),
                textAlign: TextAlign.center,
              ),
              if (actionLabel != null) ...[
                const SizedBox(height: Space.lg),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.add),
                  label: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Big gold number with a small label under it.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.badge,
    this.footer,
  });

  final String value;
  final String label;
  final String? badge;

  /// Optional line under the label, for example the age-group rank.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: RiseIn(child: Text(value, style: kStatNumberStyle)),
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: Space.sm),
              Pill(text: badge!, color: AppColors.success),
            ],
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (footer != null) ...[const SizedBox(height: 4), footer!],
      ],
    );
  }
}

/// Small rounded label.
class Pill extends StatelessWidget {
  const Pill({super.key, required this.text, this._color});

  final String text;
  final Color? _color;

  /// Teal unless a color is given.
  Color get color => _color ?? AppColors.accentAlt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Keeps page content to a comfortable width on big screens.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
        child: child,
      ),
    );
  }
}

/// Shows a date picker and returns the picked day, or null.
Future<DateTime?> pickDay(BuildContext context, DateTime initial) {
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(1950),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );
}

/// Fades a widget in and lifts it a few pixels the first time it shows.
/// Shows it straight away when the device asks for less motion.
class RiseIn extends StatelessWidget {
  const RiseIn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 8 * (1 - t)),
          child: child,
        ),
      ),
    );
  }
}

/// Lays [children] out in equal columns that fill the width: two on a
/// phone, more when each can stay at least [minWidth] wide.
class FillGrid extends StatelessWidget {
  const FillGrid({super.key, required this.minWidth, required this.children});

  final double minWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final fit = (c.maxWidth + Space.sm) ~/ (minWidth + Space.sm);
        final cols = fit < 2 ? 2 : (fit > 4 ? 4 : fit);
        final width = (c.maxWidth - (cols - 1) * Space.sm) / cols;
        return Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}
