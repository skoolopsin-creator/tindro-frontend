import 'package:flutter/material.dart';
import './chat_attachment.dart';
import './whatsapp_mic.dart';
import 'package:provider/provider.dart';
import '../provider/chat_provider.dart';
import 'dart:io';
class ChatInput extends StatefulWidget {
  final String chatId;
  final Function(String) onSend;
  final VoidCallback? onAttach;

  const ChatInput({
    super.key,
    required this.chatId,
    required this.onSend,
    this.onAttach,
  });

  @override
  State<ChatInput> createState() => _ChatInputState();
}
class _ChatInputState extends State<ChatInput> {
  final TextEditingController _controller = TextEditingController();

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _controller.text.isNotEmpty;
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
            ChatAttachment(
          onSend: (file) {
            context
                .read<ChatProvider>()
                .sendImage(widget.chatId, file);
          },
        ),

          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child:  TextField(
                 controller: _controller,
                 textInputAction: TextInputAction.send,
                  onChanged: (_) => setState(() {}),
                    onSubmitted: (_) => _handleSend(),
                decoration: InputDecoration(
                  hintText: "Message",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          hasText
              ? CircleAvatar(
                  backgroundColor: Colors.pink,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _handleSend,
                  ),
                )
              : WhatsAppMic(
                  onSend: (path) {
                    context
                        .read<ChatProvider>()
                        .sendVoice(
                          widget.chatId,
                          File(path),
                        );
                  },
                ),
        ],
      ),
    );
  }
}
