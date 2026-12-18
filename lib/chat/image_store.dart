import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// Copies attached images into the app data folder so they outlive the picker's temp files.
class ImageStore {
  ImageStore(this.root);
  final Directory root;

  Future<String> save(String sourcePath) async {
    await root.create(recursive: true);
    final target = p.join(root.path, '${const Uuid().v4()}${p.extension(sourcePath).toLowerCase()}');
    await File(sourcePath).copy(target);
    return target;
  }

  Future<void> deleteAll(List<String> paths) async {
    for (final path in paths) {
      final file = File(path);
      if (await file.exists()) await file.delete();
    }
  }
}
