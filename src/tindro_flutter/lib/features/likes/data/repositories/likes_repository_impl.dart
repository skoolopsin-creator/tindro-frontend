import '../datasources/likes_remote_datasource.dart';
import '../../domain/repositories/likes_repository.dart';
import '../../domain/entities/like_user_entity.dart';

class LikesRepositoryImpl implements LikesRepository {
  final LikesRemoteDataSource remote;
  LikesRepositoryImpl(this.remote);

  @override
  Future<List<LikeUserEntity>> getLikes() {
    return remote.getLikes();
  }

  @override
  Future<List<LikeUserEntity>> getLikesPremium() {
    return remote.getLikesPremium();
  }
}
