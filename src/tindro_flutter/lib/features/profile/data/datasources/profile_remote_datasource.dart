import '../../../../core/network/api_client.dart';
import '../../domain/entities/profile_entity.dart';

class ProfileRemoteDataSource {
  final ApiClient api;

  ProfileRemoteDataSource(this.api);

  Future<ProfileEntity> getMe() async {
    final res = await api.get("/api/users/me");
    return ProfileEntity.fromJson(res);
  }
  Future<void> updateProfile({
  required String fullName,
  required String about,
  required List<String> interests,
  required String phone,
}) async {
  await api.post(
    "/api/users/update",
    data: {
      "fullName": fullName,
      "about": about,
      "interests": interests,
      "phone": phone,
    },
  );
  
}
Future<void> addPhoto(String imageUrl) async {
  await api.post(
    "/api/photos",
    query: {
      "url": imageUrl,
    },
  );
}
}
