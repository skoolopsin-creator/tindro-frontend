import 'message_type.dart';
import 'message_attachment.dart';

class MessageEntity {
  final String id;
  final MessageType type;
  final String? text;
  final MessageAttachment? attachment;
  final bool isMe;
  final DateTime createdAt;
  final bool sending;
  final bool failed;

  MessageEntity({
    required this.id,
    required this.type,
    this.text,
    this.attachment,
    required this.isMe,
    required this.createdAt,
    this.sending = false,
    this.failed = false,
  });

  // ✅ copyWith MUST be inside the class
  MessageEntity copyWith({
    String? id,
    MessageType? type,
    String? text,
    MessageAttachment? attachment,
    bool? isMe,
    DateTime? createdAt,
    bool? sending,
    bool? failed,
  }) {
    return MessageEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      text: text ?? this.text,
      attachment: attachment ?? this.attachment,
      isMe: isMe ?? this.isMe,
      createdAt: createdAt ?? this.createdAt,
      sending: sending ?? this.sending,
      failed: failed ?? this.failed,
    );
  }
}
