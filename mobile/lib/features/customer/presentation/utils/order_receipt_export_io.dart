import 'dart:io';
import 'dart:typed_data';

/// Saves generated PDF receipt bytes to the user's Downloads folder (or system
/// temp fallback) on IO platforms and optionally opens the file in the OS viewer
/// when not running inside automated `flutter test`.
Future<String> savePdfBytes(
  Uint8List bytes,
  String filename, {
  bool openAfterSave = false,
}) async {
  final inTest = Platform.environment.containsKey('FLUTTER_TEST');
  Directory targetDir = Directory.systemTemp;
  final home =
      Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'];
  if (home != null && home.isNotEmpty) {
    final sep = Platform.pathSeparator;
    final downloads = Directory('$home${sep}Downloads');
    final exists = inTest ? downloads.existsSync() : await downloads.exists();
    if (exists) {
      targetDir = downloads;
    }
  }

  final filePath = '${targetDir.path}${Platform.pathSeparator}$filename';
  final file = File(filePath);
  if (inTest) {
    file.writeAsBytesSync(bytes, flush: true);
    return filePath;
  }

  await file.writeAsBytes(bytes, flush: true);
  if (openAfterSave) {
    try {
      if (Platform.isWindows) {
        await Process.start('cmd', ['/c', 'start', '', filePath]);
      } else if (Platform.isMacOS) {
        await Process.start('open', [filePath]);
      } else if (Platform.isLinux) {
        await Process.start('xdg-open', [filePath]);
      }
    } catch (_) {
      // Keep the saved path response valid even if no PDF viewer is registered.
    }
  }

  return filePath;
}
