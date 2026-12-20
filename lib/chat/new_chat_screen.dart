import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers/database_provider.dart';
import '../l10n/app_localizations.dart';
import '../llm/llm_view_model.dart';
import '../routing/app_router.dart';
import 'active_generation.dart';
import 'conversation_title.dart';
import 'conversation_view_model.dart';

/// Starts a conversation from its first message.
class NewChatScreen extends ConsumerStatefulWidget {
  const NewChatScreen({super.key});

  @override
  ConsumerState<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends ConsumerState<NewChatScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    final text = _controller.text;
    _controller.clear(); // disables send at once: a double tap cannot create two conversations
    final repo = ref.read(chatRepositoryProvider);
    final int id;
    try {
      id = await repo.createConversation(titleFromFirstMessage(text));
    } on Object {
      return _restore(text);
    }
    final provider = conversationViewModelProvider(id);
    // Keeps the chat alive while switching branch: this screen stays mounted in the shell's IndexedStack.
    final subscription = ref.listenManual(provider, (_, _) {});
    try {
      await ref.read(provider.future);
    } on Object {
      subscription.close();
      await repo.deleteConversation(id); // nothing was said yet: do not leave an empty conversation behind
      return _restore(text);
    }
    try {
      if (!mounted) {
        await repo.deleteConversation(id);
        return;
      }
      context.go(Routes.conversation(id));
      await ref.read(provider.notifier).send(text);
    } finally {
      subscription.close();
    }
  }

  /// Gives the unsent text back and says the chat could not start.
  void _restore(String text) {
    if (!mounted) return;
    _controller.text = text;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).newChatFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canStart = ref.watch(llmViewModelProvider) is LlmReady && ref.watch(activeGenerationProvider) == null;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(mainAxisSize: MainAxisSize.min, spacing: 24, children: [
              // Decorative: the greeting below says the same to a screen reader.
              Image.asset('assets/mascotte/golly.png', height: 160, excludeFromSemantics: true),
              Text(l10n.newChatGreeting, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                  child: Column(children: [
                    TextField(
                      controller: _controller,
                      minLines: 3,
                      maxLines: 8,
                      decoration: InputDecoration(hintText: l10n.messageHint, border: InputBorder.none),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _controller,
                        builder: (context, value, _) => IconButton.filled(
                          tooltip: l10n.send,
                          icon: const Icon(Icons.arrow_upward),
                          onPressed: canStart && value.text.trim().isNotEmpty ? _start : null,
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
