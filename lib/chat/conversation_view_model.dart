import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app/env.dart';
import '../data/providers/database_provider.dart';
import '../llm/generation_metrics.dart';
import '../llm/llm_service.dart';
import '../llm/llm_view_model.dart';
import 'active_generation.dart';
import 'chat_models.dart';
import 'chat_repository.dart';

part 'conversation_view_model.freezed.dart';
part 'conversation_view_model.g.dart';

@freezed
abstract class ConversationState with _$ConversationState {
  const ConversationState._();
  const factory ConversationState({
    required String title,
    required String uuid,
    required List<ChatMessage> messages,
    @Default('') String streamingText,
    @Default(false) bool isGenerating,
    @Default(false) bool hasGenerationError,
    @Default(<String>[]) List<String> pendingImagePaths,
  }) = _ConversationState;

  int get _imageCount => messages.fold(pendingImagePaths.length, (sum, m) => sum + m.imagePaths.length);

  /// The engine accepts at most Env.maxImagesPerChat images per conversation.
  bool get canAttachImage => !isGenerating && _imageCount < Env.maxImagesPerChat;
}

@riverpod
class ConversationViewModel extends _$ConversationViewModel {
  LlmChat? _chat;
  bool _isDeleted = false;
  bool _isStreaming = false;

  // Kept in fields: a reply finishing after the screen is gone must still be saved,
  // and ref.read throws once the provider is disposed.
  late ChatRepository _repo;
  late LlmService _llm;
  late ActiveGeneration _activeGeneration;

  @override
  Future<ConversationState> build(int conversationId) async {
    _repo = ref.read(chatRepositoryProvider);
    _llm = ref.read(llmServiceProvider);
    _activeGeneration = ref.read(activeGenerationProvider.notifier);
    ref.onDispose(_closeChat);
    final summary = await _repo.conversation(conversationId);
    return ConversationState(
      title: summary?.title ?? '',
      uuid: summary?.uuid ?? '',
      messages: await _repo.loadMessages(conversationId),
    );
  }

  Future<void> send(String text) async {
    final current = state.value;
    if (current == null || current.isGenerating) return;
    if (text.trim().isEmpty && current.pendingImagePaths.isEmpty) return;
    final images = current.pendingImagePaths;
    // Mark generating before any await so a second tap cannot slip through.
    state = AsyncData(current.copyWith(isGenerating: true, streamingText: '', hasGenerationError: false, pendingImagePaths: []));
    _activeGeneration.start(conversationId);
    try {
      await _sendAndGenerate(text.trim(), images, current.messages);
    } finally {
      _activeGeneration.finish(conversationId);
    }
  }

  Future<void> _sendAndGenerate(String text, List<String> images, List<ChatMessage> previous) async {
    final Stream<String> tokens;
    try {
      await _repo.addMessage(conversationId: conversationId, role: ChatRole.user, body: text, imagePaths: images);
      await _refreshMessages();
      final chat = await _ensureChat(previous);
      if (chat == null) return;
      tokens = chat.send(text: text, images: await _readImages(images));
    } on Object {
      _update((s) => s.copyWith(isGenerating: false, streamingText: '', hasGenerationError: true));
      return;
    }
    await _generate(tokens);
  }

  /// Opens the engine chat on first use, replaying [previous]; null if the screen closed meanwhile.
  Future<LlmChat?> _ensureChat(List<ChatMessage> previous) async {
    final existing = _chat;
    if (existing != null) return existing;
    final chat = await _llm.openChat(await toEdgeAiHistory(previous));
    if (!ref.mounted) {
      await chat.close();
      return null;
    }
    return _chat = chat;
  }

  Future<void> stop() async => _chat?.stop();

  Future<void> attachImage(String sourcePath) async {
    final current = state.value;
    if (current == null || !current.canAttachImage) return;
    final saved = await ref.read(imageStoreProvider).save(sourcePath);
    state = AsyncData(current.copyWith(pendingImagePaths: [...current.pendingImagePaths, saved]));
  }

  Future<void> removePendingImage(String path) async {
    final current = state.value;
    if (current == null) return;
    await ref.read(imageStoreProvider).deleteAll([path]);
    state = AsyncData(current.copyWith(pendingImagePaths: current.pendingImagePaths.where((p) => p != path).toList()));
  }

  Future<void> renameConversation(String title) async {
    await _repo.renameConversation(conversationId, title);
    _update((s) => s.copyWith(title: title));
  }

  Future<void> deleteConversation() async {
    _isDeleted = true;
    if (state.value?.isGenerating ?? false) await stop();
    await _repo.deleteConversation(conversationId);
  }

  Future<void> _generate(Stream<String> tokens) async {
    final recorder = MetricsRecorder()..start();
    final buffer = StringBuffer();
    var hasError = false;
    _isStreaming = true;
    try {
      await for (final token in tokens) {
        recorder.onToken();
        buffer.write(token);
        _update((s) => s.copyWith(streamingText: buffer.toString()));
      }
    } on Object {
      hasError = true;
    } finally {
      _isStreaming = false;
    }
    await _finishReply(buffer.toString(), recorder.finish(), hasError);
  }

  Future<void> _finishReply(String reply, GenerationMetrics metrics, bool hasError) async {
    if (_isDeleted) return;
    if (reply.isNotEmpty) await _repo.addMessage(conversationId: conversationId, role: ChatRole.model, body: reply);
    await _refreshMessages();
    _update((s) => s.copyWith(isGenerating: false, streamingText: '', hasGenerationError: hasError));
    if (metrics.tokenCount > 0 && ref.mounted) ref.read(llmViewModelProvider.notifier).recordMetrics(metrics);
  }

  Future<void> _refreshMessages() async {
    final messages = await _repo.loadMessages(conversationId);
    _update((s) => s.copyWith(messages: messages));
  }

  void _update(ConversationState Function(ConversationState) change) {
    if (!ref.mounted) return;
    final current = state.value;
    if (current != null) state = AsyncData(change(current));
  }

  Future<List<Uint8List>> _readImages(List<String> paths) => Future.wait(paths.map((p) => File(p).readAsBytes()));

  Future<void> _closeChat() async {
    final chat = _chat;
    _chat = null;
    if (_isStreaming) await chat?.stop();
    await chat?.close();
  }
}
