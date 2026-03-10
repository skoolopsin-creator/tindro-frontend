import '../../../../core/network/api_client.dart';
import '../../domain/entities/like_user_entity.dart';

class LikesRemoteDataSource {
  final ApiClient api;
  LikesRemoteDataSource(this.api);

  Future<List<LikeUserEntity>> getLikes() async {
    final res = await api.get("/api/likes");
    return (res as List)
        .map((e) => LikeUserEntity.fromJson(e))
        .toList();
  }

  Future<List<LikeUserEntity>> getLikesPremium() async {
    final res = await api.get("/api/likes/premium");
    return (res as List)
        .map((e) => LikeUserEntity.fromJson(e))
        .toList();
  }
}
