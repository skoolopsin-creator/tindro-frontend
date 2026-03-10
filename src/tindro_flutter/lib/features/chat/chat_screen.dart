import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import './provider/chat_provider.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/chat_input.dart';
import 'widgets/chat_input_bar.dart';
import 'widgets/match_banner.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;

  const ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scroll = ScrollController();

  bool started = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ChatProvider>().loadMessages(widget.chatId);
    });
  }

  void _scrollToBottom() {
    if (_scroll.hasClients) {
      _scroll.jumpTo(_scroll.position.maxScrollExtent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B0049),
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            ListTile(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => context.pop(),
              ),
              title: const Text(
                "Chat",
                style: TextStyle(color: Colors.white),
              ),
              subtitle: const Text(
                "Active now",
                style: TextStyle(color: Colors.white70),
              ),
              trailing: const CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://randomuser.me/api/portraits/women/44.jpg",
                ),
              ),
            ),

            /// MESSAGES
            Expanded(
              child: Consumer<ChatProvider>(
                builder: (_, provider, __) {
                  final messages = provider.messages;

                  // If any messages exist → start chat automatically
                  if (messages.isNotEmpty && !started) {
                    Future.microtask(() {
                      setState(() => started = true);
                    });
                  }

                  if (!started) {
                    return MatchBanner(
                      matchName: "Clara",
                      myAvatar:
                          "https://randomuser.me/api/portraits/men/85.jpg",
                      matchAvatar:
                          "https://randomuser.me/api/portraits/women/44.jpg",
                      onSendMessage: () {
                        setState(() => started = true);
                      },
                    );
                  }

                  WidgetsBinding.instance
                      .addPostFrameCallback((_) => _scrollToBottom());

                  return ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (_, i) => ChatBubble(
                      text: messages[i].text ?? "",
                      isMe: messages[i].isMe,
                    ),
                  );
                },
              ),
            ),

            /// INPUT
            if (started)
              ChatInput(
                chatId: widget.chatId,
                onSend: (text) {
                  context
                      .read<ChatProvider>()
                      .sendText(widget.chatId, text);
                },
              )
            else
              ChatInputBar(
                onFocusChat: () {
                  setState(() => started = true);
                },
              ),
          ],
        ),
      ),
    );
  }
}
