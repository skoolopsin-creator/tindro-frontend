import '../../../../core/network/api_client.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/entities/story_entity.dart';

class MediaRemoteDataSource {
  final ApiClient api;
  MediaRemoteDataSource(this.api);

  Future<List<PostEntity>> getPosts() async {
    final res = await api.get("/api/media/posts");
    return (res as List)
        .map((e) => PostEntity.fromJson(e))
        .toList();
  }

  Future<List<StoryEntity>> getStories() async {
    final res = await api.get("/api/media/stories");
    return (res as List)
        .map((e) => StoryEntity.fromJson(e))
        .toList();
  }
}
