import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/media_provider.dart';
import 'domain/entities/post_entity.dart';
import 'domain/entities/story_entity.dart';
class MediaPickerScreen extends StatefulWidget {
  const MediaPickerScreen({super.key});

  @override
  State<MediaPickerScreen> createState() => _MediaPickerScreenState();
}

class _MediaPickerScreenState extends State<MediaPickerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;


  @override
void initState() {
  super.initState();
  _tabController = TabController(length: 2, vsync: this);

  Future.microtask(() {
    context.read<MediaProvider>().load();
  });
}


  /// 🔍 POST PREVIEW
  void _openPostPreview(PostEntity post) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: SizedBox(
          width: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(post.image, fit: BoxFit.cover),
              ),

              /// Details
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.description,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 8),

                    /// Tags
                    Wrap(
                      spacing: 8,
                      children: post.tags
                          .map(
                            (t) => Chip(
                              label: Text("#$t"),
                              backgroundColor: Colors.pink.shade50,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              /// Close
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// 🧩 POSTS GRID
  Widget _postsGrid(List<PostEntity> posts) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: posts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, i) {
        final post = posts[i];

        return Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                post.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            /// Overlay Icons
            Positioned(
              top: 6,
              right: 6,
              child: Column(
                children: [
                  _iconButton(
                    Icons.visibility,
                    () => _openPostPreview( post),
                  ),
                  const SizedBox(height: 6),
                  _iconButton(
                    Icons.edit,
                    () {
                      // TODO: open edit screen
                      debugPrint("Edit post $i");
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  /// 🎥 STORIES GRID
  Widget _storiesGrid(List<StoryEntity> stories) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: stories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, i) {
          final story = stories[i];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => Dialog(
                child: Image.network(story.image, fit: BoxFit.cover),
              ),
            );
          },
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                 child: Image.network(story.image, fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              const Positioned(
                bottom: 6,
                right: 6,
                child: Icon(Icons.play_circle_fill,
                    color: Colors.white, size: 28),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          color: Colors.black54,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MediaProvider>();

if (provider.loading) {
  return const Center(child: CircularProgressIndicator());
}

final posts = provider.posts;
final stories = provider.stories;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Media"),
        bottom: TabBar(
          controller: _tabController,
          tabs:  [
             Tab(text: "Posts"),
            Tab(text: "Stories"),
            
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _postsGrid(posts),
          _storiesGrid(stories),
        ],
      ),
    );
  }
}


