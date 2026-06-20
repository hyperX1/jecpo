import 'package:equatable/equatable.dart';

abstract class AuthCheckSignInState extends Equatable {
  const AuthCheckSignInState();
  @override
  List<Object?> get props => [];
}

class AuthCheckSignInStatusLoadingState extends AuthCheckSignInState {}

class AuthCheckSignInStatusSuccessState extends AuthCheckSignInState {
  final dynamic data;

  const AuthCheckSignInStatusSuccessState(this.data);

  @override
  List<Object?> get props => [data];
}

class AuthCheckSignInStatusFailureState extends AuthCheckSignInState {
  final String message;

  const AuthCheckSignInStatusFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthCheckSignInInitialState extends AuthCheckSignInState {}
