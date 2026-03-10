import '../datasources/media_remote_datasource.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/entities/story_entity.dart';
import '../../domain/repositories/media_repository.dart';
class MediaRepositoryImpl implements MediaRepository {
  final MediaRemoteDataSource remote;

  MediaRepositoryImpl(this.remote);

  @override
  Future<List<PostEntity>> getPosts() {
    return remote.getPosts();
  }

  @override
  Future<List<StoryEntity>> getStories() {
    return remote.getStories();
  }
}
