import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'web_image_picker.dart';

Future<PickedImageFile?> pickImageFileImpl() async {
  final completer = Completer<PickedImageFile?>();
  final input = web.document.createElement('input') as web.HTMLInputElement
    ..type = 'file'
    ..accept = 'image/jpeg,image/png,image/webp';

  void finish(PickedImageFile? result) {
    if (!completer.isCompleted) {
      completer.complete(result);
    }
    input.remove();
  }

  input.onChange.listen((_) {
    final files = input.files;
    if (files == null || files.length == 0) {
      finish(null);
      return;
    }
    final file = files.item(0);
    if (file == null) {
      finish(null);
      return;
    }
    final reader = web.FileReader();
    reader.onLoadEnd.listen((_) {
      final result = reader.result;
      if (result == null) {
        finish(null);
        return;
      }
      try {
        final arrayBuffer = result as JSArrayBuffer;
        final bytes = Uint8List.view(arrayBuffer.toDart);
        final rawType = file.type.isNotEmpty ? file.type : 'image/jpeg';
        finish(
          PickedImageFile(
            name: file.name.isNotEmpty ? file.name : 'evidence.jpg',
            contentType: rawType,
            bytes: bytes,
          ),
        );
      } catch (_) {
        finish(null);
      }
    });
    reader.onerror = ((web.Event _) => finish(null)).toJS;
    reader.readAsArrayBuffer(file);
  });

  // Safety timeout if dialog is dismissed without change event.
  Timer(const Duration(minutes: 2), () => finish(null));

  input.style.display = 'none';
  web.document.body?.append(input);
  input.click();
  return completer.future;
}
