// data/models/verify_otp_request.dart
class VerifyOtpRequest {
  final String phone;
  final String otp;

  VerifyOtpRequest(this.phone, this.otp);

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "otp": otp,
  };
}
