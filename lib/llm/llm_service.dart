import 'dart:typed_data';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app/env.dart';

part 'llm_service.freezed.dart';
part 'llm_service.g.dart';

@freezed
abstract class LoadedModelInfo with _$LoadedModelInfo {
  const factory LoadedModelInfo({required String modelFileName, required bool isGpu}) = _LoadedModelInfo;
}

/// Seam over flutter_edge_ai so view models can be tested without native code.
abstract interface class LlmService {
  Future<LoadedModelInfo> load();

  /// Opens a chat that already holds [history] (replayed into the engine).
  Future<LlmChat> openChat(List<Message> history);
  Future<void> close();
}

abstract interface class LlmChat {
  /// Streams the reply token by token.
  Stream<String> send({required String text, List<Uint8List> images = const []});
  Future<void> stop();
  Future<void> close();
}

class EdgeAiLlmService implements LlmService {
  InferenceModel? _model;

  InferenceModel get _loaded => _model ?? (throw StateError('load() first'));

  @override
  Future<LoadedModelInfo> load() async {
    // GPU first; the library falls back to CPU on its own, so read activeBackend after.
    final model = await FlutterEdgeAi.getActiveModel(
      maxTokens: Env.maxTokens,
      preferredBackend: PreferredBackend.gpu,
      supportImage: true,
      maxNumImages: Env.maxImagesPerChat,
      activationDataType: Env.isFloat32Forced ? ActivationDataType.float32 : null,
    );
    _model = model;
    return LoadedModelInfo(modelFileName: Env.modelFileName, isGpu: model.activeBackend == PreferredBackend.gpu);
  }

  // The library trims the oldest history near maxTokens: no token counting here.
  @override
  Future<LlmChat> openChat(List<Message> history) async {
    final chat = await _loaded.openChat(
      supportImage: true,
      systemInstruction: Env.systemInstruction,
      maxOutputTokens: Env.maxOutputTokens > 0 ? Env.maxOutputTokens : null,
    );
    if (history.isNotEmpty) await chat.clearHistory(replayHistory: history);
    return _EdgeAiChat(chat);
  }

  @override
  Future<void> close() async => _model?.close();
}

class _EdgeAiChat implements LlmChat {
  _EdgeAiChat(this._chat);
  final InferenceChat _chat;

  @override
  Stream<String> send({required String text, List<Uint8List> images = const []}) async* {
    final message = images.isEmpty
        ? Message.text(text: text, isUser: true)
        : Message.withImages(text: text, imageBytes: images, isUser: true);
    await _chat.addQueryChunk(message);
    await for (final response in _chat.generateChatResponseAsync()) {
      if (response is TextResponse) yield response.token;
    }
  }

  @override
  Future<void> stop() => _chat.stopGeneration();

  @override
  Future<void> close() => _chat.close();
}

@Riverpod(keepAlive: true)
LlmService llmService(Ref ref) => EdgeAiLlmService();
