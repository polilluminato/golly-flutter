import 'package:drift/drift.dart';

import 'conversations.dart';

@DataClassName('MessageRow')
class Messages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get conversationId => integer().references(Conversations, #id, onDelete: KeyAction.cascade)();

  /// 'user' or 'model' (ChatRole.name).
  TextColumn get role => text()();
  TextColumn get body => text()();
  DateTimeColumn get createdAt => dateTime()();
}
