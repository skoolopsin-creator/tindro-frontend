import '../entities/comment_entity.dart';

abstract class CommentRepository {
  Future<List<CommentEntity>> getComments(String postId);
  Future<void> addComment(String postId, String message);
  Future<void> likeComment(String commentId);
}