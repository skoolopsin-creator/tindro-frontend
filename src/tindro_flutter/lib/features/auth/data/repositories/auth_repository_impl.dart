// data/repositories/auth_repository_impl.dart
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<AuthEntity> loginWithFirebase(String firebaseToken) {
    return remote.loginWithFirebase(firebaseToken);
  }
}

