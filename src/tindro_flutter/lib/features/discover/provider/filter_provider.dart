import 'package:flutter/material.dart';
import '../domain/entities/filter_preferences_entity.dart';
import '../domain/repositories/filter_repository.dart';

class FilterProvider extends ChangeNotifier {
  final FilterRepository repo;
  FilterProvider(this.repo);

  bool loading = false;

  Future<void> apply(FilterPreferencesEntity prefs) async {
    loading = true;
    notifyListeners();

    await repo.applyFilters(prefs);

    loading = false;
    notifyListeners();
  }
}
