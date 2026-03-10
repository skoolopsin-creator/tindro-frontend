import '../../../../core/network/api_client.dart';
import '../../domain/entities/discover_user_entity.dart';

class DiscoverRemoteDataSource {
  final ApiClient api;
  DiscoverRemoteDataSource(this.api);

  Future<List<DiscoverUserEntity>> getDiscoverUsers() async {
    final res = await api.get("/api/discover");

    return (res as List)
        .map((e) => DiscoverUserEntity.fromJson(e))
        .toList();
  }
}
