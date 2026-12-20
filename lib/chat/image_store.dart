import 'dart:io';

/// The folder of images attached to stored messages.
class ImageStore {
  ImageStore(this.root);
  final Directory root;

  Future<void> deleteAll(List<String> paths) async {
    for (final path in paths) {
      final file = File(path);
      if (await file.exists()) await file.delete();
    }
  }
}
