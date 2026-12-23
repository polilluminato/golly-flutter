import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:golly/chat/chat_models.dart';
import 'package:golly/chat/chat_repository.dart';
import 'package:golly/chat/conversation_view_model.dart';
import 'package:golly/chat/image_store.dart';
import 'package:golly/data/database/app_database.dart';
import 'package:golly/data/providers/database_provider.dart';
import 'package:golly/llm/llm_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_llm.dart';

void main() {
  late Directory dir;
  late AppDatabase db;
  late ChatRepository repo;
  late FakeLlmService llm;
  late ProviderContainer container;
  late int conversationId;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('vm');
    db = AppDatabase(NativeDatabase.memory());
    repo = ChatRepository(db, ImageStore(dir));
    llm = FakeLlmService();
    conversationId = await repo.createConversation('C');
    container = ProviderContainer.test(
      overrides: [chatRepositoryProvider.overrideWithValue(repo), llmServiceProvider.overrideWithValue(llm)],
    );
  });

  tearDown(() async {
    await db.close();
    dir.deleteSync(recursive: true);
  });

  ConversationViewModel vm() => container.read(conversationViewModelProvider(conversationId).notifier);
  Future<ConversationState> current() => container.read(conversationViewModelProvider(conversationId).future);

  Future<void> pump() => Future<void>.delayed(Duration.zero);

  test('send persists user message then model reply', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply
      ..add('Buon')
      ..add('giorno');
    await llm.chat.reply.close();
    await sending;
    final messages = await repo.loadMessages(conversationId);
    expect(messages.map((m) => (m.role, m.body)), [(ChatRole.user, 'ciao'), (ChatRole.model, 'Buongiorno')]);
    expect((await current()).isGenerating, isFalse);
  });

  test('stop keeps the partial reply and saves it', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply.add('Parz');
    await pump();
    await vm().stop();
    await sending;
    expect((await repo.loadMessages(conversationId)).last.body, 'Parz');
  });

  test('a reply of only blanks is not saved', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply.add('\n ');
    await pump();
    await vm().stop();
    await sending;
    expect((await repo.loadMessages(conversationId)).map((m) => m.body), ['ciao']);
    final state = await current();
    expect(state.isGenerating, isFalse);
    expect(state.hasGenerationError, isFalse);
  });

  test('a reply that ends blank on its own reports the error', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply.add('\n ');
    await llm.chat.reply.close();
    await sending;
    expect((await current()).hasGenerationError, isTrue);
  });

  test('stop while the chat is still opening sends nothing, and the next message works', () async {
    final gate = llm.openGate = Completer<void>();
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final stopped = vm().send('uno');
    await pump();
    await vm().stop();
    gate.complete();
    await pump();
    expect(llm.chat.sentTexts, isEmpty);
    await stopped;
    final state = await current();
    expect(state.isGenerating, isFalse);
    expect(state.hasGenerationError, isFalse);

    final sending = vm().send('due');
    await pump();
    llm.chat.reply.add('ok');
    await llm.chat.reply.close();
    await sending;
    expect((await repo.loadMessages(conversationId)).map((m) => m.body), ['uno', 'due', 'ok']);
  });

  test('send is ignored while generating', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('uno');
    await pump();
    await vm().send('due');
    expect(llm.chat.sentTexts, ['uno']);
    await llm.chat.reply.close();
    await sending;
    expect((await repo.loadMessages(conversationId)).where((m) => m.role == ChatRole.user), hasLength(1));
  });

  test('delete during generation stops first', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('uno');
    await pump();
    await vm().deleteConversation();
    await sending;
    expect(llm.chat.calls.first, 'stop');
    expect(await repo.watchConversations().first, isEmpty);
  });

  test('reopening a conversation replays history into openChat', () async {
    await repo.addMessage(conversationId: conversationId, role: ChatRole.user, body: 'prima');
    await repo.addMessage(conversationId: conversationId, role: ChatRole.model, body: 'risposta');
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('dopo');
    await pump();
    await llm.chat.reply.close();
    await sending;
    expect(llm.openedWith.single.map((m) => m.text), ['prima', 'risposta']);
  });

  test('empty text without images is not sent', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    await vm().send('   ');
    expect(llm.chat.sentTexts, isEmpty);
  });

  test('a failure before streaming unlocks the chat and reports the error', () async {
    llm.openChatError = Exception('session');
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    await vm().send('ciao');
    final state = await current();
    expect(state.isGenerating, isFalse);
    expect(state.hasGenerationError, isTrue);
  });

  test('leaving the chat mid-generation saves the partial reply without throwing', () async {
    final sub = container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply.add('Parz');
    await pump();
    sub.close();
    await pump();
    await pump();
    await sending;
    expect((await repo.loadMessages(conversationId)).last.body, 'Parz');
  });

  test('renameConversation updates the open chat and the stored title', () async {
    container.listen(conversationViewModelProvider(conversationId), (_, _) {});
    await current();
    await vm().renameConversation('Nuovo titolo');
    expect((await current()).title, 'Nuovo titolo');
    expect((await repo.conversation(conversationId))!.title, 'Nuovo titolo');
  });
}
