import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/recommendation_repository.dart';
import '../datasources/recommendation_remote_ds.dart';

class RecommendationRepoImpl implements RecommendationRepository {
  final RecommendationRemoteDS remote;
  RecommendationRepoImpl(this.remote);

  @override
  Future<List<ProfileEntity>> discover(String? keyword) {
    return remote.discover(keyword: keyword);
  }
}
