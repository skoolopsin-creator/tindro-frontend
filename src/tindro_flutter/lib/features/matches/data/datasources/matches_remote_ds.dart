import '../../../../core/network/api_client.dart';
import '../../domain/entities/match_entity.dart';

class MatchesRemoteDS {
  final ApiClient api;
  MatchesRemoteDS(this.api);

  Future<List<MatchEntity>> getMatches() async {
    final res = await api.get("/api/v1/recommendations/discover");

    return (res["recommendations"] as List)
        .map((e) => MatchEntity.fromJson(e))
        .toList();
  }
  Future<MatchEntity> getProfileById(String id) async {
  final res = await api.get("/api/v1/recommendations/profile/$id");
  return MatchEntity.fromJson(res);
}

}
