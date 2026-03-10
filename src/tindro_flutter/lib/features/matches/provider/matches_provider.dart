import 'package:flutter/material.dart';
import '../domain/entities/match_entity.dart';
import '../domain/repositories/matches_repository.dart';

class MatchesProvider extends ChangeNotifier {
  final MatchesRepository repo;

  MatchesProvider(this.repo);

  bool loading = false;
  List<MatchEntity> matches = [];


MatchEntity? selectedProfile;

  Future<void> loadMatches() async {
    loading = true;
    notifyListeners();

    matches = await repo.getMatches();

    loading = false;
    notifyListeners();
  }
  Future<void> loadProfile(String userId) async {
  try {
    loading = true;
    notifyListeners();

    selectedProfile = await repo.getProfileById(userId);
  } catch (e) {
    debugPrint("Load profile error: $e");
  } finally {
    loading = false;
    notifyListeners();
  }
}

}
