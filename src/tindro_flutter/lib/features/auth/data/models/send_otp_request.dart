// data/models/send_otp_request.dart
class SendOtpRequest {
  final String phone;
  SendOtpRequest(this.phone);

  Map<String, dynamic> toJson() => {"phone": phone};
}
