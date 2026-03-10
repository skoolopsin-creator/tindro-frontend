import '../entities/filter_preferences_entity.dart';

abstract class FilterRepository {
  Future<List<dynamic>> applyFilters(FilterPreferencesEntity prefs);
}
