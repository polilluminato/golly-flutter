import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_local_ai/chat/chat_models.dart';
import 'package:flutter_local_ai/chat/chat_repository.dart';
import 'package:flutter_local_ai/chat/image_store.dart';
import 'package:flutter_local_ai/data/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

import '../data/migration_test.dart' show uuidV4;

void main() {
  late Directory dir;
  late AppDatabase db;
  late ImageStore images;
  late ChatRepository repo;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('chat');
    db = AppDatabase(NativeDatabase.memory());
    images = ImageStore(Directory('${dir.path}/images'));
    repo = ChatRepository(db, images);
  });

  tearDown(() async {
    await db.close();
    dir.deleteSync(recursive: true);
  });

  Future<String> savedImage(String name) async {
    final image = File('${images.root.path}/$name')..createSync(recursive: true);
    image.writeAsBytesSync([1, 2, 3]);
    return image.path;
  }

  test('deleting a conversation removes messages, image rows and image files', () async {
    final id = await repo.createConversation('Prova');
    final path = await savedImage('a.jpg');
    await repo.addMessage(conversationId: id, role: ChatRole.user, body: 'ciao', imagePaths: [path]);
    await repo.deleteConversation(id);
    expect(await repo.loadMessages(id), isEmpty);
    expect(await db.select(db.messageImages).get(), isEmpty);
    expect(File(path).existsSync(), isFalse);
  });

  test('watchConversations orders by updatedAt desc and addMessage bumps updatedAt', () async {
    final first = await repo.createConversation('Prima');
    await repo.createConversation('Seconda');
    await repo.addMessage(conversationId: first, role: ChatRole.user, body: 'su');
    final list = await repo.watchConversations().first;
    expect(list.map((c) => c.title), ['Prima', 'Seconda']);
  });

  test('renameConversation changes title', () async {
    final id = await repo.createConversation('Vecchio');
    await repo.renameConversation(id, 'Nuovo');
    expect((await repo.watchConversations().first).single.title, 'Nuovo');
  });

  test('messages keep order, role and image paths; updateMessageBody edits text', () async {
    final id = await repo.createConversation('C');
    final path = await savedImage('b.png');
    await repo.addMessage(conversationId: id, role: ChatRole.user, body: 'domanda', imagePaths: [path]);
    final reply = await repo.addMessage(conversationId: id, role: ChatRole.model, body: '');
    await repo.updateMessageBody(reply, 'risposta');
    final messages = await repo.loadMessages(id);
    expect(messages.map((m) => (m.role, m.body)), [(ChatRole.user, 'domanda'), (ChatRole.model, 'risposta')]);
    expect(messages.first.imagePaths, [path]);
  });

  test('toEdgeAiHistory skips missing image files and keeps the text', () async {
    final message = ChatMessage(id: 1, role: ChatRole.user, body: 'guarda', imagePaths: ['${dir.path}/nope.jpg'], createdAt: DateTime(2026));
    final history = await toEdgeAiHistory([message]);
    expect(history.single.text, 'guarda');
    expect(history.single.hasImage, isFalse);
  });

  test('toEdgeAiHistory maps roles to isUser and loads images', () async {
    final path = await savedImage('c.jpg');
    final history = await toEdgeAiHistory([
      ChatMessage(id: 1, role: ChatRole.user, body: 'q', imagePaths: [path], createdAt: DateTime(2026)),
      ChatMessage(id: 2, role: ChatRole.model, body: 'a', imagePaths: const [], createdAt: DateTime(2026)),
    ]);
    expect(history.map((m) => m.isUser), [true, false]);
    expect(history.first.hasImage, isTrue);
  });

  test('createConversation assigns a v4 uuid exposed by watchConversations and conversation', () async {
    final id = await repo.createConversation('primo');
    final uuid = (await repo.watchConversations().first).single.uuid;

    expect(uuid, matches(uuidV4));
    expect((await repo.conversation(id))!.uuid, uuid);

    final otherId = await repo.createConversation('secondo');
    expect((await repo.conversation(otherId))!.uuid, isNot(uuid));
  });
}
