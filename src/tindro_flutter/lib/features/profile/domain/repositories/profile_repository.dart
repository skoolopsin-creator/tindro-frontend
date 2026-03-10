import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  /// Fetch logged-in user's profile
  Future<ProfileEntity> getMe();
  Future<void> updateProfile({
  required String fullName,
  required String about,
  required List<String> interests,
  required String phone,
});
Future<void> addPhoto(String imageUrl);
}
