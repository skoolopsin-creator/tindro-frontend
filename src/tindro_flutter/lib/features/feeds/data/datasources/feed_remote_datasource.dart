import 'dart:io';
import '../../../../core/network/api_client.dart';

class FeedRemoteDataSource {
  final ApiClient api;
  FeedRemoteDataSource(this.api);

  Future<void> createPost({
    required File image,
    required String caption,
    required List<String> tags,
  }) async {
    await api.multipart(
      "/api/posts",
      files: {"image": image},
      data: {
        "caption": caption,
        "tags": tags.join(","),
      },
    );
  }
}
