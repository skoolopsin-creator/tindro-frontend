import '../entities/profile_entity.dart';

abstract class RecommendationRepository {
  Future<List<ProfileEntity>> discover(String? keyword);
}