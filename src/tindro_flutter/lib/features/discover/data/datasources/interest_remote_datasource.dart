import '../../../../core/network/api_client.dart';

import '../../domain/entities/interest_entity.dart';
class InterestRemoteDataSource {
  final ApiClient api;

  InterestRemoteDataSource(this.api);

  Future<List<InterestEntity>> getMyInterests() async {
    final res = await api.get("/api/v1/recommendations/interests");
    return (res as List).map((e) => InterestEntity.fromJson(e)).toList();
  }

  Future<void> addInterest(String name, String category) async {
    await api.post(
      "/api/v1/recommendations/interests",
      data: {
        "interestName": name,
        "category": category,
        "confidenceScore": 0.8
      },
    );
  }
}
