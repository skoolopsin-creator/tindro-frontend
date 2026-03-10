import '../datasources/feed_remote_datasource.dart';
import '../../domain/repositories/feed_repository.dart';
import 'dart:io';
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remote;
  FeedRepositoryImpl(this.remote);

  @override
  Future<void> createPost({
    required File image,
    required String caption,
    required List<String> tags,
  }) {
    return remote.createPost(
      image: image,
      caption: caption,
      tags: tags,
    );
  }
}
