import '../../domain/entities/story_entity.dart';
import '../../domain/repositories/story_repository.dart';
import '../datasources/story_remote_datasource.dart';

class StoriesRepositoryImpl implements StoriesRepository {
  final StoriesRemoteDataSource remote;
  StoriesRepositoryImpl(this.remote);

  @override
  Future<List<StoryEntity>> getStories() {
    return remote.getStories();
  }
}
