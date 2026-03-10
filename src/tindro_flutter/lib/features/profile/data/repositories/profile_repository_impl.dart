import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remote;

  ProfileRepositoryImpl(this.remote);

  @override
  Future<ProfileEntity> getMe() {
    return remote.getMe();
  }
  @override
  Future<void> updateProfile({
  required String fullName,
  required String about,
  required List<String> interests,
  required String phone,
}) async {
  await remote.updateProfile(
    fullName: fullName,
    about: about,
    interests: interests,
    phone: phone,
  ); 
   
}
  @override
  Future<void> addPhoto(String imageUrl) {
    return remote.addPhoto(imageUrl);
  }
}