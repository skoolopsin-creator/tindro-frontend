import 'package:flutter/material.dart';
import '../domain/entities/like_user_entity.dart';
import '../domain/repositories/likes_repository.dart';

class LikesProvider extends ChangeNotifier {
  final LikesRepository repo;

  LikesProvider(this.repo);

  bool loading = false;
  List<LikeUserEntity> likes = [];

  Future<void> loadLikes() async {
    loading = true;
    notifyListeners();

    likes = await repo.getLikes();

    loading = false;
    notifyListeners();
  }

  Future<void> loadPremiumLikes() async {
    loading = true;
    notifyListeners();

    likes = await repo.getLikesPremium();

    loading = false;
    notifyListeners();
  }
}
