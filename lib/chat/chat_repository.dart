import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_edge_ai/flutter_edge_ai.dart' show Message;
import 'package:uuid/uuid.dart';

import '../data/database/app_database.dart';
import 'chat_models.dart';
import 'image_store.dart';

class ChatRepository {
  ChatRepository(this._db, this._images);
  final AppDatabase _db;
  final ImageStore _images;

  Stream<List<ConversationSummary>> watchConversations() {
    final query = _db.select(_db.conversations)..orderBy([(c) => OrderingTerm.desc(c.updatedAt)]);
    return query.watch().map(
      (rows) => [for (final r in rows) _toSummary(r)],
    );
  }

  Future<int> createConversation(String title) {
    final now = DateTime.now();
    return _db.into(_db.conversations).insert(
      ConversationsCompanion.insert(title: title, uuid: const Uuid().v4(), createdAt: now, updatedAt: now),
    );
  }

  Future<ConversationSummary?> conversation(int id) async {
    final row = await (_db.select(_db.conversations)..where((c) => c.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toSummary(row);
  }

  ConversationSummary _toSummary(Conversation r) =>
      ConversationSummary(id: r.id, title: r.title, uuid: r.uuid, updatedAt: r.updatedAt);

  Future<void> renameConversation(int id, String title) =>
      (_db.update(_db.conversations)..where((c) => c.id.equals(id))).write(ConversationsCompanion(title: Value(title)));

  /// Deletes rows (cascade) and the image files they point to.
  Future<void> deleteConversation(int id) async {
    final paths = [for (final m in await loadMessages(id)) ...m.imagePaths];
    await (_db.delete(_db.conversations)..where((c) => c.id.equals(id))).go();
    await _images.deleteAll(paths);
  }

  Stream<List<ChatMessage>> watchMessages(int conversationId) =>
      _messagesQuery(conversationId).watch().asyncMap((_) => loadMessages(conversationId));

  Future<List<ChatMessage>> loadMessages(int conversationId) async {
    final rows = await _messagesQuery(conversationId).get();
    return Future.wait(rows.map(_toChatMessage));
  }

  Future<int> addMessage({
    required int conversationId,
    required ChatRole role,
    required String body,
    List<String> imagePaths = const [],
  }) {
    return _db.transaction(() async {
      final now = DateTime.now();
      final id = await _db.into(_db.messages).insert(
        MessagesCompanion.insert(conversationId: conversationId, role: role.name, body: body, createdAt: now),
      );
      for (final (i, path) in imagePaths.indexed) {
        await _db.into(_db.messageImages).insert(MessageImagesCompanion.insert(messageId: id, path: path, position: i));
      }
      await (_db.update(_db.conversations)..where((c) => c.id.equals(conversationId)))
          .write(ConversationsCompanion(updatedAt: Value(now)));
      return id;
    });
  }

  Future<void> updateMessageBody(int messageId, String body) =>
      (_db.update(_db.messages)..where((m) => m.id.equals(messageId))).write(MessagesCompanion(body: Value(body)));

  SimpleSelectStatement<$MessagesTable, MessageRow> _messagesQuery(int conversationId) =>
      _db.select(_db.messages)
        ..where((m) => m.conversationId.equals(conversationId))
        ..orderBy([(m) => OrderingTerm.asc(m.id)]);

  Future<ChatMessage> _toChatMessage(MessageRow row) async {
    final imageQuery = _db.select(_db.messageImages)
      ..where((i) => i.messageId.equals(row.id))
      ..orderBy([(i) => OrderingTerm.asc(i.position)]);
    final images = await imageQuery.get();
    return ChatMessage(
      id: row.id,
      role: ChatRole.values.byName(row.role),
      body: row.body,
      imagePaths: [for (final i in images) i.path],
      createdAt: row.createdAt,
    );
  }
}

/// Converts stored messages into flutter_edge_ai history; unreadable images are skipped.
Future<List<Message>> toEdgeAiHistory(List<ChatMessage> messages) async {
  final history = <Message>[];
  for (final m in messages) {
    final images = await _readExisting(m.imagePaths);
    final isUser = m.role == ChatRole.user;
    history.add(images.isEmpty
        ? Message.text(text: m.body, isUser: isUser)
        : Message.withImages(text: m.body, imageBytes: images, isUser: isUser));
  }
  return history;
}

Future<List<Uint8List>> _readExisting(List<String> paths) async {
  final bytes = <Uint8List>[];
  for (final path in paths) {
    final file = File(path);
    if (await file.exists()) bytes.add(await file.readAsBytes());
  }
  return bytes;
}
