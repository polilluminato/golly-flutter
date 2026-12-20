import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app/app_shell.dart' show wideLayoutBreakpoint;
import '../data/providers/database_provider.dart';
import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import 'active_generation.dart';
import 'chat_models.dart';
import 'chat_screen.dart';
import 'widgets/confirm_delete.dart';
import 'widgets/conversation_avatar.dart';

part 'conversations_screen.g.dart';

@riverpod
Stream<List<ConversationSummary>> conversations(Ref ref) => ref.watch(chatRepositoryProvider).watchConversations();

const double _listWidth = 360;

/// The conversation list; from [wideLayoutBreakpoint] up, also the selected chat beside it.
class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key, this.selectedId});
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedId = this.selectedId;
    return LayoutBuilder(builder: (context, constraints) {
      final list = _ConversationList(selectedId: selectedId);
      if (constraints.maxWidth < wideLayoutBreakpoint) return list;
      return Row(children: [
        SizedBox(width: _listWidth, child: list),
        const VerticalDivider(width: 1),
        Expanded(
          child: selectedId == null
              ? Scaffold(body: Center(child: Text(l10n.selectConversation)))
              : ChatScreen(key: ValueKey(selectedId), conversationId: selectedId, isEmbedded: true),
        ),
      ]);
    });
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
      appBar: AppBar(title: Text(l10n.conversationsTitle)),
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
    final repo = ref.read(chatRepositoryProvider);
    if (action == _Action.delete && await confirmDelete(context)) await repo.deleteConversation(conversation.id);
    if (action != _Action.rename || !context.mounted) return;
    final title = await _askTitle(context, conversation.title);
    if (title != null && title.trim().isNotEmpty) await repo.renameConversation(conversation.id, title.trim());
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

Future<String?> _askTitle(BuildContext context, String current) {
  final l10n = AppLocalizations.of(context);
  final controller = TextEditingController(text: current);
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.rename),
      content: TextField(controller: controller, autofocus: true, decoration: InputDecoration(labelText: l10n.titleLabel)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: Text(l10n.save)),
      ],
    ),
  ).whenComplete(controller.dispose);
}
