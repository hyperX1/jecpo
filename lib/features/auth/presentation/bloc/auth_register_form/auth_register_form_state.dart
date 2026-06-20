part of 'auth_register_form_bloc.dart';

sealed class RegisterFormState extends Equatable {
  final String email;
  final String password;
  final String confirmPassword;
  final bool isValid;
  final String firstName;
  final String lastName;
  final String countryCode;
  final String phone;
  final String userType;
  final bool? isAgreeTermAndCond;
  final String location;


  const RegisterFormState(
      {required this.email,
      required this.password,
      required this.confirmPassword,
      required this.isValid,
      required this.firstName,
      required this.lastName,
      required this.countryCode,
      required this.phone,
      required this.userType,
      required this.isAgreeTermAndCond,
      required this.location});
  @override
  List<Object?> get props => [
        email,
        password,
        confirmPassword,
        isValid,
        firstName,
        lastName,
        countryCode,
        phone,
        userType,
        isAgreeTermAndCond,
    location
      ];
}

class RegisterFormInitialState extends RegisterFormState {
  const RegisterFormInitialState()
      : super(
            email: "",
            password: "",
            confirmPassword: "",
            isValid: false,
            firstName: "",
            lastName: "",
            countryCode: "",
            phone: "",
            userType: "",
            isAgreeTermAndCond: false,
      location: "");
}

class RegisterFormDataState extends RegisterFormState {
  final String inputEmail;
  final String inputPassword;
  final String inputConfirmPassword;
  final bool inputIsValid;
  final String firstName;
  final String lastName;
  final String countryCode;
  final String phone;
  final String userType;
  final bool? isAgreeTermAndCond;
  final String location;

  const RegisterFormDataState(
      {required this.inputEmail,
      required this.inputPassword,
      required this.inputConfirmPassword,
      required this.inputIsValid,
      required this.firstName,
      required this.lastName,
      required this.countryCode,
      required this.phone,
      required this.userType,
      required this.isAgreeTermAndCond,
      required this.location})
      : super(
            email: inputEmail,
            password: inputPassword,
            confirmPassword: inputConfirmPassword,
            isValid: inputIsValid,
            firstName: firstName,
            lastName: lastName,
            countryCode: countryCode,
            phone: phone,
            userType: userType,
            isAgreeTermAndCond: isAgreeTermAndCond,
      location:location);
  @override
  List<Object?> get props => [
        inputEmail,
        inputPassword,
        inputConfirmPassword,
        inputIsValid,
        firstName,
        lastName,
        countryCode,
        phone,
        userType,
        isAgreeTermAndCond,
    location
      ];
}
