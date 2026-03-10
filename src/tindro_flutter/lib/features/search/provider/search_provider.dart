import 'package:flutter/material.dart';
import '../domain/entities/profile_entity.dart';
import '../domain/repositories/recommendation_repository.dart';

class SearchProvider extends ChangeNotifier {
  final RecommendationRepository repo;

  SearchProvider(this.repo);

  List<ProfileEntity> profiles = [];
  bool loading = false;

  Future<void> load(String? keyword) async {
    loading = true;
    notifyListeners();

    profiles = await repo.discover(keyword);

    loading = false;
    notifyListeners();
  }
}
