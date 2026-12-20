import 'package:flutter_local_ai/app/app_shell.dart';
import 'package:flutter_local_ai/app/localization.dart';
import 'package:flutter_local_ai/chat/active_generation.dart';
import 'package:flutter_local_ai/chat/chat_screen.dart';
import 'package:flutter_local_ai/chat/conversation_view_model.dart';
import 'package:flutter_local_ai/chat/conversations_screen.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../chat/chat_screen_test.dart' show FixedConversation, FixedLlm;
import '../chat/new_chat_screen_test.dart' show FixedActive;
import '../helpers/pump_app.dart' show settle;

GoRouter testRouter() => GoRouter(
  initialLocation: '/new',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, state, shell) => AppShell(shell: shell, isNavigationHidden: isChatLocation(state.uri.path)),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: '/new', builder: (_, _) => const Text('ramo nuova'))]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/conversations',
            builder: (_, _) => const Text('ramo lista'),
            routes: [
              GoRoute(
                path: ':id',
                builder: (_, state) => ConversationRoute(conversationId: int.parse(state.pathParameters['id']!)),
              ),
            ],
          ),
        ]),
        StatefulShellBranch(routes: [GoRoute(path: '/settings', builder: (_, _) => const Text('ramo impostazioni'))]),
      ],
    ),
  ],
);

Future<GoRouter> pumpShell(WidgetTester tester, double width, {int? active}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = testRouter();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      llmViewModelProvider.overrideWith(() => FixedLlm(const LlmState.loading())),
      activeGenerationProvider.overrideWith(() => FixedActive(active)),
      conversationsProvider.overrideWith((_) => Stream.value(const [])),
      conversationViewModelProvider.overrideWith2(
        (_) => FixedConversation(const ConversationState(title: 'Uno', uuid: 'u1', messages: [])),
      ),
    ],
    child: MaterialApp.router(
      locale: appLocale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: const [appLocale],
      routerConfig: router,
    ),
  ));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  test('isChatLocation', () {
    expect(isChatLocation('/conversations/3'), isTrue);
    expect(isChatLocation('/conversations'), isFalse);
    expect(isChatLocation('/new'), isFalse);
    expect(isChatLocation('/settings'), isFalse);
  });

  testWidgets('599 wide shows NavigationBar', (tester) async {
    await pumpShell(tester, 599);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('600 wide shows NavigationRail', (tester) async {
    await pumpShell(tester, 600);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('bar hidden on chat location', (tester) async {
    final router = await pumpShell(tester, 400);
    router.go('/conversations/1');
    await settle(tester); // the loading chat spins forever: no pumpAndSettle
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('tapping destination switches branch', (tester) async {
    await pumpShell(tester, 400);
    await tester.tap(find.text('Conversazioni'));
    await tester.pumpAndSettle();
    expect(find.text('ramo lista'), findsOneWidget);
  });

  testWidgets('resize keeps open chat', (tester) async {
    final router = await pumpShell(tester, 400);
    router.go('/conversations/1');
    await settle(tester); // the loading chat spins forever: no pumpAndSettle
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(find.byType(ConversationsScreen), findsNothing);
    tester.view.physicalSize = const Size(1000, 800);
    await settle(tester);
    expect(tester.widget<ConversationsScreen>(find.byType(ConversationsScreen)).selectedId, 1);
  });

  testWidgets('re-tapping Conversazioni during generation keeps the open chat', (tester) async {
    final router = await pumpShell(tester, 1000, active: 1);
    router.go('/conversations/1');
    await settle(tester);
    await tester.tap(find.descendant(of: find.byType(NavigationRail), matching: find.text('Conversazioni')));
    await settle(tester);
    expect(router.state.uri.path, '/conversations/1');
    expect(tester.widget<ConversationsScreen>(find.byType(ConversationsScreen)).selectedId, 1);
  });

  testWidgets('split view follows the 600dp window width even with the rail', (tester) async {
    final router = await pumpShell(tester, 650);
    expect(find.byType(NavigationRail), findsOneWidget);
    router.go('/conversations/1');
    await settle(tester);
    expect(tester.widget<ConversationsScreen>(find.byType(ConversationsScreen)).selectedId, 1);
  });

  testWidgets('split view list shows no back arrow', (tester) async {
    final router = await pumpShell(tester, 1000);
    router.go('/conversations/1');
    await settle(tester);
    expect(find.byType(BackButton), findsNothing);
  });
}
