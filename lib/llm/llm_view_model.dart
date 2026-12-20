import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'generation_metrics.dart';
import 'llm_service.dart';

part 'llm_view_model.freezed.dart';
part 'llm_view_model.g.dart';

@freezed
sealed class LlmState with _$LlmState {
  const factory LlmState.loading() = LlmLoading;
  const factory LlmState.ready(LoadedModelInfo info, GenerationMetrics? lastMetrics) = LlmReady;
  const factory LlmState.failed(String message) = LlmFailed;
}

/// Loads the model once for the whole app session.
@Riverpod(keepAlive: true)
class LlmViewModel extends _$LlmViewModel {
  @override
  LlmState build() {
    final service = ref.watch(llmServiceProvider);
    ref.onDispose(service.close);
    unawaited(Future.microtask(_load));
    return const LlmState.loading();
  }

  Future<void> retry() async {
    state = const LlmState.loading();
    await _load();
  }

  void recordMetrics(GenerationMetrics metrics) {
    final current = state;
    if (current is LlmReady) state = LlmState.ready(current.info, metrics);
  }

  Future<void> _load() async {
    try {
      final info = await ref.read(llmServiceProvider).load();
      if (ref.mounted) state = LlmState.ready(info, null);
    } on Object catch (error) {
      if (ref.mounted) state = LlmState.failed(error.toString());
    }
  }
}
