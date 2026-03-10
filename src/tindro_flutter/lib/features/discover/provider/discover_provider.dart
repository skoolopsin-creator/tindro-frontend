import 'package:flutter/material.dart';
import '../domain/entities/discover_user_entity.dart';
import '../domain/repositories/discover_repository.dart';

class DiscoverProvider extends ChangeNotifier {
  final DiscoverRepository repo;

  DiscoverProvider(this.repo);

  bool loading = false;
  List<DiscoverUserEntity> users = [];

  Future<void> loadDiscover() async {
    loading = true;
    notifyListeners();

    users = await repo.getDiscoverUsers();

    loading = false;
    notifyListeners();
  }
}
