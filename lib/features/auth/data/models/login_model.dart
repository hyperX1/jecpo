class LoginRequestModel{
  String? email;
  String? password;
   LoginRequestModel({
    required this.email,
    required this.password,
  });

  LoginRequestModel copyWith({String? email, String? password}) {
    return LoginRequestModel(
      email: email ??  "",
      password: password ??  "",
    );
  }
}
