import 'dart:io';
import '../entities/chat_entity.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<List<ChatEntity>> getChats();
  Future<List<MessageEntity>> getMessages(String chatId);

  // text
  Future<void> sendMessage(String chatId, String text);

  // image
  Future<String> sendImage(String chatId, File file);

  // voice
  Future<String> sendVoice(String chatId, File file);
}
