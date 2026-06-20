class OtpModel {
  final String email;
  final String otp;

  const OtpModel({required this.email, required this.otp});

  OtpModel copyWith({String? email, String? otp}) {
    return OtpModel(email: email ?? (this.email), otp: otp ?? (this.otp));
  }
}
