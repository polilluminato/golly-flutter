import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/providers/database_provider.dart';
import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import 'chat_models.dart';
import 'widgets/confirm_delete.dart';

part 'conversations_screen.g.dart';

@riverpod
Stream<List<ConversationSummary>> conversations(Ref ref) => ref.watch(chatRepositoryProvider).watchConversations();

class ConversationsScreen extends ConsumerWidget {
  const ConversationsScreen({super.key});

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final id = await ref.read(chatRepositoryProvider).createConversation(AppLocalizations.of(context).newConversationTitle);
    if (context.mounted) await context.push(Routes.conversation(id));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final items = ref.watch(conversationsProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.conversationsTitle),
        actions: [
          IconButton(tooltip: l10n.diagnostics, icon: const Icon(Icons.insights), onPressed: () => context.push(Routes.diagnostics)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _create(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.newConversation),
      ),
      body: items.isEmpty
          ? Center(child: Text(l10n.noConversations))
          : ListView(children: [for (final c in items) _ConversationTile(conversation: c)]),
    );
  }
}

enum _Action { rename, delete }

class _ConversationTile extends ConsumerWidget {
  const _ConversationTile({required this.conversation});
  final ConversationSummary conversation;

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
      title: Text(conversation.title),
      subtitle: Text(DateFormat.yMd('it').add_Hm().format(conversation.updatedAt)),
      onTap: () => context.push(Routes.conversation(conversation.id)),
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
