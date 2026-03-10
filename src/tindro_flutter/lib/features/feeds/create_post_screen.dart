import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'provider/feed_provider.dart';

class CreatePostScreen extends StatefulWidget {
  
  const CreatePostScreen({super.key});
    @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
  }
class _CreatePostScreenState extends State<CreatePostScreen> {

File? image;
final captionCtrl = TextEditingController();
final tagsCtrl = TextEditingController();
final picker = ImagePicker();

 Future<void> pickImage() async {
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        image = File(file.path);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
     final feed = context.watch<FeedProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Post"), 
        actions: [
          TextButton(
            onPressed: feed.loading
                ? null
                : () async {
                    if (image == null) return;

                    await context.read<FeedProvider>().createPost(
                          image: image!,
                          caption: captionCtrl.text,
                          tags: tagsCtrl.text.split(","),
                        );

                    Navigator.pop(context);
                  },
            child: const Text(
              "Post",
              style: TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Image Picker Placeholder
GestureDetector(
  onTap: pickImage,
  child: Container(
    height: 220,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(20),
      image: image != null
          ? DecorationImage(image: FileImage(image!), fit: BoxFit.cover)
          : null,
    ),
    child: image == null
        ? const Center(child: Icon(Icons.add_a_photo, size: 40))
        : null,
  ),
),

            const SizedBox(height: 20),

            /// Caption
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Write something...",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Tag
            TextField(
              decoration: InputDecoration(
                hintText: "Add tag (Travel, Music...)",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
