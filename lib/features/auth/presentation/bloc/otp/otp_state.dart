import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class OTPStates extends AuthState {}

// Otp not verified State
class OtpNotVerifiedState extends OTPStates {
  final String email;
  OtpNotVerifiedState({required this.email});
  @override
  List<Object?> get props => [email];
}

// Verify OTP States
class VerifyOtpLoadingState extends OTPStates with LoaderState {
  @override
  List<Object?> get props => [];
}

class VerifyOtpSuccessState extends OTPStates {
  VerifyOtpSuccessState();
  @override
  List<Object?> get props => [];
}

class VerifyOtpErrorState extends OTPStates {
  @override
  List<Object?> get props => [];
}

class ResendOTPApiSuccessState extends OTPStates {
  ResendOTPApiSuccessState();

  @override
  List<Object?> get props => [];
}

class   ResendOTPLoadingState extends OTPStates {
  @override
  List<Object?> get props => [];
}

class ResendOTPErrorState extends OTPStates {
  @override
  List<Object?> get props => [];
}
