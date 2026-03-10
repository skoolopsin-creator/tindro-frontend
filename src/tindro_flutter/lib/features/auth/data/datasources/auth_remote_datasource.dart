import '../../../../core/network/api_client.dart';
import '.././../domain/entities/auth_entity.dart';
class AuthRemoteDataSource {
  final ApiClient api;

  AuthRemoteDataSource(this.api);

 Future<AuthEntity> loginWithFirebase(String token) async {
  final res = await api.post(
    "/api/auth/firebase",
    data: {"firebaseToken": token},
  );

  return AuthEntity(
    accessToken: res["accessToken"],
    refreshToken: res["refreshToken"],
    userId: res["userId"],
  );
}

}

