import 'package:file_picker/file_picker.dart';

import 'platform_bridge.dart';

/// Image selection + OCR shared by the task and note forms.
///
/// OCR happens on the device through Android's ML Kit bridge; nothing is
/// uploaded. On platforms without the bridge [recognizeText] returns null so
/// the caller can explain that scanning needs the Android app.
class ScanService {
  const ScanService._();

  /// Opens the system photo picker. Returns null when the user cancels.
  static Future<String?> pickImage() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Choose a page to scan',
      type: FileType.image,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return null;
    return result.files.first.path;
  }

  /// Recognised text, or null when this platform has no OCR bridge.
  static Future<String?> recognizeText(String path) =>
      PlatformBridge.recognizeText(path);
}
