import 'dart:io';

import 'package:drift/native.dart';
import 'package:golly/chat/active_generation.dart';
import 'package:golly/chat/chat_repository.dart';
import 'package:golly/chat/conversation_view_model.dart';
import 'package:golly/chat/image_store.dart';
import 'package:golly/data/database/app_database.dart';
import 'package:golly/data/providers/database_provider.dart';
import 'package:golly/chat/new_chat_screen.dart';
import 'package:golly/llm/llm_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';
import 'chat_screen_test.dart' show FixedLlm, ready;

class FixedActive extends ActiveGeneration {
  FixedActive(this.fixed);
  final int? fixed;
  @override
  int? build() => fixed;
}

class FailingRepository extends ChatRepository {
  FailingRepository(super.db, super.images);
  @override
  Future<int> createConversation(String title) async => throw StateError('disk full');
}

class FailingConversation extends ConversationViewModel {
  @override
  Future<ConversationState> build(int conversationId) async => throw StateError('db closed');
}

Future<void> pumpNewChat(
  WidgetTester tester, {
  required LlmState llm,
  int? active,
  ChatRepository? repository,
  bool isChatFailing = false,
}) async {
  await pumpApp(
    tester,
    const NewChatScreen(),
    overrides: [
      if (repository != null) chatRepositoryProvider.overrideWithValue(repository),
      if (isChatFailing) conversationViewModelProvider.overrideWith2((_) => FailingConversation()),
      llmViewModelProvider.overrideWith(() => FixedLlm(llm)),
      activeGenerationProvider.overrideWith(() => FixedActive(active)),
    ],
  );
  await tester.pump();
}

VoidCallback? sendAction(WidgetTester tester) =>
    tester.widget<IconButton>(find.widgetWithIcon(IconButton, Icons.arrow_upward)).onPressed;

void main() {
  testWidgets('send disabled when text is blank', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true));
    await tester.enterText(find.byType(TextField), '   ');
    await tester.pump();
    expect(sendAction(tester), isNull);
  });

  testWidgets('send enabled with text and model ready', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true));
    await tester.enterText(find.byType(TextField), 'ciao');
    await tester.pump();
    expect(sendAction(tester), isNotNull);
  });

  testWidgets('while loading, Golly wakes up and the field is disabled', (tester) async {
    await pumpNewChat(tester, llm: const LlmState.loading());
    expect(find.text('Golly si sta svegliando…'), findsOneWidget);
    expect(find.text('Di cosa vuoi parlare?'), findsNothing);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
    expect(sendAction(tester), isNull);
  });

  testWidgets('load failure offers retry', (tester) async {
    await pumpNewChat(tester, llm: const LlmState.failed('oom'));
    expect(find.widgetWithText(FilledButton, 'Riprova'), findsOneWidget);
    expect(find.text('oom'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('send disabled while another chat generates', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true), active: 7);
    await tester.enterText(find.byType(TextField), 'ciao');
    await tester.pump();
    expect(sendAction(tester), isNull);
  });

  testWidgets('shows mascot and greeting', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true));
    expect(find.image(const AssetImage('assets/mascotte/golly.png')), findsOneWidget);
    expect(find.text('Di cosa vuoi parlare?'), findsOneWidget);
  });

  group('when starting fails', () {
    late AppDatabase db;
    late ImageStore images;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      images = ImageStore(Directory.systemTemp.createTempSync('new'));
    });
    tearDown(() => db.close());

    Future<void> send(WidgetTester tester) async {
      await tester.enterText(find.byType(TextField), 'ciao');
      await tester.pump();
      await tester.tap(find.widgetWithIcon(IconButton, Icons.arrow_upward));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }

    testWidgets('if the conversation cannot be created, the text comes back with a message', (tester) async {
      await pumpNewChat(tester, llm: ready(isGpu: true), repository: FailingRepository(db, images));
      await send(tester);
      expect(find.widgetWithText(TextField, 'ciao'), findsOneWidget);
      expect(find.text('Non è stato possibile iniziare la chat. Riprova.'), findsOneWidget);
    });

    testWidgets('if the chat cannot be opened, the empty conversation is removed and the text comes back', (
      tester,
    ) async {
      final repo = ChatRepository(db, images);
      await pumpNewChat(tester, llm: ready(isGpu: true), repository: repo, isChatFailing: true);
      await send(tester);
      expect(find.widgetWithText(TextField, 'ciao'), findsOneWidget);
      expect(await tester.runAsync(() => repo.watchConversations().first), isEmpty);
    });
  });
}
