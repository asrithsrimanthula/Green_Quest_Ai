import 'dart:typed_data';

import 'web_image_picker_stub.dart'
    if (dart.library.js_interop) 'web_image_picker_web.dart'
    as impl;

/// Picked image payload ready for preview and Serverpod Cloud Storage upload.
class PickedImageFile {
  final String name;
  final String contentType;
  final Uint8List bytes;

  const PickedImageFile({
    required this.name,
    required this.contentType,
    required this.bytes,
  });
}

/// Opens a native image picker dialog and returns the selected image bytes,
/// or null if the user cancelled or the file is invalid.
Future<PickedImageFile?> pickImageFile() => impl.pickImageFileImpl();
