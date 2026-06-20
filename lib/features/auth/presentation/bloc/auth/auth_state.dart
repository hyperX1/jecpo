part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthState {}

class AuthRegisterLoadingState extends AuthState with LoaderState{}

class AuthRegisterSuccessState extends AuthState {
  final String message;
  final String email;

  const AuthRegisterSuccessState(this.message, this.email);

  @override
  List<Object?> get props => [message, email];
}

class AuthRegisterFailureState extends AuthState {
  final String message;

  const AuthRegisterFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthLoginLoadingState extends AuthState with LoaderState {}

class AuthLoginSuccessState extends AuthState {
  final dynamic data;

  const AuthLoginSuccessState(this.data);

  @override
  List<Object?> get props => [data];
}

class AuthLoginFailureState extends AuthState {
  final String message;

  const AuthLoginFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthLogoutLoadingState extends AuthState with LoaderState {}

class AuthLogoutSuccessState extends AuthState {
  final String message;

  const AuthLogoutSuccessState(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthLogoutFailureState extends AuthState {
  final String message;

  const AuthLogoutFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

// class AuthCheckSignInStatusLoadingState extends AuthState {}
//
// class AuthCheckSignInStatusSuccessState extends AuthState {
//   final dynamic data;
//
//   const AuthCheckSignInStatusSuccessState(this.data);
//
//   @override
//   List<Object?> get props => [data];
// }
//
// class AuthCheckSignInStatusFailureState extends AuthState {
//   final String message;
//
//   const AuthCheckSignInStatusFailureState(this.message);
//
//   @override
//   List<Object?> get props => [message];
// }

class AuthCheckUserTypeLoadingState extends AuthState {}

class AuthCheckUserTypeSuccessState extends AuthState {
  final UserType userType;

  const AuthCheckUserTypeSuccessState(this.userType);

  @override
  List<Object?> get props => [userType];
}

class AuthCheckUserTypeFailureState extends AuthState {
  final String message;

  const AuthCheckUserTypeFailureState(this.message);

  @override
  List<Object?> get props => [message];
}
