import 'dart:async';

import 'package:flutter_edge_ai/flutter_edge_ai.dart' show Message;
import 'package:flutter_local_ai/llm/llm_service.dart';
import 'package:flutter_local_ai/llm/llm_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A service whose load finishes only when the test completes [loaded].
class SlowLlmService extends FakeLlmService {
  final Completer<void> loaded = Completer<void>();

  @override
  Future<LoadedModelInfo> load() async {
    await loaded.future;
    return super.load();
  }
}

class FakeLlmService implements LlmService {
  FakeLlmService({this.isGpu = true, this.loadError});
  bool isGpu;
  Object? loadError;

  @override
  Future<LoadedModelInfo> load() async {
    final error = loadError;
    if (error != null) throw error;
    return LoadedModelInfo(modelFileName: 'm.litertlm', isGpu: isGpu);
  }

  @override
  Future<LlmChat> openChat(List<Message> history) => throw UnimplementedError();
  @override
  Future<void> close() async {}
}

Future<LlmState> settle(ProviderContainer c) {
  final done = Completer<LlmState>();
  c.listen<LlmState>(llmViewModelProvider, (_, next) {
    if (next is! LlmLoading && !done.isCompleted) done.complete(next);
  }, fireImmediately: true);
  return done.future;
}

void main() {
  test('cpu backend is reported as not gpu', () async {
    final c = ProviderContainer.test(overrides: [llmServiceProvider.overrideWithValue(FakeLlmService(isGpu: false))]);
    final state = await settle(c);
    expect(state, const LlmState.ready(LoadedModelInfo(modelFileName: 'm.litertlm', isGpu: false), null));
  });

  test('load failure becomes failed state', () async {
    final c = ProviderContainer.test(
      overrides: [llmServiceProvider.overrideWithValue(FakeLlmService(loadError: Exception('oom')))],
    );
    expect(await settle(c), isA<LlmFailed>());
  });

  test('retry after failure loads the model', () async {
    final service = FakeLlmService(loadError: Exception('oom'));
    final c = ProviderContainer.test(overrides: [llmServiceProvider.overrideWithValue(service)]);
    await settle(c);
    service.loadError = null;
    await c.read(llmViewModelProvider.notifier).retry();
    expect(c.read(llmViewModelProvider), isA<LlmReady>());
  });

  test('a load finishing after the container is disposed is ignored', () async {
    final service = SlowLlmService();
    final c = ProviderContainer(overrides: [llmServiceProvider.overrideWithValue(service)]);
    c.read(llmViewModelProvider);
    c.dispose();
    service.loaded.complete();
    await Future<void>.delayed(Duration.zero);
  });
}
