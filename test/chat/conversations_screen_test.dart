import 'package:flutter_boring_avatars/flutter_boring_avatars.dart';
import 'package:flutter_local_ai/chat/active_generation.dart';
import 'package:flutter_local_ai/chat/chat_models.dart';
import 'package:flutter_local_ai/chat/conversation_view_model.dart';
import 'package:flutter_local_ai/chat/conversations_screen.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
import 'package:flutter_local_ai/app/localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';
import 'chat_screen_test.dart' show FixedConversation, FixedLlm;
import 'new_chat_screen_test.dart' show FixedActive;

final List<ConversationSummary> twoChats = [
  ConversationSummary(id: 1, title: 'Uno', uuid: 'u1', updatedAt: DateTime(2026)),
  ConversationSummary(id: 2, title: 'Due', uuid: 'u2', updatedAt: DateTime(2026)),
];

Future<void> pumpList(WidgetTester tester, {required Size size, int? selectedId, int? active}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await pumpApp(
    tester,
    ConversationsScreen(selectedId: selectedId),
    overrides: [
      conversationsProvider.overrideWith((_) => Stream.value(twoChats)),
      activeGenerationProvider.overrideWith(() => FixedActive(active)),
      llmViewModelProvider.overrideWith(() => FixedLlm(const LlmState.loading())),
      conversationViewModelProvider.overrideWith2(
        (_) => FixedConversation(const ConversationState(title: 'Due', uuid: 'u2', messages: [])),
      ),
    ],
  );
  await tester.pump();
}

/// Like pumpAndSettle for screens with an endless spinner: lets route animations finish.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

ListTile tile(WidgetTester tester, String title) => tester.widget<ListTile>(find.widgetWithText(ListTile, title));

void main() {
  testWidgets('wide without selection shows placeholder', (tester) async {
    await pumpList(tester, size: const Size(1000, 800));
    expect(find.text('Seleziona una conversazione'), findsOneWidget);
  });

  testWidgets('narrow shows only list', (tester) async {
    await pumpList(tester, size: const Size(400, 800));
    expect(find.text('Seleziona una conversazione'), findsNothing);
    expect(find.byType(ListTile), findsNWidgets(2));
  });

  testWidgets('rows show boring avatar', (tester) async {
    await pumpList(tester, size: const Size(400, 800));
    expect(find.byType(BoringAvatar), findsNWidgets(2));
  });

  testWidgets('other rows disabled while generating', (tester) async {
    await pumpList(tester, size: const Size(400, 800), active: 1);
    expect(tile(tester, 'Uno').onTap, isNotNull);
    expect(tile(tester, 'Due').onTap, isNull);
  });

  testWidgets('selected row highlighted', (tester) async {
    await pumpList(tester, size: const Size(1000, 800), selectedId: 2);
    expect(tile(tester, 'Due').selected, isTrue);
    expect(tile(tester, 'Uno').selected, isFalse);
  });

  testWidgets('deleting the selected chat from the list deletes it through its view model and clears the pane', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final deleted = <int>[];
    final router = GoRouter(
      initialLocation: '/conversations/2',
      // Flat routes: a single page on the stack, as the popup menu does not take taps over a stacked page in tests.
      routes: [
        GoRoute(path: '/conversations', builder: (_, _) => const ConversationsScreen()),
        GoRoute(
          path: '/conversations/:id',
          builder: (_, state) => ConversationsScreen(selectedId: int.parse(state.pathParameters['id']!)),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        conversationsProvider.overrideWith((_) => Stream.value(twoChats)),
        activeGenerationProvider.overrideWith(() => FixedActive(null)),
        llmViewModelProvider.overrideWith(() => FixedLlm(const LlmState.loading())),
        conversationViewModelProvider.overrideWith2((id) => RecordingConversation(id, deleted)),
      ],
      child: MaterialApp.router(
        locale: appLocale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: const [appLocale],
        routerConfig: router,
      ),
    ));
    await settle(tester);

    await tester.tap(find.descendant(of: find.widgetWithText(ListTile, 'Due'), matching: find.byIcon(Icons.more_vert)));
    await settle(tester);
    await tester.tap(find.text('Elimina'));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Elimina'));
    await settle(tester);

    expect(deleted, [2]);
    expect(router.state.uri.path, '/conversations');
  });
}

class RecordingConversation extends FixedConversation {
  RecordingConversation(int id, this.deleted)
    : super(ConversationState(title: 'C$id', uuid: 'u$id', messages: const []));
  final List<int> deleted;

  @override
  Future<void> deleteConversation() async => deleted.add(conversationId);
}
