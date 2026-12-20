import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_models.freezed.dart';

enum ChatRole { user, model }

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required int id,
    required ChatRole role,
    required String body,
    required List<String> imagePaths,
    required DateTime createdAt,
  }) = _ChatMessage;
}

@freezed
abstract class ConversationSummary with _$ConversationSummary {
  const factory ConversationSummary({
    required int id,
    required String title,
    required String uuid,
    required DateTime updatedAt,
  }) = _ConversationSummary;
}
