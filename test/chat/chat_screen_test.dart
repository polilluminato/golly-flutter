import 'package:golly/chat/chat_screen.dart';
import 'package:golly/chat/conversation_view_model.dart';
import 'package:golly/chat/widgets/leave_generation_guard.dart';
import 'package:golly/chat/widgets/message_bubble.dart';
import 'package:golly/chat/widgets/thinking_indicator.dart';
import 'package:golly/llm/llm_service.dart';
import 'package:golly/llm/llm_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

class FixedConversation extends ConversationViewModel {
  FixedConversation(this.fixed);
  final ConversationState fixed;
  @override
  Future<ConversationState> build(int conversationId) async => fixed;
}

class FixedLlm extends LlmViewModel {
  FixedLlm(this.fixed);
  final LlmState fixed;
  @override
  LlmState build() => fixed;
}

LlmState ready({required bool isGpu}) =>
    LlmState.ready(LoadedModelInfo(modelFileName: 'm.litertlm', isGpu: isGpu), null);

Future<void> pumpChat(
  WidgetTester tester, {
  required ConversationState conversation,
  required LlmState llm,
  bool isEmbedded = false,
}) async {
  await pumpApp(
    tester,
    ChatScreen(conversationId: 1, isEmbedded: isEmbedded),
    overrides: [
      conversationViewModelProvider.overrideWith2((_) => FixedConversation(conversation)),
      llmViewModelProvider.overrideWith(() => FixedLlm(llm)),
    ],
  );
  await tester.pump();
}

void main() {
  const idle = ConversationState(title: 'Prova', uuid: 'u', messages: []);

  testWidgets('while generating, send is replaced by stop', (tester) async {
    await pumpChat(tester, conversation: idle.copyWith(isGenerating: true, streamingText: 'sto'), llm: ready(isGpu: true));
    expect(find.byTooltip('Invia'), findsNothing);
    expect(find.byTooltip('Interrompi'), findsOneWidget);
    expect(find.text('sto'), findsOneWidget);
  });

  testWidgets('cpu backend shows the slow-answers banner', (tester) async {
    await pumpChat(tester, conversation: idle, llm: ready(isGpu: false));
    expect(find.textContaining('CPU'), findsOneWidget);
  });

  testWidgets('gpu backend shows no banner', (tester) async {
    await pumpChat(tester, conversation: idle, llm: ready(isGpu: true));
    expect(find.textContaining('CPU'), findsNothing);
    expect(find.byTooltip('Invia'), findsOneWidget);
  });

  testWidgets('model load failure offers retry', (tester) async {
    await pumpChat(tester, conversation: idle, llm: const LlmState.failed('oom'));
    expect(find.widgetWithText(FilledButton, 'Riprova'), findsOneWidget);
    expect(find.text('oom'), findsOneWidget);
  });

  testWidgets('while the model loads, Golly wakes up', (tester) async {
    await pumpChat(tester, conversation: idle, llm: const LlmState.loading());
    expect(find.text('Golly si sta svegliando…'), findsOneWidget);
  });

  testWidgets('embedded chat (wide) still guards leaving while generating', (tester) async {
    await pumpChat(tester, conversation: idle.copyWith(isGenerating: true), llm: ready(isGpu: true), isEmbedded: true);
    expect(tester.widget<LeaveGenerationGuard>(find.byType(LeaveGenerationGuard)).isGenerating, isTrue);
  });

  for (final text in ['', '\n ']) {
    testWidgets('before the first word (${text.length} blank chars) the spark replaces the bubble', (tester) async {
      await pumpChat(tester, conversation: idle.copyWith(isGenerating: true, streamingText: text), llm: ready(isGpu: true));
      expect(find.byType(ThinkingIndicator), findsOneWidget);
      expect(find.byType(MessageBubble), findsNothing);
    });
  }

  testWidgets('the first word replaces the spark with the bubble', (tester) async {
    await pumpChat(tester, conversation: idle.copyWith(isGenerating: true, streamingText: 'sto'), llm: ready(isGpu: true));
    expect(find.byType(ThinkingIndicator), findsNothing);
    expect(find.byType(MessageBubble), findsOneWidget);
  });

  testWidgets('a generation that ended without text leaves no spark', (tester) async {
    await pumpChat(tester, conversation: idle.copyWith(hasGenerationError: true), llm: ready(isGpu: true));
    expect(find.byType(ThinkingIndicator), findsNothing);
  });
}
