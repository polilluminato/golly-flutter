import 'package:freezed_annotation/freezed_annotation.dart';

part 'generation_metrics.freezed.dart';

@freezed
abstract class GenerationMetrics with _$GenerationMetrics {
  const GenerationMetrics._();
  const factory GenerationMetrics({
    required Duration timeToFirstToken,
    required int tokenCount,
    required Duration total,
  }) = _GenerationMetrics;

  /// Decode speed: tokens over the time after the first one arrived.
  double get tokensPerSecond {
    final seconds = (total - timeToFirstToken).inMicroseconds / Duration.microsecondsPerSecond;
    return seconds <= 0 ? 0 : tokenCount / seconds;
  }
}

/// shortcut: one streamed chunk counts as one token; switch to the engine's
/// token count if flutter_edge_ai exposes one and the numbers look off.
class MetricsRecorder {
  final Stopwatch _watch = Stopwatch();
  Duration? _firstToken;
  int _count = 0;

  void start() => _watch
    ..reset()
    ..start();

  void onToken() {
    _firstToken ??= _watch.elapsed;
    _count++;
  }

  GenerationMetrics finish() {
    _watch.stop();
    return GenerationMetrics(timeToFirstToken: _firstToken ?? _watch.elapsed, tokenCount: _count, total: _watch.elapsed);
  }
}
