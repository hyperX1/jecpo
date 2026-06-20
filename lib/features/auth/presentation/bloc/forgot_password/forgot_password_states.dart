import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class ForgotPassState extends AuthState {}

// Sending OTP
class ForgotPasswordOtpLoadingState extends ForgotPassState with LoaderState {
  @override
  List<Object?> get props => [];
}

class ForgotPasswordOtpErrorState extends ForgotPassState {
  @override
  List<Object?> get props => [];
}

class ForgotPasswordOtpSuccessState extends ForgotPassState {
  @override
  List<Object?> get props => [];
}

// Otp Verification for Forgot Password
class ForgotPasswordOtpVerificationLoadingState extends ForgotPassState
    with LoaderState {
  @override
  List<Object?> get props => [];
}

class ForgotPasswordOtpVerificationErrorState extends ForgotPassState {
  @override
  List<Object?> get props => [];
}

class ForgotPasswordOtpVerificationSuccessState extends ForgotPassState {
  final String otp;
  final String email;

  ForgotPasswordOtpVerificationSuccessState(
      {required this.otp, required this.email});

  @override
  List<Object?> get props => [otp, email];
}

// Create password for Forgot Password States
class ResetPasswordApiLoadingState extends ForgotPassState with LoaderState {
  @override
  List<Object?> get props => [];
}

class ResetPasswordApiSuccessState extends ForgotPassState {
  @override
  List<Object?> get props => [];
}

class ResetPasswordApiErrorState extends ForgotPassState {
  @override
  List<Object?> get props => [];
}

// class ResendOTPApiSuccessState extends ForgotPassState {
//   ResendOTPApiSuccessState();
//
//   @override
//   List<Object?> get props => [];
//
// }
//
// class ResendOTPLoadingState extends ForgotPassState {
//   @override
//   List<Object?> get props => [];
// }
// class ResendOTPErrortate extends ForgotPassState {
//   @override
//   List<Object?> get props => [];
// }
