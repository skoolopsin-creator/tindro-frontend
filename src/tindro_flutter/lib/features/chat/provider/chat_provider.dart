import 'dart:io';
import 'package:flutter/material.dart';

import '../domain/entities/chat_entity.dart';
import '../domain/entities/message_entity.dart';
import '../domain/entities/message_type.dart';
import '../domain/entities/message_attachment.dart';
import '../domain/repositories/chat_repository.dart';

class ChatProvider extends ChangeNotifier {
  final ChatRepository repo;

  ChatProvider(this.repo);

  bool loading = false;

  List<ChatEntity> chats = [];
  List<MessageEntity> messages = [];

  // ---------------- CHATS ----------------

  Future<void> loadChats() async {
    loading = true;
    notifyListeners();

    try {
      chats = await repo.getChats();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // ---------------- MESSAGES ----------------

  Future<void> loadMessages(String chatId) async {
    loading = true;
    notifyListeners();

    try {
      messages = await repo.getMessages(chatId);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // ---------------- SEND TEXT ----------------

  Future<void> sendText(String chatId, String text) async {
    final tempId = _tempId();

    // ✅ Optimistic UI
    final optimistic = MessageEntity(
      id: tempId,
      type: MessageType.text,
      text: text,
      isMe: true,
      createdAt: DateTime.now(),
      sending: true,
    );

    messages.add(optimistic);
    notifyListeners();

    try {
      await repo.sendMessage(chatId, text);

      _markSent(tempId);
    } catch (e) {
      _markFailed(tempId);
    }
  }

  // ---------------- SEND IMAGE ----------------

  Future<void> sendImage(String chatId, File file) async {
    final tempId = _tempId();

    final optimistic = MessageEntity(
      id: tempId,
      type: MessageType.image,
      isMe: true,
      createdAt: DateTime.now(),
      sending: true,
      attachment: MessageAttachment(
        localPath: file.path,
        size: file.lengthSync(),
      ),
    );

    messages.add(optimistic);
    notifyListeners();

    try {
      final url = await repo.sendImage(chatId, file);

      _markSent(
        tempId,
        attachment: MessageAttachment(
          url: url,
          size: file.lengthSync(),
        ),
      );
    } catch (e) {
      _markFailed(tempId);
    }
  }

  // ---------------- SEND VOICE ----------------

  Future<void> sendVoice(
    String chatId,
    File file, {
    int? duration,
  }) async {
    final tempId = _tempId();

    final optimistic = MessageEntity(
      id: tempId,
      type: MessageType.voice,
      isMe: true,
      createdAt: DateTime.now(),
      sending: true,
      attachment: MessageAttachment(
        localPath: file.path,
        size: file.lengthSync(),
        duration: duration,
      ),
    );

    messages.add(optimistic);
    notifyListeners();

    try {
      final url = await repo.sendVoice(chatId, file);

      _markSent(
        tempId,
        attachment: MessageAttachment(
          url: url,
          duration: duration,
        ),
      );
    } catch (e) {
      _markFailed(tempId);
    }
  }

  // ---------------- HELPERS ----------------

  String _tempId() =>
      "tmp_${DateTime.now().millisecondsSinceEpoch}";

  void _markSent(
    String tempId, {
    MessageAttachment? attachment,
  }) {
    final index = messages.indexWhere((m) => m.id == tempId);
    if (index == -1) return;

    messages[index] = messages[index].copyWith(
      sending: false,
      failed: false,
      attachment: attachment ?? messages[index].attachment,
    );

    notifyListeners();
  }

  void _markFailed(String tempId) {
    final index = messages.indexWhere((m) => m.id == tempId);
    if (index == -1) return;

    messages[index] = messages[index].copyWith(
      sending: false,
      failed: true,
    );

    notifyListeners();
  }
}
