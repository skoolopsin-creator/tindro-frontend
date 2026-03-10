import '../../../../core/network/api_client.dart';
import '../../domain/entities/filter_preferences_entity.dart';

class FilterRemoteDataSource {
  final ApiClient api;
  FilterRemoteDataSource(this.api);

  Future<List<dynamic>> applyFilters(FilterPreferencesEntity prefs) async {
    final res = await api.post(
      "/api/v1/discovery/filters/apply",
      data: prefs.toJson(),
    );

    return res as List;
  }
}
