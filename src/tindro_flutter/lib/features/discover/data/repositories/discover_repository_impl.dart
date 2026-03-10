import'../datasources/discover_remote_datasource.dart';
import '../../domain/entities/discover_user_entity.dart';
import '../../domain/repositories/discover_repository.dart';

class DiscoverRepositoryImpl implements DiscoverRepository {
  final DiscoverRemoteDataSource remote;
  DiscoverRepositoryImpl(this.remote);

  @override
  Future<List<DiscoverUserEntity>> getDiscoverUsers() {
    return remote.getDiscoverUsers();
  }
}
