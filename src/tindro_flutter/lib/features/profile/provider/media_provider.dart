import 'package:flutter/material.dart';
import '../domain/entities/post_entity.dart';
import '../domain/entities/story_entity.dart';
import '../domain/repositories/media_repository.dart';

class MediaProvider extends ChangeNotifier {
  final MediaRepository repo;

  MediaProvider(this.repo);

  bool loading = false;
  List<PostEntity> posts = [];
  List<StoryEntity> stories = [];

  Future<void> load() async {
    loading = true;
    notifyListeners();

    posts = await repo.getPosts();
    stories = await repo.getStories();

    loading = false;
    notifyListeners();
  }
}
