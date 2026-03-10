
import 'message_type.dart';
class ChatEntity {
  final String chatId;
  final String name;
  final String avatarUrl;
  final bool online;
  final MessageType lastMessageType;
  final String lastMessagePreview;
  final DateTime lastMessageTime;

  ChatEntity({
    required this.chatId,
    required this.name,
    required this.avatarUrl,
    required this.online,
    required this.lastMessageType,
    required this.lastMessagePreview,
    required this.lastMessageTime,
  });
}
