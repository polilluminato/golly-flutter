import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../chat/chat_repository.dart';
import '../../chat/image_store.dart';
import '../database/app_database.dart';

part 'database_provider.g.dart';

/// Overridden in main() with getApplicationSupportDirectory().
@Riverpod(keepAlive: true)
Directory appSupportDir(Ref ref) => throw UnimplementedError('override appSupportDirProvider in main()');

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
ImageStore imageStore(Ref ref) => ImageStore(Directory(p.join(ref.watch(appSupportDirProvider).path, 'images')));

@Riverpod(keepAlive: true)
ChatRepository chatRepository(Ref ref) => ChatRepository(ref.watch(appDatabaseProvider), ref.watch(imageStoreProvider));
