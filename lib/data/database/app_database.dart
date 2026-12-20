import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'tables/conversations.dart';
import 'tables/message_images.dart';
import 'tables/messages.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Conversations, Messages, MessageImages])
class AppDatabase extends _$AppDatabase {
  // In the app support folder (not drift's default, Documents): the app's data stays in one place of its own.
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'app',
              native: const DriftNativeOptions(databaseDirectory: getApplicationSupportDirectory),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) await _addConversationUuids();
    },
    beforeOpen: (_) async => customStatement('PRAGMA foreign_keys = ON'),
  );

  /// v2: every conversation gets its own uuid v4, used to draw its avatar.
  /// One transaction, as drift does not wrap onUpgrade; and idempotent, as drift saves the version only afterwards.
  Future<void> _addConversationUuids() => transaction(() async {
    final columns = await customSelect('PRAGMA table_info(conversations)').get();
    if (!columns.any((c) => c.read<String>('name') == 'uuid')) {
      await customStatement("ALTER TABLE conversations ADD COLUMN uuid TEXT NOT NULL DEFAULT ''");
    }
    final rows = await customSelect("SELECT id FROM conversations WHERE uuid = ''").get();
    for (final row in rows) {
      await customStatement('UPDATE conversations SET uuid = ? WHERE id = ?', [const Uuid().v4(), row.read<int>('id')]);
    }
  });
}
