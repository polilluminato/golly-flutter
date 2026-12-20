import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_local_ai/data/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

final RegExp uuidV4 = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');

void main() {
  test('existing conversations get distinct v4 uuids', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(
            'CREATE TABLE conversations (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, '
            'created_at TEXT NOT NULL, updated_at TEXT NOT NULL)',
          );
          raw.execute(
            "INSERT INTO conversations (title, created_at, updated_at) VALUES ('A', '2026-01-01T00:00:00.000Z', '2026-01-01T00:00:00.000Z'), ('B', '2026-01-01T00:00:00.000Z', '2026-01-01T00:00:00.000Z')",
          );
          raw.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(db.close);

    final rows = await (db.select(db.conversations)..orderBy([(c) => OrderingTerm.asc(c.id)])).get();

    expect(rows.map((r) => r.title), ['A', 'B']);
    for (final r in rows) {
      expect(r.uuid, matches(uuidV4));
    }
    expect(rows[0].uuid, isNot(rows[1].uuid));
  });
}
