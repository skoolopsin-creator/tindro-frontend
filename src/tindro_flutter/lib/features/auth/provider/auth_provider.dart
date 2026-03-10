// provider/auth_provider.dart
import '../../../core/router/router_notifier.dart';

import 'package:flutter/material.dart';
import '../domain/usecases/send_otp_usecase.dart';
import '../domain/usecases/verify_otp_usecase.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/token_storage.dart';
class AuthProvider extends ChangeNotifier {
  final SendOtpUseCase sendOtp;
  final VerifyOtpUseCase verifyOtp;
  final ApiClient apiClient;
  bool sessionChecked = false;
  bool loading = false;
  String? token;
  String? error;
 static AuthProvider? notifier;
  AuthProvider(
    this.sendOtp,
    this.verifyOtp,
    this.apiClient,
  )
  
  {
    notifier = this;   // 👈 important
  }

 Future<void> sendOtpToPhone(String phone) async {
  loading = true;
  notifyListeners();

  try {
    await sendOtp(phone);
  } catch (e) {
    error = e.toString();
  } finally {
    loading = false;
    notifyListeners();
  }
}

Future<void> verify(String otp) async {
  loading = true;
  error = null;
  notifyListeners();

  try {
    final auth = await verifyOtp(otp);

print("✅ BACKEND TOKEN => ${auth.accessToken}");
    token = auth.accessToken;
       apiClient.setToken(auth.accessToken);

    await TokenStorage.saveTokens(
  accessToken: auth.accessToken,
  refreshToken: auth.refreshToken,
);
      sessionChecked = true;
    routerNotifier.refresh();

    notifyListeners(); 
  } catch (e) {

    error = e.toString();
  } finally {
    loading = false;
    notifyListeners();
  }
}
Future<void> restoreSession() async {
  loading = true;
  notifyListeners();

    final savedAccessToken = await TokenStorage.readAccessToken();
  if (savedAccessToken != null &&
        savedAccessToken.isNotEmpty) {
      token = savedAccessToken;
      apiClient.setToken(savedAccessToken);
    }
  sessionChecked = true;
  loading = false;
  routerNotifier.refresh(); // 🔥 VERY IMPORTANT
  notifyListeners();
}
Future<void> logout() async {
  token = null;

  await TokenStorage.clear();
  apiClient.setToken(""); // clear api token

  sessionChecked = true;

  notifyListeners();
  routerNotifier.refresh();
}


}
