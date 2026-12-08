import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../theme/app_colors.dart';

/// A choice saved as a short code in the database, with its label and color.
class CareOption {
  const CareOption(this.code, this.label, this.color, this.icon);

  final String code;
  final String label;
  final Color color;
  final IconData icon;
}

CareOption _find(List<CareOption> list, String code) =>
    list.firstWhere((o) => o.code == code, orElse: () => list.first);

// ---------------- Injuries and availability ----------------

const kInjuryStatuses = [
  CareOption('out', 'Out', AppColors.danger, Icons.block),
  CareOption(
    'limited',
    'Limited',
    AppColors.warning,
    Icons.report_problem_outlined,
  ),
  CareOption('cleared', 'Cleared', AppColors.success, Icons.verified_outlined),
];

CareOption injuryStatus(String code) => _find(kInjuryStatuses, code);

/// Can the athlete train today?
enum Availability {
  available('Available', AppColors.success, Icons.verified_outlined),
  limited('Limited', AppColors.warning, Icons.report_problem_outlined),
  out('Out', AppColors.danger, Icons.block);

  const Availability(this.label, this.color, this.icon);
  final String label;
  final Color color;
  final IconData icon;
}

/// The athlete's availability from their injuries: the worst open one wins.
Availability availabilityFrom(Iterable<Injury> injuries) {
  var result = Availability.available;
  for (final i in injuries) {
    if (i.deleted) continue;
    if (i.status == 'out') return Availability.out;
    if (i.status == 'limited') result = Availability.limited;
  }
  return result;
}

/// Availability for every athlete that is not fully available.
Map<int, Availability> availabilityByAthlete(Iterable<Injury> openInjuries) {
  final byAthlete = <int, List<Injury>>{};
  for (final i in openInjuries) {
    byAthlete.putIfAbsent(i.athleteId, () => []).add(i);
  }
  return {for (final e in byAthlete.entries) e.key: availabilityFrom(e.value)}
    ..removeWhere((_, a) => a == Availability.available);
}

// ---------------- Coach notes ----------------

const kNoteCategories = [
  CareOption('general', 'General', AppColors.textSecondary, Icons.notes),
  CareOption('training', 'Training', AppColors.accentAlt, Icons.fitness_center),
  CareOption('game', 'Game', AppColors.accent, Icons.sports_baseball_outlined),
  CareOption(
    'parent',
    'Parent talk',
    AppColors.success,
    Icons.family_restroom_outlined,
  ),
];

CareOption noteCategory(String code) => _find(kNoteCategories, code);
