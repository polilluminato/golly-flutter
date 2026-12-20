import 'package:flutter_local_ai/chat/active_generation.dart';
import 'package:flutter_local_ai/chat/new_chat_screen.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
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

Future<void> pumpNewChat(WidgetTester tester, {required LlmState llm, int? active}) async {
  await pumpApp(
    tester,
    const NewChatScreen(),
    overrides: [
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

  testWidgets('send disabled while model not ready', (tester) async {
    await pumpNewChat(tester, llm: const LlmState.loading());
    await tester.enterText(find.byType(TextField), 'ciao');
    await tester.pump();
    expect(sendAction(tester), isNull);
  });

  testWidgets('send disabled while another chat generates', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true), active: 7);
    await tester.enterText(find.byType(TextField), 'ciao');
    await tester.pump();
    expect(sendAction(tester), isNull);
  });

  testWidgets('shows mascot and greeting', (tester) async {
    await pumpNewChat(tester, llm: ready(isGpu: true));
    expect(find.byIcon(Icons.smart_toy_outlined), findsOneWidget);
    expect(find.text('Di cosa vuoi parlare?'), findsOneWidget);
  });
}
