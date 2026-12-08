import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../import/csv_import.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../care/care_forms.dart';

/// Picks a CSV file and opens the import page for it.
Future<void> startCsvImport(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  final PlatformFile? file;
  try {
    file = await FilePicker.pickFile(
      dialogTitle: 'Pick a CSV export from Blast, Rapsodo or HitTrax',
    );
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Could not open: $e')));
    return;
  }
  if (file == null || !context.mounted) return;
  final bytes = await file.readAsBytes();
  if (!context.mounted) return;
  final text = utf8.decode(bytes, allowMalformed: true);
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ImportScreen(fileName: file!.name, csvText: text),
    ),
  );
}

/// Shows what was found in a CSV file and imports the best result of each
/// day for each athlete.
class ImportScreen extends StatefulWidget {
  const ImportScreen({
    super.key,
    required this.fileName,
    required this.csvText,
  });

  final String fileName;
  final String csvText;

  @override
  State<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends State<ImportScreen> {
  late final List<List<String>> _rows = parseCsv(widget.csvText);
  late final List<String> _headers = _rows.isEmpty ? [] : _rows.first;
  late final List<List<String>> _data = _rows.length > 1
      ? _rows.sublist(1)
      : const [];
  late final ImportMapping _map = guessMapping(_headers);

  List<Athlete>? _athletes;
  List<TestResult> _existing = const [];
  final Map<String, int?> _names = {};
  int? _single;
  DateTime _fallbackDay = dateOnly(DateTime.now());
  bool _saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_athletes == null) _load();
  }

  Future<void> _load() async {
    final db = AppScope.of(context);
    final athletes = await db.activeAthletes();
    final existing = await db.allResults();
    if (!mounted) return;
    setState(() {
      _athletes = athletes;
      _existing = existing;
      _matchNames();
    });
  }

  Set<String> get _fileNames => {
    if (_map.playerCol >= 0)
      for (final r in _data)
        if (_map.playerCol < r.length && r[_map.playerCol].trim().isNotEmpty)
          r[_map.playerCol].trim(),
  };

  void _matchNames() {
    for (final n in _fileNames) {
      _names.putIfAbsent(n, () => matchAthlete(n, _athletes ?? [])?.id);
    }
  }

  ImportPlan get _plan => buildImportPlan(
    dataRows: _data,
    mapping: _map,
    athleteForName: _names,
    singleAthleteId: _single,
    fallbackDay: _fallbackDay,
    existing: _existing,
  );

  Future<void> _import() async {
    final plan = _plan;
    if (plan.rows.isEmpty) return;
    setState(() => _saving = true);
    final db = AppScope.of(context);
    await db.addTestResults([
      for (final r in plan.rows)
        TestResultsCompanion.insert(
          athleteId: r.athleteId,
          testId: r.testId,
          value: r.value,
          testedOn: r.day,
          note: Value(
            'Imported from ${_map.source.label}'
            '${r.count > 1 ? ' (best of ${r.count})' : ''}',
          ),
        ),
    ]);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Imported ${plan.rows.length} results.')),
    );
    Navigator.of(context).pop();
  }

  DropdownMenuItem<int> _colItem(int i, String none) => DropdownMenuItem(
    value: i,
    child: Text(
      i < 0 ? none : (_headers[i].isEmpty ? 'Column ${i + 1}' : _headers[i]),
      overflow: TextOverflow.ellipsis,
    ),
  );

  List<DropdownMenuItem<int>> _cols(String none) => [
    _colItem(-1, none),
    for (var i = 0; i < _headers.length; i++) _colItem(i, none),
  ];

  @override
  Widget build(BuildContext context) {
    final athletes = _athletes;
    final text = Theme.of(context).textTheme;
    if (athletes == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Import')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_headers.isEmpty || _data.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Import')),
        body: const EmptyState(
          icon: Icons.table_rows_outlined,
          title: 'Nothing to import',
          message:
              'This file has no rows. Export a CSV file from the Blast, '
              'Rapsodo or HitTrax app or website and try again.',
        ),
      );
    }
    final plan = _plan;
    final names = _fileNames.toList()..sort();
    final byId = {for (final a in athletes) a.id: a};
    final athleteItems = [
      const DropdownMenuItem<int?>(value: null, child: Text('Skip')),
      for (final a in athletes)
        DropdownMenuItem<int?>(value: a.id, child: Text(a.fullName)),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Import results')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Space.md),
          child: FilledButton.icon(
            key: const Key('do-import'),
            onPressed: plan.rows.isEmpty || _saving ? null : _import,
            icon: const Icon(Icons.download_done),
            label: Text(
              plan.rows.isEmpty
                  ? 'Nothing to add yet'
                  : 'Add ${plan.rows.length} results',
            ),
          ),
        ),
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Text(widget.fileName, style: text.titleMedium),
            Text(
              '${_data.length} rows · looks like ${_map.source.label}',
              key: const Key('import-source'),
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.view_column_outlined,
              title: 'Columns',
              subtitle: 'Check these. The app guessed from the column names.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<int>(
                    initialValue: _map.dateCol,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Date'),
                    items: _cols('No date column'),
                    onChanged: (v) => setState(() => _map.dateCol = v ?? -1),
                  ),
                  if (_map.dateCol < 0)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: DateField(
                        label: 'Use this date for every row',
                        value: _fallbackDay,
                        onChanged: (d) =>
                            setState(() => _fallbackDay = d ?? _fallbackDay),
                      ),
                    ),
                  const SizedBox(height: Space.sm),
                  DropdownButtonFormField<int>(
                    initialValue: _map.playerCol,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Player'),
                    items: _cols('No player column (one athlete)'),
                    onChanged: (v) => setState(() {
                      _map.playerCol = v ?? -1;
                      _matchNames();
                    }),
                  ),
                  if (_map.playerCol < 0)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: DropdownButtonFormField<int?>(
                        key: const Key('single-athlete'),
                        initialValue: _single,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Every row belongs to',
                        ),
                        items: athleteItems,
                        onChanged: (v) => setState(() => _single = v),
                      ),
                    ),
                  const SizedBox(height: Space.md),
                  const Text(
                    'Which column goes into which test',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  for (final id in kImportableTests)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: DropdownButtonFormField<int>(
                        key: Key('metric-$id'),
                        initialValue: _map.metrics.entries
                            .firstWhere(
                              (e) => e.value == id,
                              orElse: () => const MapEntry(-1, ''),
                            )
                            .key,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: testById(id)!.name,
                        ),
                        items: _cols('Not in this file'),
                        onChanged: (v) => setState(() {
                          _map.metrics.removeWhere((_, t) => t == id);
                          if (v != null && v >= 0) _map.metrics[v] = id;
                        }),
                      ),
                    ),
                ],
              ),
            ),
            if (names.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              SectionCard(
                icon: Icons.people_outline,
                title: 'Players in the file',
                subtitle:
                    'Matched by name. Pick the athlete for any that did not '
                    'match, or skip them.',
                child: Column(
                  children: [
                    for (final n in names)
                      Padding(
                        padding: const EdgeInsets.only(bottom: Space.sm),
                        child: DropdownButtonFormField<int?>(
                          key: Key('name-$n'),
                          initialValue: _names[n],
                          isExpanded: true,
                          decoration: InputDecoration(labelText: n),
                          items: athleteItems,
                          onChanged: (v) => setState(() => _names[n] = v),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.preview_outlined,
              title: 'What will be added',
              subtitle:
                  'One result per athlete, test and day: the best of that '
                  'day. Results already saved are not added again.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (plan.skippedNoDate > 0)
                    Text(
                      '${plan.skippedNoDate} rows have no date I can read.',
                      style: const TextStyle(color: AppColors.warning),
                    ),
                  if (plan.skippedNoAthlete > 0)
                    Text(
                      '${plan.skippedNoAthlete} rows have no athlete picked.',
                      style: const TextStyle(color: AppColors.warning),
                    ),
                  if (plan.alreadySaved > 0)
                    Text(
                      '${plan.alreadySaved} already saved, left out.',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  if (_map.metrics.isEmpty)
                    const Text(
                      'Pick at least one column above.',
                      style: TextStyle(color: AppColors.warning),
                    ),
                  for (final r in plan.rows.take(30))
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${byId[r.athleteId]?.fullName ?? ''} · '
                        '${testById(r.testId)!.name}',
                      ),
                      subtitle: Text(
                        '${formatDate(r.day)}'
                        '${r.count > 1 ? ' · best of ${r.count}' : ''}',
                      ),
                      trailing: Text(
                        testById(r.testId)!.format(r.value),
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  if (plan.rows.length > 30)
                    Text(
                      'and ${plan.rows.length - 30} more',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
