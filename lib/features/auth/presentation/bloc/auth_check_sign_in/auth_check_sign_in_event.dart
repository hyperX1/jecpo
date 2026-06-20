import 'package:equatable/equatable.dart';

abstract class AuthCheckSignInEvent extends Equatable {
  const AuthCheckSignInEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckSignInStatusEvent extends AuthCheckSignInEvent {}
