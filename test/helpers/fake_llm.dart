import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_edge_ai/flutter_edge_ai.dart' show Message;
import 'package:golly/llm/llm_service.dart';

/// A chat whose reply is driven by the test through [reply].
class FakeChat implements LlmChat {
  StreamController<String> reply = StreamController<String>();
  final List<String> sentTexts = [];
  final List<String> calls = [];

  @override
  Stream<String> send({required String text, List<Uint8List> images = const []}) {
    sentTexts.add(text);
    reply = StreamController<String>();
    return reply.stream;
  }

  @override
  Future<void> stop() async {
    calls.add('stop');
    await reply.close();
  }

  @override
  Future<void> close() async => calls.add('close');
}

class FakeLlmService implements LlmService {
  FakeLlmService({this.isGpu = true, this.openChatError});
  final bool isGpu;
  Object? openChatError;

  /// When set, openChat waits for it.
  Completer<void>? openGate;
  final FakeChat chat = FakeChat();
  final List<List<Message>> openedWith = [];

  @override
  Future<LoadedModelInfo> load() async => LoadedModelInfo(modelFileName: 'm.litertlm', isGpu: isGpu);

  @override
  Future<LlmChat> openChat(List<Message> history) async {
    openedWith.add(history);
    await openGate?.future;
    final error = openChatError;
    if (error != null) throw error;
    return chat;
  }

  @override
  Future<void> close() async {}
}
