import 'dart:io';

import 'package:tindro/core/network/api_client.dart';
import 'package:tindro/features/chat/domain/entities/chat_entity.dart';
import 'package:tindro/features/chat/domain/entities/message_entity.dart';
import 'package:tindro/features/chat/domain/entities/message_type.dart';
import 'package:tindro/features/chat/domain/entities/message_attachment.dart';

class ChatRemoteDataSource {
  final ApiClient api;

  ChatRemoteDataSource(this.api);

  // ---------------- CHATS ----------------

  Future<List<ChatEntity>> getChats() async {
    final res = await api.get("/api/chat",);

    return (res["items"] as List).map((e) {
      return ChatEntity(
        chatId: e["id"],
        name: e["name"],
        avatarUrl: e["avatar"],
        online: e["online"],
        lastMessageType: _parseType(e["lastMessageType"]),
        lastMessagePreview: e["lastMessagePreview"],
        lastMessageTime: DateTime.parse(e["lastMessageTime"]),
      );
    }).toList();
  }

  // ---------------- MESSAGES ----------------

  Future<List<MessageEntity>> getMessages(String chatId) async {
    final res = await api.get(
      "/api/chat/$chatId/messages",
    
    );

    return (res["items"] as List).map((e) {
      return MessageEntity(
        id: e["id"],
        type: _parseType(e["type"]),
        text: e["text"],
        isMe: e["isMe"],
        createdAt: DateTime.parse(e["createdAt"]),
        attachment: e["attachment"] == null
            ? null
            : MessageAttachment(
                url: e["attachment"]["url"],
                size: e["attachment"]["size"],
                duration: e["attachment"]["duration"],
              ),
      );
    }).toList();
  }

  // ---------------- TEXT ----------------

  Future<void> sendMessage(String chatId, String text) async {
    await api.post(
      "/api/chat/$chatId/send",
  
      data: {"text": text},
    );
  }

  // ---------------- IMAGE ----------------

  Future<String> sendImage(String chatId, File file) async {
    final res = await api.upload(
      "/api/chat/$chatId/image",
      file,
   
    );

    return res["url"]; // CDN / file URL
  }

  // ---------------- VOICE ----------------

  Future<String> sendVoice(String chatId, File file) async {
    final res = await api.upload(
      "/api/chat/$chatId/voice",
      file,
   
    );

    return res["url"];
  }
//------------read------------------------
Future<void> markAsRead(String chatId) async {
  await api.post("/api/chat/$chatId/read");
}

  // ---------------- HELPERS ----------------

  MessageType _parseType(String value) {
    switch (value) {
      case "image":
        return MessageType.image;
      case "voice":
        return MessageType.voice;
      default:
        return MessageType.text;
    }
  }
}
