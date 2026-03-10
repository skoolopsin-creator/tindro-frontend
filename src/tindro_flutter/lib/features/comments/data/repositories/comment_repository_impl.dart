import '../../domain/entities/comment_entity.dart';
import '../../domain/repositories/comment_repository.dart';
import '../datasources/comment_remote_datasource.dart';

class CommentRepositoryImpl implements CommentRepository {
  final CommentRemoteDataSource remote;

  CommentRepositoryImpl(this.remote);

  @override
  Future<List<CommentEntity>> getComments(String postId) {
    return remote.getComments(postId);
  }

  @override
  Future<void> addComment(String postId, String message) {
    return remote.addComment(postId, message);
  }

  @override
  Future<void> likeComment(String commentId) {
    return remote.likeComment(commentId);
  }
}
