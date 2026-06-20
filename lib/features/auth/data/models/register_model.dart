class RegisterRequestModel {
  String? username;
  String? email;
  String? password;
  String? confirmPassword;
  String? firstName;
  String? lastName;
  String? countryCode;
  String? phone;
  String? userType;

  RegisterRequestModel({
    required this.username,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.firstName,
    required this.lastName,
    required this.countryCode,
    required this.phone,
    required this.userType,
  });

  RegisterRequestModel copyWith({
    String? username,
    String? email,
    String? password,
    String? confirmPassword,
    String? firstName,
    String? lastName,
    String? countryCode,
    String? phone,
    String? userType,
  }) {
    return RegisterRequestModel(
      username: username ?? "",
      email: email ?? "",
      password: password ?? "",
      confirmPassword: confirmPassword ?? "",
      firstName: firstName ?? "",
      lastName: lastName ?? "",
      countryCode: countryCode ?? "",
      phone: phone ?? "",
      userType: userType ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "username": username,
      "email": email,
      "password": password,
      "confirmPassword": confirmPassword,
      "firstName": firstName,
      "lastName": lastName,
      "countryCode": countryCode,
      "phone": phone,
      "userType": userType,
    };
  }
}
