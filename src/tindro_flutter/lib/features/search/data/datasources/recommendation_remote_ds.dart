import '../../../../core/network/api_client.dart';
import '../../domain/entities/profile_entity.dart';

class RecommendationRemoteDS {
  final ApiClient api;
  RecommendationRemoteDS(this.api);

  Future<List<ProfileEntity>> discover({
    String? keyword,
  }) async {
    final res = await api.get(
      "/api/v1/recommendations/discover",
      query: {
        if (keyword != null) "q": keyword,
      },
    );

    return (res["recommendations"] as List)
        .map((e) => ProfileEntity.fromJson(e))
        .toList();
  }
}
