import 'package:flutter_local_ai/diagnostics/diagnostics_screen.dart';
import 'package:flutter_local_ai/llm/generation_metrics.dart';
import 'package:flutter_local_ai/llm/llm_service.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_app.dart';

class FixedLlm extends LlmViewModel {
  FixedLlm(this.fixed);
  final LlmState fixed;
  @override
  LlmState build() => fixed;
}

void main() {
  const info = LoadedModelInfo(modelFileName: 'gemma-4-E4B-it.litertlm', isGpu: true);

  testWidgets('shows model, backend and last metrics in Italian format', (tester) async {
    const metrics = GenerationMetrics(
      timeToFirstToken: Duration(milliseconds: 1500),
      tokenCount: 120,
      total: Duration(milliseconds: 7500),
    );
    await pumpApp(tester, const DiagnosticsScreen(),
        overrides: [llmViewModelProvider.overrideWith(() => FixedLlm(const LlmState.ready(info, metrics)))]);
    expect(find.text('gemma-4-E4B-it.litertlm'), findsOneWidget);
    expect(find.text('GPU'), findsOneWidget);
    expect(find.text('1,5 s'), findsOneWidget);
    expect(find.text('20,0 token/s'), findsOneWidget);
  });

  testWidgets('without metrics shows dashes', (tester) async {
    await pumpApp(tester, const DiagnosticsScreen(),
        overrides: [llmViewModelProvider.overrideWith(() => FixedLlm(const LlmState.ready(info, null)))]);
    expect(find.text('–'), findsNWidgets(2));
  });
}
