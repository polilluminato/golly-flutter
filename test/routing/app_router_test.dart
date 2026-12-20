import 'package:flutter_local_ai/app/localization.dart';
import 'package:flutter_local_ai/chat/active_generation.dart';
import 'package:flutter_local_ai/chat/chat_screen.dart';
import 'package:flutter_local_ai/chat/conversation_view_model.dart';
import 'package:flutter_local_ai/chat/conversations_screen.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
import 'package:flutter_local_ai/routing/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../chat/chat_screen_test.dart' show FixedConversation, FixedLlm, ready;
import '../chat/conversations_screen_test.dart' show twoChats;
import '../chat/new_chat_screen_test.dart' show FixedActive;
import '../helpers/pump_app.dart' show settle;

Future<void> setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 800);
  await settle(tester);
}

void main() {
  testWidgets('resizing across 600dp with the real routes keeps the open chat and its draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    final router = GoRouter(initialLocation: Routes.conversation(1), routes: appRoutes);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        llmViewModelProvider.overrideWith(() => FixedLlm(ready(isGpu: true))),
        activeGenerationProvider.overrideWith(() => FixedActive(null)),
        conversationsProvider.overrideWith((_) => Stream.value(twoChats)),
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
    await settle(tester);
    expect(find.byType(ConversationsScreen), findsNothing);
    await tester.enterText(find.byType(TextField), 'bozza');

    await setWidth(tester, 1000);
    expect(tester.widget<ConversationsScreen>(find.byType(ConversationsScreen)).selectedId, 1);
    expect(find.widgetWithText(TextField, 'bozza'), findsOneWidget);

    await setWidth(tester, 400);
    expect(find.byType(ConversationsScreen), findsNothing);
    expect(find.byType(ChatScreen), findsOneWidget);
    expect(find.widgetWithText(TextField, 'bozza'), findsOneWidget);
    expect(router.state.uri.path, '/conversations/1');
  });
}
