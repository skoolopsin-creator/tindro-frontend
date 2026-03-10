import 'dart:io';
import '../../../../core/network/api_client.dart';

class StoryRemoteDataSource {
  final ApiClient api;
  StoryRemoteDataSource(this.api);

  Future<void> createStory(File image) async {
    await api.multipart(
      "/api/stories",
      files: {"image": image},
      data: {},
    );
  }
}
