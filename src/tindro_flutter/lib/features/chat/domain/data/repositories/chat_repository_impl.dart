import 'dart:io';

import '../datasources/chat_remote_datasource.dart';
import '../../entities/chat_entity.dart';
import '../../entities/message_entity.dart';
import '../../repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;

  ChatRepositoryImpl(this.remote);

  @override
  Future<List<ChatEntity>> getChats() {
    return remote.getChats();
  }

  @override
  Future<List<MessageEntity>> getMessages(String chatId) {
    return remote.getMessages(chatId);
  }

  // ---------------- TEXT ----------------

  @override
  Future<void> sendMessage(String chatId, String text) {
    return remote.sendMessage(chatId, text);
  }

  // ---------------- IMAGE ----------------

  @override
  Future<String> sendImage(String chatId, File file) {
    return remote.sendImage(chatId, file);
  }

  // ---------------- VOICE ----------------

  @override
  Future<String> sendVoice(String chatId, File file) {
    return remote.sendVoice(chatId, file);
  }
}
