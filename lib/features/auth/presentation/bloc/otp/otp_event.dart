import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class OtpEvent extends AuthEvent {}

class VerifyOtpEvent extends OtpEvent {
  final String otp;
  final String email;

  VerifyOtpEvent({required this.otp, required this.email});

  @override
  List<Object?> get props => [otp, email];
}

class ResendOtpEvent extends OtpEvent {
  final String email;

  ResendOtpEvent({required this.email});

  @override
  List<Object?> get props => [email];
}
