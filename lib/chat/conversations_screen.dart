import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app/app_shell.dart' show isWideLayout;
import '../data/providers/database_provider.dart';
import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import 'active_generation.dart';
import 'chat_models.dart';
import 'chat_screen.dart';
import 'conversation_view_model.dart';
import 'widgets/confirm_delete.dart';
import 'widgets/conversation_avatar.dart';

part 'conversations_screen.g.dart';

@riverpod
Stream<List<ConversationSummary>> conversations(Ref ref) => ref.watch(chatRepositoryProvider).watchConversations();

const double _maxListWidth = 360;

/// Share of the window for the list, so narrow desktop windows keep room for the chat.
const double _listWidthFactor = 0.4;

/// The conversation list; on wide windows ([isWideLayout]), also the selected chat beside it.
class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key, this.selectedId});
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedId = this.selectedId;
    final list = _ConversationList(selectedId: selectedId);
    if (!isWideLayout(context)) return list;
    return Row(children: [
      SizedBox(width: min(_maxListWidth, MediaQuery.sizeOf(context).width * _listWidthFactor), child: list),
      const VerticalDivider(width: 1),
      Expanded(
        child: selectedId == null
            ? Scaffold(body: Center(child: Text(l10n.selectConversation)))
            : ChatScreen(key: ValueKey(selectedId), conversationId: selectedId, isEmbedded: true),
      ),
    ]);
  }
}

class _ConversationList extends ConsumerWidget {
  const _ConversationList({required this.selectedId});
  final int? selectedId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final items = ref.watch(conversationsProvider).value ?? const [];
    final activeId = ref.watch(activeGenerationProvider);
    return Scaffold(
      // The list is the branch root on narrow screens; on wide ones the split view sits on top of it, but never "goes back".
      appBar: AppBar(automaticallyImplyLeading: false, title: Text(l10n.conversationsTitle)),
      body: items.isEmpty
          ? Center(child: Text(l10n.noConversations))
          : ListView(children: [
              for (final c in items)
                _ConversationTile(
                  conversation: c,
                  isSelected: c.id == selectedId,
                  canOpen: activeId == null || activeId == c.id,
                ),
            ]),
    );
  }
}

enum _Action { rename, delete }

class _ConversationTile extends ConsumerWidget {
  const _ConversationTile({required this.conversation, required this.isSelected, required this.canOpen});
  final ConversationSummary conversation;
  final bool isSelected;

  /// False while another conversation is generating: switching chat would cut its reply.
  final bool canOpen;

  Future<void> _onAction(BuildContext context, WidgetRef ref, _Action action) async {
    if (action == _Action.delete) {
      if (await confirmDelete(context) && context.mounted) await _delete(context, ref);
      return;
    }
    final title = (await _askTitle(context, conversation.title))?.trim();
    if (title == null || title.isEmpty) return;
    // The chat open beside the list shows the title too: rename through its view model so it updates.
    if (isSelected) return ref.read(conversationViewModelProvider(conversation.id).notifier).renameConversation(title);
    await ref.read(chatRepositoryProvider).renameConversation(conversation.id, title);
  }

  /// The chat open beside the list is deleted through its view model, which stops its reply, then the pane closes.
  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    if (!isSelected) return ref.read(chatRepositoryProvider).deleteConversation(conversation.id);
    final router = GoRouter.of(context); // read before the await: the tile may be gone once the row is deleted
    await ref.read(conversationViewModelProvider(conversation.id).notifier).deleteConversation();
    router.go(Routes.conversations);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: ConversationAvatar(uuid: conversation.uuid, size: 40),
      selected: isSelected,
      title: Text(conversation.title),
      subtitle: Text(DateFormat.yMd('it').add_Hm().format(conversation.updatedAt)),
      onTap: canOpen ? () => context.go(Routes.conversation(conversation.id)) : null,
      trailing: PopupMenuButton<_Action>(
        onSelected: (action) => _onAction(context, ref, action),
        itemBuilder: (_) => [
          PopupMenuItem(value: _Action.rename, child: Text(l10n.rename)),
          PopupMenuItem(value: _Action.delete, child: Text(l10n.delete)),
        ],
      ),
    );
  }
}

Future<String?> _askTitle(BuildContext context, String current) =>
    showDialog<String>(context: context, builder: (_) => _RenameDialog(current: current));

/// Owns its controller: disposing it when the dialog's future completes would break the closing animation.
class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.current});
  final String current;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _controller = TextEditingController(text: widget.current);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.rename),
      content: TextField(controller: _controller, autofocus: true, decoration: InputDecoration(labelText: l10n.titleLabel)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _controller.text), child: Text(l10n.save)),
      ],
    );
  }
}
