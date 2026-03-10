import 'dart:io';

abstract class FeedRepository {
  Future<void> createPost({
    required File image,
    required String caption,
    required List<String> tags,
  });
}
