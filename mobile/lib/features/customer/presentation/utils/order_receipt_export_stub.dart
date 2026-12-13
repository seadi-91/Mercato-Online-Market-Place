import 'dart:typed_data';

/// Platform exporter stub (used on Web or unsupported runtimes).
Future<String> savePdfBytes(
  Uint8List bytes,
  String filename, {
  bool openAfterSave = false,
}) async {
  return filename;
}
