import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'composer_draft.g.dart';

/// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
// shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.
@Riverpod(keepAlive: true)
class ComposerDraft extends _$ComposerDraft {
  @override
  String build(int conversationId) => '';

  void save(String text) => state = text;
}
