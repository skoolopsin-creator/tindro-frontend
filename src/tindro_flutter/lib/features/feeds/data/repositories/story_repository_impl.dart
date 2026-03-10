import 'dart:io';
import '../../domain/repositories/story_repository.dart';
import '../datasources/story_remote_datasource.dart';

class StoryRepositoryImpl implements StoryRepository {
  final StoryRemoteDataSource remote;

  StoryRepositoryImpl(this.remote);

  @override
  Future<void> createStory(File image) {
    return remote.createStory(image);
  }
}
