import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_generation.g.dart';

/// Id of the conversation generating a reply, or null. One at a time: while set, the UI blocks switching chat.
@Riverpod(keepAlive: true)
class ActiveGeneration extends _$ActiveGeneration {
  @override
  int? build() => null;

  void start(int conversationId) => state = conversationId;

  void finish(int conversationId) {
    if (state == conversationId) state = null;
  }
}
