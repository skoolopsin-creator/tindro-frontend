import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../stories/story_viewer_screen.dart';
import '../comments/comment_sheet.dart';

import 'domain/entities/post_entity.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

void _openPostDetail(BuildContext context, PostEntity  post) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => PostDetailSheet(post: post),
  );
}


  @override
  Widget build(BuildContext context) {
    final stories = [
      {"name": "My Story", "img": 45},
      {"name": "Selena", "img": 32},
      {"name": "Clara", "img": 28},
      {"name": "Liam", "img": 15},
      {"name": "Noah", "img": 5},
      {"name": "Emma", "img": 12},
      {"name": "Olivia", "img": 25},
      {"name": "Ava", "img": 48},
      {"name": "Sophia", "img": 19},
      {"name": "Fabian", "img": 52},
      {"name": "George", "img": 61},
    ];
final List<PostEntity> posts = [
  PostEntity(
    id: "1",
    tag: "Travel",
    image:
        "https://images.pexels.com/photos/2387873/pexels-photo-2387873.jpeg",
    question:
        "If you could live anywhere in the world, where would you pick?",
    user: "Miranda Kehlani",
    city: "STUTTGART",
  ),
  PostEntity(
    id: "2",
    tag: "Football",
    image:
        "https://images.pexels.com/photos/399187/pexels-photo-399187.jpeg",
    question: "Which sport inspires you the most?",
    user: "Daniel Cruz",
    city: "BERLIN",
  ),
];

    

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// Top Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
  const Text(
    "Tindro",
    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
  ),

  InkWell(
    onTap: () => context.push('/notifications'),
    borderRadius: BorderRadius.circular(20),
    child: const Padding(
      padding: EdgeInsets.all(6),
      child: Icon(
        Icons.notifications_active_outlined,
        size: 28,
      ),
    ),
  ),
],

            ),

            const SizedBox(height: 16),

            /// Stories
            SizedBox(
  height: 100,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: stories.length,
    itemBuilder: (context, i) {
      final s = stories[i];

      return Padding(
        padding: const EdgeInsets.only(right: 14),
        child: GestureDetector(
          onTap: () {
            // 👉 WHEN STORY CLICKED
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StoryViewerScreen(
  
  startIndex: i,
),

              ),
            );
          },
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.pink, Colors.purple],
                  ),
                ),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                    "https://randomuser.me/api/portraits/${i == 0 ? "women" : i.isEven ? "men" : "women"}/${s["img"]}.jpg",
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s["name"] as String,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      );
    },
  ),
),


            const SizedBox(height: 16),

            /// Tabs
Container(
  decoration: BoxDecoration(
    color: Colors.grey.shade200,
    borderRadius: BorderRadius.circular(40),
  ),
  child: Row(
    children: [
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
          ),
          child: const Center(
            child: Text(
              "Make Friends",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),

      Expanded(
        child: GestureDetector(
          onTap: () {
            context.push("/SearchPartner");
          },
          child: const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                "Search Partners",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ),
      ),
    ],
  ),
),


            const SizedBox(height: 20),

            /// Feed
...posts.map((p) => _feedCard(context, p)).toList()

          ],
        ),
      ),
    );
  }


Widget _feedCard(BuildContext context, PostEntity post) {
     return GestureDetector(
    onTap: () => _openPostDetail(context,post),
    child:Padding(
      padding: const EdgeInsets.only(bottom: 20),
      
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(blurRadius: 10, color: Colors.black12)
          ],
        ),
        
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  child: Image.network(
                    post.image,
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Chip(label: Text(post.tag)),
                ),
                Positioned(
  right: 12,
  top: 80,
  child: Column(
    children: [
      _IconBubble(Icons.favorite_border),
      const SizedBox(height: 10),
      _IconBubble(
        Icons.chat_bubble_outline,
        onTap: () => _openComments(context, post.id),
      ),
      const SizedBox(height: 10),
      _IconBubble(Icons.more_horiz),
    ],
  ),
),

              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.question,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const CircleAvatar(radius: 20),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(post.user,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          Text(post.city,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12)),
                        ],
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    ),
    );
     
  }
}
void _openComments(BuildContext context, String postId) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => CommentSheet(postId: postId),
  );
}

class _IconBubble extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _IconBubble(this.icon, {this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white70,
        child: Icon(icon, size: 20),
      ),
    );
  }
}


class PostDetailSheet extends StatelessWidget {
final PostEntity post;

  const PostDetailSheet({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Drag Handle
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// Header (User)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const CircleAvatar(radius: 22),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.user,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            post.city,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                /// Image
                Image.network(
                  post.image,
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                /// Content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(label: Text(post.tag)),
                      const SizedBox(height: 12),

                      Text(
                        post.question,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        "Every JS developer must have heard of the term Event Loop. "
                        "Both JS and Node.js are based on the principle of event loop...",
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// Actions
                                                  Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _ActionIcon(Icons.favorite_border, "Like",onTap:() => context.go('/'),),

                                _ActionIcon(
                                  Icons.chat_bubble_outline,
                                  "Comment",
                                  onTap: () => _openComments(context, post.id),
                                ),

                                _ActionIcon(Icons.share, "Share",onTap:() => context.go('/'),),
                              ],
                            ),


                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionIcon(
    this.icon,
    this.label, {
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 4),
              ],
            ),
            child: Icon(icon, color: Colors.grey.shade700),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

