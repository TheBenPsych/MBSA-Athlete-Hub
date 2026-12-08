import '../config/sports.dart';
import '../util/format.dart';
import 'database.dart';

/// 'Female', 'Male' or 'not set'.
String sexLabel(String? code) => switch (code) {
  'F' => 'Female',
  'M' => 'Male',
  _ => 'not set',
};

extension AthleteInfo on Athlete {
  String get fullName => '$firstName $lastName'.trim();

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0] : '';
    final l = lastName.isNotEmpty ? lastName[0] : '';
    return (f + l).toUpperCase();
  }

  List<String> get positionList =>
      positions.split(',').where((p) => p.trim().isNotEmpty).toList();

  int? get age => birthDate == null ? null : ageOn(birthDate!, DateTime.now());

  String? get ageGroup => age == null ? null : ageGroupFor(age!);

  String get sportName => sportById(sportId)?.name ?? sportId;

  /// One-line summary: "SS, P · 14U · Thunder"
  String get summary {
    final parts = <String>[
      if (positionList.isNotEmpty) positionList.join(', '),
      ?ageGroup,
      if (team.isNotEmpty) team,
    ];
    return parts.join(' · ');
  }
}
