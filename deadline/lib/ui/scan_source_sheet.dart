import 'package:flutter/material.dart';

import '../theme.dart';

enum ScanSource { camera, photo }

/// Asks where the page comes from. Returns null when dismissed.
Future<ScanSource?> showScanSourceSheet(BuildContext context) {
  return showModalBottomSheet<ScanSource>(
    context: context,
    backgroundColor: Ink0.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          ListTile(
            leading: Icon(Icons.photo_camera_outlined, color: Ink0.text),
            title: Text('Scan with camera', style: TextStyle(color: Ink0.text)),
            subtitle: Text(
              'Take a picture of a page or note',
              style: TextStyle(color: Ink0.muted, fontSize: 12.5),
            ),
            onTap: () => Navigator.pop(sheetContext, ScanSource.camera),
          ),
          ListTile(
            leading: Icon(Icons.photo_library_outlined, color: Ink0.text),
            title: Text('Choose a photo', style: TextStyle(color: Ink0.text)),
            subtitle: Text(
              'Use a picture already on this device',
              style: TextStyle(color: Ink0.muted, fontSize: 12.5),
            ),
            onTap: () => Navigator.pop(sheetContext, ScanSource.photo),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
