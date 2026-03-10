import 'dart:io';
import 'package:flutter/material.dart';
import '../domain/repositories/feed_repository.dart';

class FeedProvider extends ChangeNotifier {
  final FeedRepository repo;

  FeedProvider(this.repo);

  bool loading = false;

  Future<void> createPost({
    required File image,
    required String caption,
    required List<String> tags,
  }) async {
    loading = true;
    notifyListeners();

    await repo.createPost(
      image: image,
      caption: caption,
      tags: tags,
    );

    loading = false;
    notifyListeners();
  }
}
