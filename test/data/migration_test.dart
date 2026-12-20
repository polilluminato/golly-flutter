import 'dart:io';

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

  test('a failed upgrade leaves the v1 schema, so the next launch can retry', () async {
    final dir = Directory.systemTemp.createTempSync('mig');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/app.sqlite');
    final first = AppDatabase(NativeDatabase(file, setup: (raw) {
      raw.execute(
        'CREATE TABLE conversations (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, '
        'created_at TEXT NOT NULL, updated_at TEXT NOT NULL)',
      );
      raw.execute("INSERT INTO conversations (title, created_at, updated_at) VALUES ('A', '2026-01-01T00:00:00.000Z', '2026-01-01T00:00:00.000Z')");
      // Simulates a crash halfway: the uuid backfill fails after the column was added.
      raw.execute("CREATE TRIGGER fail_backfill BEFORE UPDATE ON conversations BEGIN SELECT RAISE(ABORT, 'crash'); END");
      raw.execute('PRAGMA user_version = 1');
    }));
    await expectLater(first.select(first.conversations).get(), throwsA(anything));
    await first.close();

    final second = AppDatabase(NativeDatabase(file, setup: (raw) => raw.execute('DROP TRIGGER IF EXISTS fail_backfill')));
    addTearDown(second.close);
    final rows = await second.select(second.conversations).get();
    expect(rows.single.uuid, matches(uuidV4));
  });

  test('upgrade completes when the uuid column exists but the version was not saved', () async {
    final db = AppDatabase(NativeDatabase.memory(setup: (raw) {
      raw.execute(
        'CREATE TABLE conversations (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, '
        "created_at TEXT NOT NULL, updated_at TEXT NOT NULL, uuid TEXT NOT NULL DEFAULT '')",
      );
      raw.execute(
        "INSERT INTO conversations (title, created_at, updated_at, uuid) VALUES "
        "('A', '2026-01-01T00:00:00.000Z', '2026-01-01T00:00:00.000Z', ''), "
        "('B', '2026-01-01T00:00:00.000Z', '2026-01-01T00:00:00.000Z', 'f47ac10b-58cc-4372-a567-0e02b2c3d479')",
      );
      raw.execute('PRAGMA user_version = 1');
    }));
    addTearDown(db.close);

    final rows = await (db.select(db.conversations)..orderBy([(c) => OrderingTerm.asc(c.id)])).get();

    expect(rows[0].uuid, matches(uuidV4));
    expect(rows[1].uuid, 'f47ac10b-58cc-4372-a567-0e02b2c3d479');
  });
}
