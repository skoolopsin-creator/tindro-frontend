import '../../domain/entities/interest_entity.dart';
import '../../domain/repositories/interest_repository.dart';
import '../datasources/interest_remote_datasource.dart';

class InterestRepositoryImpl implements InterestRepository {
  final InterestRemoteDataSource remote;

  InterestRepositoryImpl(this.remote);

  @override
  Future<List<InterestEntity>> getMyInterests() {
    return remote.getMyInterests();
  }

  @override
  Future<void> addInterest(String name, String category) {
    return remote.addInterest(name, category);
  }
}
