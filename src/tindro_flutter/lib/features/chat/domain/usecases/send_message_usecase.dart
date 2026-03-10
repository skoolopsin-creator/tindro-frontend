import 'dart:io';
import '../../domain/repositories/chat_repository.dart';
class SendMessageUseCase {
  final ChatRepository repo;

  SendMessageUseCase(this.repo);

  Future<void> text(String chatId, String text) {
    return repo.sendMessage(chatId, text);
  }

  Future<String> image(String chatId, File file) {
    return repo.sendImage(chatId, file);
  }

  Future<String> voice(String chatId, File file) {
    return repo.sendVoice(chatId, file);
  }
}
