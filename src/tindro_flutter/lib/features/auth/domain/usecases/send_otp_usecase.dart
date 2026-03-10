import 'package:firebase_auth/firebase_auth.dart';

class SendOtpUseCase {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String? verificationId;

  Future<void> call(String phone) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: "+91$phone",
      timeout: const Duration(seconds: 60),

      verificationCompleted: (credential) async {
        await _auth.signInWithCredential(credential);
      },

      verificationFailed: (e) {
        throw Exception(e.message);
      },

      codeSent: (verId, _) {
        verificationId = verId;
      },

      codeAutoRetrievalTimeout: (verId) {
        verificationId = verId;
      },
    );
  }
}
