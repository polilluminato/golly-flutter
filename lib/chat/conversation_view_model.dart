import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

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
  const factory ConversationState({
    required String title,
    required String uuid,
    required List<ChatMessage> messages,
    @Default('') String streamingText,
    @Default(false) bool isGenerating,
    @Default(false) bool hasGenerationError,
  }) = _ConversationState;
}

@riverpod
class ConversationViewModel extends _$ConversationViewModel {
  LlmChat? _chat;
  bool _isDeleted = false;
  bool _isStreaming = false;
  bool _isStopRequested = false;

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
    if (text.trim().isEmpty) return;
    _isStopRequested = false;
    // Mark generating before any await so a second tap cannot slip through.
    state = AsyncData(current.copyWith(isGenerating: true, streamingText: '', hasGenerationError: false));
    _activeGeneration.start(conversationId);
    try {
      await _sendAndGenerate(text.trim(), current.messages);
    } finally {
      _activeGeneration.finish(conversationId);
    }
  }

  Future<void> _sendAndGenerate(String text, List<ChatMessage> previous) async {
    final Stream<String> tokens;
    try {
      await _repo.addMessage(conversationId: conversationId, role: ChatRole.user, body: text);
      await _refreshMessages();
      final chat = await _ensureChat(previous);
      if (chat == null) return;
      // The engine only stops a reply already running: a stop asked before that is handled here.
      if (_isStopRequested) return _endGeneration(hasError: false);
      tokens = chat.send(text: text);
    } on Object {
      return _endGeneration(hasError: true);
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

  Future<void> stop() async {
    _isStopRequested = true;
    await _chat?.stop();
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
    final isBlank = reply.trim().isEmpty;
    if (!isBlank) await _repo.addMessage(conversationId: conversationId, role: ChatRole.model, body: reply);
    await _refreshMessages();
    _endGeneration(hasError: hasError || (isBlank && !_isStopRequested));
    if (metrics.tokenCount > 0 && ref.mounted) ref.read(llmViewModelProvider.notifier).recordMetrics(metrics);
  }

  void _endGeneration({required bool hasError}) =>
      _update((s) => s.copyWith(isGenerating: false, streamingText: '', hasGenerationError: hasError));

  Future<void> _refreshMessages() async {
    final messages = await _repo.loadMessages(conversationId);
    _update((s) => s.copyWith(messages: messages));
  }

  void _update(ConversationState Function(ConversationState) change) {
    if (!ref.mounted) return;
    final current = state.value;
    if (current != null) state = AsyncData(change(current));
  }

  Future<void> _closeChat() async {
    final chat = _chat;
    _chat = null;
    if (_isStreaming) await chat?.stop();
    await chat?.close();
  }
}
