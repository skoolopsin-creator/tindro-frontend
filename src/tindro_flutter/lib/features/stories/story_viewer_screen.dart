import 'package:flutter/material.dart';
import 'provider/story_provider.dart';

import 'package:provider/provider.dart';

import 'dart:async';
class StoryViewerScreen extends StatefulWidget {
 
  final int startIndex;

    const StoryViewerScreen({
    super.key,
    required this.startIndex,
  });

  @override
  State<StoryViewerScreen> createState() => _StoryViewerScreenState();
}
class _StoryViewerScreenState extends State<StoryViewerScreen> {
  late int index;
  double progress = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    index = widget.startIndex;
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
  if (!mounted) return;

  setState(() {
    progress += 0.01;
    if (progress >= 1) next();
  });
});

  }

void next() {
  final stories = context.read<StoriesProvider>().stories;

  if (index + 1 >= stories.length) {
    Navigator.pop(context);
    return;
  }

  setState(() {
    index++;
    progress = 0;
  });

  startTimer(); // 🔥 restart progress for next story
}

  void previous() {
  if (index == 0) return;

  setState(() {
    index--;
    progress = 0;
  });

  startTimer(); // restart timer
}


  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stories = context.watch<StoriesProvider>().stories;

    if (stories.isEmpty) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final story = stories[index];

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTapDown: (d) {
          if (d.localPosition.dx <
              MediaQuery.of(context).size.width / 2) {
            previous();
          } else {
            next();
          }
        },
        child: Stack(
          children: [
            Center(
              child: Image.network(story.imageUrl, fit: BoxFit.cover),
            ),

            Positioned(
              top: 40,
              left: 12,
              right: 12,
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white24,
                color: Colors.white,
              ),
            ),

            Positioned(
              top: 60,
              left: 16,
              child: Text(
                story.userName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Positioned(
              top: 30,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
