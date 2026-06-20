import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class ForgotPassEvent extends AuthEvent {}

class ForgotPasswordEmailAddedEvent extends ForgotPassEvent {
  final String email;

  ForgotPasswordEmailAddedEvent({required this.email});

  @override
  List<Object?> get props => [email];
}

class ForgotPasswordOtpEvent extends ForgotPassEvent {
  final String otp;
  final String email;

  ForgotPasswordOtpEvent({required this.otp, required this.email});

  @override
  List<Object?> get props => [otp, email];
}

class ConfirmResetPasswordEvent extends ForgotPassEvent {
  final String otp;
  final String email;
  final String newPassword;

  ConfirmResetPasswordEvent(
      {required this.otp, required this.email, required this.newPassword});

  @override
  List<Object?> get props => [otp, email, newPassword];
}

class ResetPasswordApiEvent extends ForgotPassEvent {
  final String password, confirmPassword;
  final String otp;
  final String email;

  ResetPasswordApiEvent({
    required this.confirmPassword,
    required this.password,
    required this.otp,
    required this.email,
  });

  @override
  List<Object?> get props => [password, confirmPassword];
}

class ResendOTPForgotPassword extends ForgotPassEvent {
  final String email;
  ResendOTPForgotPassword({
    required this.email,
  });
  @override
  List<Object?> get props => [email];
}
