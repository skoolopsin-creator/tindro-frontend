import 'package:flutter/material.dart';
import '../domain/entities/comment_entity.dart';
import '../domain/repositories/comment_repository.dart';

class CommentProvider extends ChangeNotifier {
  final CommentRepository repo;

  CommentProvider(this.repo);

  List<CommentEntity> comments = [];
  bool loading = false;

  Future<void> load(String postId) async {
    loading = true;
    notifyListeners();

    comments = await repo.getComments(postId);

    loading = false;
    notifyListeners();
  }

  Future<void> add(String postId, String text) async {
    await repo.addComment(postId, text);
    await load(postId);
  }

  Future<void> toggleLike(String id) async {
    await repo.likeComment(id);
  }
}
