import 'dart:io';

abstract class StoryRepository {
  Future<void> createStory(File image);
}
