import '../entities/like_user_entity.dart';

abstract class LikesRepository {
  Future<List<LikeUserEntity>> getLikes();
  Future<List<LikeUserEntity>> getLikesPremium();
}
