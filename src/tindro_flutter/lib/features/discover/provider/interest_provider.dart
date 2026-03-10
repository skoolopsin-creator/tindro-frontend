
import 'package:flutter/material.dart';

import '../domain/entities/interest_entity.dart';
import '../domain/repositories/interest_repository.dart';

class InterestProvider extends ChangeNotifier {
  final InterestRepository repo;

  InterestProvider(this.repo);

  bool loading = false;
  List<InterestEntity> interests = [];

  Future<void> load() async {
    loading = true;
    notifyListeners();

    interests = await repo.getMyInterests();

    loading = false;
    notifyListeners();
  }

  Future<void> add(String name, String category) async {
    await repo.addInterest(name, category);
    await load();
  }
}
