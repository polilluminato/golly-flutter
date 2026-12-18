import 'dart:io';

import 'package:image_picker/image_picker.dart';

bool get canTakePhoto => Platform.isAndroid;

/// Gallery/file dialog everywhere; camera only on Android.
Future<List<String>> pickImagePaths({required bool fromCamera}) async {
  final picker = ImagePicker();
  if (fromCamera) {
    final photo = await picker.pickImage(source: ImageSource.camera);
    return photo == null ? const [] : [photo.path];
  }
  final images = await picker.pickMultiImage();
  return [for (final image in images) image.path];
}
