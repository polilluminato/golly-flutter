import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../llm/llm_view_model.dart';
import '../routing/app_router.dart';
import 'chat_models.dart';
import 'conversation_view_model.dart';
import 'widgets/composer.dart';
import 'widgets/conversation_avatar.dart';
import 'widgets/confirm_delete.dart';
import 'widgets/cpu_banner.dart';
import 'widgets/leave_generation_guard.dart';
import 'widgets/message_bubble.dart';

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key, required this.conversationId, this.isEmbedded = false});
  final int conversationId;

  /// True in the desktop split view: no back button and nothing to guard.
  final bool isEmbedded;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    if (!await confirmDelete(context)) return;
    await ref.read(conversationViewModelProvider(conversationId).notifier).deleteConversation();
    if (context.mounted) context.go(Routes.conversations);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final conversation = ref.watch(conversationViewModelProvider(conversationId)).value;
    final scaffold = Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !isEmbedded,
        title: Row(spacing: 12, children: [
          if (conversation != null) ConversationAvatar(uuid: conversation.uuid, size: 32),
          Expanded(child: Text(conversation?.title ?? '', overflow: TextOverflow.ellipsis)),
        ]),
        actions: [
          IconButton(tooltip: l10n.delete, icon: const Icon(Icons.delete_outline), onPressed: () => _delete(context, ref)),
        ],
      ),
      body: _ChatBody(conversationId: conversationId, conversation: conversation),
    );
    if (isEmbedded) return scaffold;
    return LeaveGenerationGuard(
      isGenerating: conversation?.isGenerating ?? false,
      onConfirmedLeave: ref.read(conversationViewModelProvider(conversationId).notifier).stop,
      child: scaffold,
    );
  }
}

class _ChatBody extends ConsumerWidget {
  const _ChatBody({required this.conversationId, required this.conversation});
  final int conversationId;
  final ConversationState? conversation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final conversation = this.conversation;
    return switch (ref.watch(llmViewModelProvider)) {
      LlmLoading() => _Centered(children: [const CircularProgressIndicator(), Text(l10n.modelLoading)]),
      LlmFailed(:final message) => _Centered(children: [
        Text(l10n.modelLoadFailed(message), textAlign: TextAlign.center),
        FilledButton(onPressed: () => ref.read(llmViewModelProvider.notifier).retry(), child: Text(l10n.retry)),
      ]),
      LlmReady(:final info) when conversation != null => Column(children: [
        if (!info.isGpu) const CpuBanner(),
        Expanded(child: _MessageList(state: conversation)),
        if (conversation.hasGenerationError)
          Text(l10n.generationFailed, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        Composer(conversationId: conversationId, state: conversation),
      ]),
      LlmReady() => const _Centered(children: [CircularProgressIndicator()]),
    };
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.state});
  final ConversationState state;

  @override
  Widget build(BuildContext context) {
    // Reversed list keeps the newest message (and the streaming text) in view.
    final bubbles = [
      for (final m in state.messages) MessageBubble(text: m.body, isUser: m.role == ChatRole.user, imagePaths: m.imagePaths),
      if (state.isGenerating) MessageBubble(text: state.streamingText.isEmpty ? '…' : state.streamingText, isUser: false),
    ].reversed.toList();
    return ListView(reverse: true, padding: const EdgeInsets.all(12), children: bubbles);
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, spacing: 16, children: children),
    ),
  );
}
