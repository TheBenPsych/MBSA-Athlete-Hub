import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

import '../data/app_scope.dart';
import '../data/database.dart';
import '../theme/app_colors.dart';

/// Longest side of a saved photo, in pixels. Small enough to sync quickly,
/// sharp enough for a 64 px avatar and the printed player card.
const kPhotoSize = 320;

/// Turns any picked image into a small square JPEG, as base64.
/// Returns null when the file isn't an image the app can read.
String? shrinkPhoto(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  // Phones save photos sideways with a "rotate" note; apply it first.
  final upright = img.bakeOrientation(decoded);
  final side = upright.width < upright.height ? upright.width : upright.height;
  final square = img.copyCrop(
    upright,
    x: (upright.width - side) ~/ 2,
    y: (upright.height - side) ~/ 2,
    width: side,
    height: side,
  );
  final small = side > kPhotoSize
      ? img.copyResize(
          square,
          width: kPhotoSize,
          height: kPhotoSize,
          interpolation: img.Interpolation.average,
        )
      : square;
  return base64Encode(img.encodeJpg(small, quality: 82));
}

final _decoded = <String, Uint8List>{};

/// The photo's JPEG bytes, decoded once and reused.
Uint8List? photoBytes(AthletePhoto? p) {
  if (p == null || p.jpegBase64.isEmpty) return null;
  final key = '${p.syncId}:${p.changedAt}';
  return _decoded[key] ??= base64Decode(p.jpegBase64);
}

/// Lets the coach pick, change or remove an athlete's photo.
Future<void> editAthletePhoto(BuildContext context, Athlete athlete) async {
  final db = AppScope.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final has = await db.photoFor(athlete.id) != null;
  if (!context.mounted) return;
  final choice = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    backgroundColor: AppColors.surface,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            key: const Key('photo-choose'),
            leading: Icon(
              Icons.photo_library_outlined,
              color: AppColors.accent,
            ),
            title: Text(has ? 'Change photo' : 'Add a photo'),
            subtitle: const Text(
              'Pick a picture from this device. It stays on your devices.',
            ),
            onTap: () => Navigator.of(ctx).pop('choose'),
          ),
          if (has)
            ListTile(
              key: const Key('photo-remove'),
              leading: Icon(Icons.delete_outline, color: AppColors.danger),
              title: const Text('Remove photo'),
              onTap: () => Navigator.of(ctx).pop('remove'),
            ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
  if (choice == 'remove') {
    await db.clearPhoto(athlete.id);
    return;
  }
  if (choice != 'choose') return;
  final Uint8List bytes;
  try {
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Pick a photo of ${athlete.firstName}',
      type: FileType.image,
    );
    if (picked == null) return;
    bytes = await picked.readAsBytes();
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Could not open: $e')));
    return;
  }
  final small = await compute(shrinkPhoto, bytes);
  if (small == null) {
    messenger.showSnackBar(
      const SnackBar(
        content: Text("That file isn't a picture the app can open."),
      ),
    );
    return;
  }
  await db.setPhoto(athlete.id, small);
}
