import '../../../../core/network/api_client.dart';
import '../../domain/entities/comment_entity.dart';

class CommentRemoteDataSource {
  final ApiClient api;

  CommentRemoteDataSource(this.api);

  Future<List<CommentEntity>> getComments(String postId) async {
    final res = await api.get("/api/v1/posts/$postId/comments");

    return (res as List)
        .map((e) => CommentEntity.fromJson(e))
        .toList();
  }

  Future<void> addComment(String postId, String message) async {
    await api.post(
      "/api/v1/posts/$postId/comments",
      data: {"message": message},
    );
  }

  Future<void> likeComment(String commentId) async {
    await api.post("/api/v1/comments/$commentId/like");
  }
}
