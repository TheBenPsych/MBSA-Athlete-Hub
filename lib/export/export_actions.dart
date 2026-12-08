import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../data/database.dart';
import 'csv_export.dart';

/// Saves [bytes] where the coach chooses. Shows a short message.
Future<void> saveBytes(
  BuildContext context, {
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    final uri = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
      dialogTitle: 'Save $fileName',
    );
    if (uri != null) {
      messenger.showSnackBar(SnackBar(content: Text('Saved $fileName')));
    }
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Could not save: $e')));
  }
}

/// Opens the system print / save-as-PDF screen.
Future<void> printPdf(String name, Future<Uint8List> Function() build) =>
    Printing.layoutPdf(name: name, onLayout: (_) => build());

/// Bottom sheet with Print and Save buttons for a PDF.
Future<void> showPdfActions(
  BuildContext context, {
  required String title,
  required String fileName,
  required Future<Uint8List> Function() build,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(title, style: Theme.of(ctx).textTheme.titleMedium),
          ),
          ListTile(
            leading: const Icon(Icons.print_outlined),
            title: const Text('Print or preview'),
            onTap: () {
              Navigator.of(ctx).pop();
              printPdf(fileName, build);
            },
          ),
          ListTile(
            leading: const Icon(Icons.save_alt),
            title: const Text('Save as PDF file'),
            onTap: () async {
              Navigator.of(ctx).pop();
              final bytes = await build();
              if (!context.mounted) return;
              await saveBytes(
                context,
                fileName: fileName,
                bytes: bytes,
                mimeType: 'application/pdf',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.share_outlined),
            title: const Text('Share'),
            subtitle: const Text('Email, text or another app'),
            onTap: () async {
              Navigator.of(ctx).pop();
              await Printing.sharePdf(bytes: await build(), filename: fileName);
            },
          ),
        ],
      ),
    ),
  );
}

/// Saves one of the CSV exports.
Future<void> exportCsv(
  BuildContext context,
  AppDatabase db,
  String which,
) async {
  final athletes = await db.allAthletes();
  final String csv;
  switch (which) {
    case 'athletes':
      csv = athletesCsv(athletes);
    case 'results':
      csv = resultsCsv(athletes, await db.allResults());
    case 'injuries':
      csv = injuriesCsv(athletes, await db.allInjuries());
    case 'skills':
      csv = skillGradesCsv(athletes, await db.allSkillGrades());
    case 'notes':
      csv = notesCsv(athletes, await db.allCoachNotes());
    case 'clients':
      csv = clientsCsv(
        athletes,
        await db.allContacts(),
        await db.allFollowUps(),
        await db.allContactLogs(),
      );
    case 'contact_log':
      csv = contactLogCsv(athletes, await db.allContactLogs());
    default:
      csv = fmsCsv(athletes, await db.allFmsScreens());
  }
  if (!context.mounted) return;
  // A byte-order mark helps Excel read names with accents.
  final bytes = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(csv)]);
  await saveBytes(
    context,
    fileName: exportFileName(which, 'csv'),
    bytes: bytes,
    mimeType: 'text/csv',
  );
}
