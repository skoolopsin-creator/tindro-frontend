import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'provider/story_provider.dart';

class CreateStoryScreen extends StatefulWidget {
  const CreateStoryScreen({super.key});
  @override
  State<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends State<CreateStoryScreen> {
File? image;
final picker = ImagePicker();

Future<void> pickImage() async {
  final file = await picker.pickImage(source: ImageSource.gallery);
  if (file != null) {
    setState(() => image = File(file.path));
  }
}

  @override
  Widget build(BuildContext context) {
    final storyProvider = context.watch<StoryProvider>();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// Story Preview
         GestureDetector(
  onTap: pickImage,
  child: Container(
    color: Colors.grey.shade900,
    child: image != null
        ? Image.file(image!, fit: BoxFit.cover)
        : const Center(
            child: Icon(Icons.add_photo_alternate,
                size: 50, color: Colors.white),
          ),
  ),
),


          /// Close
          Positioned(
            top: 40,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          /// Share
          Positioned(
            bottom: 30,
            right: 20,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                shape: const StadiumBorder(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              ),
              onPressed: storyProvider.loading
    ? null
    : () async {
        if (image == null) return;

        await context
            .read<StoryProvider>()
            .createStory(image!);

        Navigator.pop(context);
      },

              child: const Text("Share Story"),
            ),
          ),
        ],
      ),
    );
  }
}
