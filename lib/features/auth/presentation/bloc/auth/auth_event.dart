part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginEvent(this.email, this.password);

  @override
  List<Object?> get props => [email, password];
}

class AuthSocialLoginEvent extends AuthEvent {
  final String email;
  final String name;
  final String providerId;
  final String providerName;

  const AuthSocialLoginEvent({
    required this.email,
    required this.providerId,
    required this.name,
    required this.providerName,
  });

  @override
  List<Object?> get props => [email, providerId];
}

class AuthRegisterEvent extends AuthEvent {
  final String email;
  final String password;
  final String confirmPassword;
  final String firstName;
  final String lastName;
  final String countryCode;
  final String phone;
  final String userType;
  final String location;

  const AuthRegisterEvent(
      {required this.email,
      required this.password,
      required this.confirmPassword,
      required this.firstName,
      required this.lastName,
      required this.countryCode,
      required this.phone,
      required this.userType,
      required this.location});

  @override
  List<Object?> get props => [
        email,
        password,
        confirmPassword,
        firstName,
        lastName,
        countryCode,
        phone,
        userType,
        location
      ];
}

class AuthLogoutEvent extends AuthEvent {}

class AuthCheckUserTypeEvent extends AuthEvent {}

class AuthSelectUserTypeEvent extends AuthEvent {
  UserType userType;

  AuthSelectUserTypeEvent(this.userType);

  @override
  List<Object?> get props => [userType];
}
