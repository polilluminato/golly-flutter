import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../composer_draft.dart';
import '../conversation_view_model.dart';

class Composer extends ConsumerStatefulWidget {
  const Composer({super.key, required this.conversationId, required this.state});
  final int conversationId;
  final ConversationState state;

  @override
  ConsumerState<Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<Composer> {
  late final TextEditingController _controller = TextEditingController(
    text: ref.read(composerDraftProvider(widget.conversationId)),
  );

  ComposerDraft get _draft => ref.read(composerDraftProvider(widget.conversationId).notifier);

  ConversationViewModel get _vm => ref.read(conversationViewModelProvider(widget.conversationId).notifier);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    _controller.clear();
    _draft.save('');
    await _vm.send(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.state;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: _controller,
              minLines: 1,
              maxLines: 5,
              onChanged: _draft.save,
              decoration: InputDecoration(hintText: l10n.messageHint, border: const OutlineInputBorder()),
              onSubmitted: state.isGenerating ? null : (_) => _send(),
            ),
          ),
          state.isGenerating
              ? IconButton(tooltip: l10n.stop, icon: const Icon(Icons.stop_circle_outlined), onPressed: _vm.stop)
              : IconButton(tooltip: l10n.send, icon: const Icon(Icons.send), onPressed: _send),
        ]),
      ),
    );
  }
}
