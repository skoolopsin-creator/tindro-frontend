// domain/repositories/auth_repository.dart
import '../entities/auth_entity.dart';
abstract class AuthRepository {
  Future<AuthEntity> loginWithFirebase(String firebaseToken);
}


