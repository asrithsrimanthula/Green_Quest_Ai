import 'web_image_picker.dart';

Future<PickedImageFile?> pickImageFileImpl() async {
  // Non-web platforms can integrate image_picker when targeting mobile natively.
  return null;
}
