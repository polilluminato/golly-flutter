import 'package:flutter_local_ai/llm/generation_metrics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tokens per second excludes time to first token', () {
    const m = GenerationMetrics(
      timeToFirstToken: Duration(seconds: 2),
      tokenCount: 100,
      total: Duration(seconds: 12),
    );
    expect(m.tokensPerSecond, 10.0);
  });

  test('zero tokens gives zero speed', () {
    const m = GenerationMetrics(timeToFirstToken: Duration.zero, tokenCount: 0, total: Duration.zero);
    expect(m.tokensPerSecond, 0.0);
  });

  test('recorder counts tokens and measures time to first token', () async {
    final recorder = MetricsRecorder()..start();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    recorder
      ..onToken()
      ..onToken();
    final m = recorder.finish();
    expect(m.tokenCount, 2);
    expect(m.timeToFirstToken, greaterThanOrEqualTo(const Duration(milliseconds: 20)));
    expect(m.total, greaterThanOrEqualTo(m.timeToFirstToken));
  });
}
