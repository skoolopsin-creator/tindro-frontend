import '../../domain/entities/match_entity.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_ds.dart';

class MatchesRepoImpl implements MatchesRepository {
  final MatchesRemoteDS remote;

  MatchesRepoImpl(this.remote);

  @override
  Future<List<MatchEntity>> getMatches() {
    return remote.getMatches();
  }
  @override
Future<MatchEntity> getProfileById(String userId) {
  return remote.getProfileById(userId);
}

}
