import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:tindro/features/chat/provider/chat_provider.dart';


class MessagesListScreen extends StatefulWidget {
  const MessagesListScreen({super.key});

  @override
  State<MessagesListScreen> createState() => _MessagesListScreenState();
}
class _MessagesListScreenState extends State<MessagesListScreen> {
  @override
  void initState() {
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatProvider>().loadChats();
    });
  }
  @override
  Widget build(BuildContext context) {
    final recentMatches = [
      {"name": "Alfredo", "img": 45},
      {"name": "Clara", "img": 52},
      {"name": "Brandon", "img": 60},
      {"name": "Amina", "img": 68},
      {"name": "Savanna", "img": 74},
    ];

     final chatProvider = context.watch<ChatProvider>();
    final chats = chatProvider.chats;
final loading = chatProvider.loading;
    return Scaffold(
      backgroundColor: const Color(0xFF6A1B9A),
      body: SafeArea(
        child: Column(
          
          children: [
            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Spacer(),
                  const Text(
                    "Message",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            /// RECENT MATCHES
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Recent Matches",
                    style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold)),
              ),
            ),

            SizedBox(
              height: 110,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                scrollDirection: Axis.horizontal,
                itemCount: chats.length < recentMatches.length
    ? chats.length
    : recentMatches.length,

                itemBuilder: (_, i) {
                  final chat = chats[i];
                  final item = recentMatches[i];
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
backgroundImage: chat.avatarUrl.isNotEmpty
    ? NetworkImage(chat.avatarUrl)
    : const AssetImage("assets/avatar.png") as ImageProvider,

                        ),
                        const SizedBox(height: 6),
                        Text(item["name"] as String,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),


            /// CHAT LIST
            Expanded(
      
              child: loading
    ? const Center(child: CircularProgressIndicator())
    : chats.isEmpty
      ? const Center(
          child: Text("No conversations yet"),
        )
              : Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: ListView.separated(
                  itemCount: chats.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Colors.grey),
                  itemBuilder: (_, i) {
                    final chat = chats[i];
                    return ListTile(
                      
                      onTap: () => context.push('/chat/${chat.chatId}'),

                      leading: Stack(
                        children: [
                          CircleAvatar(
                            radius: 26,
                           backgroundImage: chat.avatarUrl.isNotEmpty
    ? NetworkImage(chat.avatarUrl)
    : const AssetImage("assets/avatar.png") as ImageProvider,

                                ),
                          if (chat.online)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                        ],
                      ),
                      title: Text( chat.name,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(chat.lastMessagePreview,
                          overflow: TextOverflow.ellipsis),
                      trailing: Text(TimeOfDay.fromDateTime(chat.lastMessageTime).format(context),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
