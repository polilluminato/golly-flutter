import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_local_ai/chat/active_generation.dart';
import 'package:flutter_local_ai/chat/chat_repository.dart';
import 'package:flutter_local_ai/chat/conversation_view_model.dart';
import 'package:flutter_local_ai/chat/image_store.dart';
import 'package:flutter_local_ai/data/database/app_database.dart';
import 'package:flutter_local_ai/data/providers/database_provider.dart';
import 'package:flutter_local_ai/llm/llm_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_llm.dart';

void main() {
  late Directory dir;
  late AppDatabase db;
  late FakeLlmService llm;
  late ProviderContainer container;
  late int id;
  late ProviderSubscription<AsyncValue<ConversationState>> sub;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('gen');
    db = AppDatabase(NativeDatabase.memory());
    final repo = ChatRepository(db, ImageStore(dir));
    llm = FakeLlmService();
    id = await repo.createConversation('C');
    container = ProviderContainer.test(
      overrides: [chatRepositoryProvider.overrideWithValue(repo), llmServiceProvider.overrideWithValue(llm)],
    );
    sub = container.listen(conversationViewModelProvider(id), (_, _) {});
    await container.read(conversationViewModelProvider(id).future);
  });

  tearDown(() async {
    await db.close();
    dir.deleteSync(recursive: true);
  });

  ConversationViewModel vm() => container.read(conversationViewModelProvider(id).notifier);
  int? active() => container.read(activeGenerationProvider);
  Future<void> pump() => Future<void>.delayed(Duration.zero);

  test('active while generating, null after completion', () async {
    final sending = vm().send('ciao');
    await pump();
    expect(active(), id);
    llm.chat.reply.add('ok');
    await llm.chat.reply.close();
    await sending;
    expect(active(), isNull);
    await pump(); // let the metrics' model load settle before the container is disposed
  });

  test('null after stream error', () async {
    final sending = vm().send('ciao');
    await pump();
    llm.chat.reply.addError(Exception('boom'));
    await llm.chat.reply.close();
    await sending;
    expect(active(), isNull);
  });

  test('null after stop', () async {
    final sending = vm().send('ciao');
    await pump();
    await vm().stop();
    await sending;
    expect(active(), isNull);
  });

  test('null after dispose mid-generation', () async {
    final notifier = vm();
    final sending = notifier.send('ciao');
    await pump();
    expect(active(), id);
    sub.close();
    await container.pump();
    await sending;
    expect(active(), isNull);
  });

  test('finish for another conversation keeps the active one', () {
    container.read(activeGenerationProvider.notifier).start(1);
    container.read(activeGenerationProvider.notifier).finish(2);
    expect(active(), 1);
  });
}
