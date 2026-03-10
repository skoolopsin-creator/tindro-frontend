import '../../domain/entities/filter_preferences_entity.dart';
import '../../domain/repositories/filter_repository.dart';
import '../datasources/filter_remote_datasource.dart';

class FilterRepositoryImpl implements FilterRepository {
  final FilterRemoteDataSource remote;
  FilterRepositoryImpl(this.remote);

  @override
  Future<List<dynamic>> applyFilters(FilterPreferencesEntity prefs) {
    return remote.applyFilters(prefs);
  }
}
