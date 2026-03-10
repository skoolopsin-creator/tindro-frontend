import '../entities/post_entity.dart';
import '../entities/story_entity.dart';

abstract class MediaRepository {
  Future<List<PostEntity>> getPosts();
  Future<List<StoryEntity>> getStories();
}
