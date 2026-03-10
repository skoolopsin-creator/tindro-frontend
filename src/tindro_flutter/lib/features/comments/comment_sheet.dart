import 'package:flutter/material.dart';
import '../comments/domain/entities/comment_entity.dart';

import 'package:provider/provider.dart';
import '../comments/provider/comment_provider.dart';
class CommentSheet extends StatefulWidget {
  final String postId;
  const CommentSheet({super.key, required this.postId});


  @override
  State<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<CommentSheet> {
  final TextEditingController _controller = TextEditingController();

 

@override
void initState() {
  super.initState();
  context.read<CommentProvider>().load(widget.postId);
}

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommentProvider>();

if (provider.loading) {
  return const Center(child: CircularProgressIndicator());
}

final comments = provider.comments;
if (comments.isEmpty) {
  return const Center(child: Text("No comments yet"));
}

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) {
        return Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              /// Handle
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              /// Header
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Comments",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              /// Comment List
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: comments.length,
                  itemBuilder: (context, i) {
                    final c = comments[i];
                    return _commentTile(c, i);
                  },
                ),
              ),

              /// Input
              _commentInput(),
            ],
          ),
        );
      },
    );
  }

  Widget _commentTile(CommentEntity c, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(c.avatar),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      c.user,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      c.time,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(c.message),
                const SizedBox(height: 6),
                Row(
                  children: [
                    GestureDetector(
                    onTap: () {
  context.read<CommentProvider>().toggleLike(c.id);
},

                      child: Icon(
                        c.liked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 18,
                        color: c.liked ? Colors.pink : Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Reply",
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentInput() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundImage:
                NetworkImage("https://randomuser.me/api/portraits/men/32.jpg"),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Add a comment...",
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.pink),
          onPressed: () {
  if (_controller.text.trim().isEmpty) return ;

  context
      .read<CommentProvider>()
      .add(widget.postId, _controller.text);

  _controller.clear();
},

          )
        ],
      ),
    );
  }
}
