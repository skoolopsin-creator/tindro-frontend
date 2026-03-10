import '../../../../core/network/api_client.dart';
import '../../domain/entities/story_entity.dart';

class StoriesRemoteDataSource {
  final ApiClient api;
  StoriesRemoteDataSource(this.api);

  Future<List<StoryEntity>> getStories() async {
    final res = await api.get("/api/v1/stories");
    return (res as List)
        .map((e) => StoryEntity.fromJson(e))
        .toList();
  }
}
