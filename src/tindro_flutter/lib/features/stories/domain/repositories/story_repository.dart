
import '../entities/story_entity.dart';
abstract class StoriesRepository {
  Future<List<StoryEntity>> getStories();
}