import 'package:firebase_auth/firebase_auth.dart';
import '../repositories/auth_repository.dart';
import '../entities/auth_entity.dart';
import 'send_otp_usecase.dart';

class VerifyOtpUseCase {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final SendOtpUseCase _sendOtp;
  final AuthRepository _repo;

  VerifyOtpUseCase(this._sendOtp, this._repo);

 Future<AuthEntity> call(String otp) async {
  final verId = _sendOtp.verificationId;

  if (verId == null) {
    throw Exception("OTP not requested");
  }

  final credential = PhoneAuthProvider.credential(
    verificationId: verId,
    smsCode: otp,
  );

  final userCred =
      await _auth.signInWithCredential(credential);

  final user = userCred.user;
  if (user == null) {
    throw Exception("Firebase user is null");
  }
  print("🆔 Firebase UID: ${user.uid}");
  print("📞 Firebase Phone: ${user.phoneNumber}");
  final firebaseToken = await user.getIdToken(true);

  

  if (firebaseToken == null || firebaseToken.isEmpty) {
    throw Exception("Failed to get Firebase ID token");
  }

  print("🔥 FIREBASE TOKEN:");
  print(firebaseToken);
  print("🔥 TOKEN LENGTH: ${firebaseToken.length}");

  // ✅ Now token is guaranteed non-null
  return await _repo.loginWithFirebase(firebaseToken);
}
}
