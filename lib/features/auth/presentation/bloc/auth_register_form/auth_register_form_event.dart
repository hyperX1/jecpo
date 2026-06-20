part of 'auth_register_form_bloc.dart';

sealed class RegisterFormEvent extends Equatable {
  const RegisterFormEvent();

  @override
  List<Object?> get props => [];
}

class RegisterFormFirstNameChangedEvent extends RegisterFormEvent {
  final String firstName;

  const RegisterFormFirstNameChangedEvent(this.firstName);

  @override
  List<Object?> get props => [firstName];
}

class RegisterFormLastNameChangedEvent extends RegisterFormEvent {
  final String lastName;

  const RegisterFormLastNameChangedEvent(this.lastName);

  @override
  List<Object?> get props => [lastName];
}

class RegisterFormPhoneChangedEvent extends RegisterFormEvent {
  final String phone;

  const RegisterFormPhoneChangedEvent(this.phone);

  @override
  List<Object?> get props => [phone];
}

class RegisterFormCountryCodeChangedEvent extends RegisterFormEvent {
  final String countryCode;

  const RegisterFormCountryCodeChangedEvent(this.countryCode);

  @override
  List<Object?> get props => [countryCode];
}

class RegisterFormUserTypeChangedEvent extends RegisterFormEvent {
  final String userType;

  const RegisterFormUserTypeChangedEvent(this.userType);

  @override
  List<Object?> get props => [userType];
}

class RegisterFormEmailChangedEvent extends RegisterFormEvent {
  final String email;

  const RegisterFormEmailChangedEvent(this.email);

  @override
  List<Object?> get props => [email];
}

class RegisterFormLocationChangedEvent extends RegisterFormEvent {
  final String location;

  const RegisterFormLocationChangedEvent(this.location);

  @override
  List<Object?> get props => [location];
}

class RegisterFormPasswordChangedEvent extends RegisterFormEvent {
  final String password;

  const RegisterFormPasswordChangedEvent(this.password);

  @override
  List<Object?> get props => [password];
}

class RegisterFormConfirmPasswordChangedEvent extends RegisterFormEvent {
  final String confirmPassword;

  const RegisterFormConfirmPasswordChangedEvent(this.confirmPassword);

  @override
  List<Object?> get props => [confirmPassword];
}

class RegisterFormIsAgreeTermAndCondChangedEvent extends RegisterFormEvent {
  final bool? isAgreeTermAndCond;

  const RegisterFormIsAgreeTermAndCondChangedEvent(this.isAgreeTermAndCond);

  @override
  List<Object?> get props => [isAgreeTermAndCond];
}
