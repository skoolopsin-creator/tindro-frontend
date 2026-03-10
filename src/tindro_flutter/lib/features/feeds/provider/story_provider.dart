import 'dart:io';
import 'package:flutter/material.dart';
import '../domain/repositories/story_repository.dart';

class StoryProvider extends ChangeNotifier {
  final StoryRepository repo;

  StoryProvider(this.repo);

  bool loading = false;

  Future<void> createStory(File image) async {
    loading = true;
    notifyListeners();

    await repo.createStory(image);

    loading = false;
    notifyListeners();
  }
}
