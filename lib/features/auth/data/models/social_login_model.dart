class SocialLoginModel {
  String? email;
   String? name;
   String? providerId;
   String? providerName;

   SocialLoginModel({
    required this.email,
    required this.providerId,
    required this.name,
    required this.providerName,
  });

  SocialLoginModel copyWith({String? email, String? name, String? providerId, String? providerName}) {
    return SocialLoginModel(
      email: email ??  "",
      name: name ??  "",
      providerId: providerId ?? "",
      providerName: providerName ?? ""
    );
  }
}