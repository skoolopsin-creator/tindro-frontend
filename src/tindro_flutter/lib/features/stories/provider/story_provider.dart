import 'package:flutter/material.dart';
import '../domain/entities/story_entity.dart';
import '../domain/repositories/story_repository.dart';

class StoriesProvider extends ChangeNotifier {
  final StoriesRepository repo;

  StoriesProvider(this.repo);

  List<StoryEntity> stories = [];
  bool loading = false;

  Future<void> loadStories() async {
    loading = true;
    notifyListeners();

    stories = await repo.getStories();

    loading = false;
    notifyListeners();
  }
}
