import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/errors/exceptions.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/core/utils/app_snackbar.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:jecpoapp/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:jecpoapp/features/auth/domain/usecases/usecase_params.dart';
import 'package:jecpoapp/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_events.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_states.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_state.dart';

class ForgotPassHandler {
  final AuthVerifyOtpUseCase _verifyOtpUseCase;
  final AuthForgotPasswordUseCase _authForgotPasswordUseCase;
  final ResetPasswordUseCase _authResetPasswordUseCase;
  ForgotPassHandler(this._verifyOtpUseCase, this._authForgotPasswordUseCase, this._authResetPasswordUseCase);
  String tempToken = "";
  FutureOr<void> forgotPassHandler(
      ForgotPassEvent event,
      Emitter<AuthState> emit,
      ) async {
    if (event is ForgotPasswordEmailAddedEvent) {
      await forgotPasswordEmailAddedEvent(event, emit);
    } else if (event is ForgotPasswordOtpEvent) {
      await forgotPasswordOtpEvent(event, emit);
    } else if (event is ResetPasswordApiEvent) {
      await resetPasswordApiEvent(event, emit);
    } else if (event is ResendOTPForgotPassword) {
      await resendOTPEvent(event, emit);
    }
  }

  Future<void> resendOTPEvent(
      ResendOTPForgotPassword event,
      Emitter<AuthState> emit,
      ) async {
    primaryFocus!.unfocus();
    if (event.email.isEmailValid) {
      emit(ResendOTPLoadingState());
      try {
        emit(ResendOTPApiSuccessState());
      } on AuthException catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ResendOTPErrorState());
      } on Exception catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ResendOTPErrorState());
      }
    }
  }

  Future<void> forgotPasswordEmailAddedEvent(
      ForgotPasswordEmailAddedEvent event,
      Emitter<AuthState> emit,
      ) async {
    primaryFocus!.unfocus();
      emit(ForgotPasswordOtpLoadingState());

      try {
        final result = await _authForgotPasswordUseCase.call(event.email);

        if (result is SuccessState) {
          emit(ForgotPasswordOtpSuccessState());

        } else if (result is ErrorState) {
          emit(ForgotPasswordOtpErrorState());
          AppSnackBar.showErrorMessage(result.failure?.message ?? 'Error');
        }

      } on AuthException catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ForgotPasswordOtpErrorState());
      } on Exception catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ForgotPasswordOtpErrorState());
      }

  }

  Future<void> forgotPasswordOtpEvent(
      ForgotPasswordOtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    primaryFocus!.unfocus();
    if (event.otp.isEmpty) {
      AppSnackBar.showErrorMessage("Please enter the correct OTP");
    } else if (event.otp.length != 6) {
      AppSnackBar.showErrorMessage("OTP must be 6 digits long");
    } else {
      emit(ForgotPasswordOtpVerificationLoadingState());
      try {
        final result = await _verifyOtpUseCase.call(
          OtpParams(email: event.email, otp: event.otp),
        );
        if (result is SuccessState) {
          emit(ForgotPasswordOtpVerificationSuccessState(
              email: event.email, otp: event.otp));

        } else if (result is ErrorState) {
          emit(ForgotPasswordOtpVerificationErrorState());
          AppSnackBar.showErrorMessage(result.failure?.message ?? 'Error');
        }
      } on AuthException catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ForgotPasswordOtpVerificationErrorState());
      } on Exception catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ForgotPasswordOtpVerificationErrorState());
      }
    }
  }

  // Future<void> resetPasswordApiEvent(
  //     ResetPasswordApiEvent event,
  //     Emitter<AuthState> emit,
  //     ) async {
  //   primaryFocus!.unfocus();
  //   if (event.password.isPasswordValid) {
  //     emit(ResetPasswordApiLoadingState());
  //
  //     try {
  //       final result = await _authResetPasswordUseCase.call(event.password);
  //
  //       if (result is SuccessState) {
  //         emit(ResetPasswordApiSuccessState());
  //         AppSnackBar.showMessage(result.value);
  //
  //       } else if (result is ErrorState) {
  //         emit(ResetPasswordApiErrorState());
  //         AppSnackBar.showErrorMessage(result.failure?.message ?? 'Error');
  //       }
  //
  //     } on AuthException catch (error) {
  //       AppSnackBar.showErrorMessage(error.toString());
  //       emit(ResetPasswordApiErrorState());
  //     } on Exception catch (error) {
  //       AppSnackBar.showErrorMessage(error.toString());
  //       emit(ResetPasswordApiErrorState());
  //     }
  //   } else {
  //     emit(ResetPasswordApiErrorState());
  //   }
  // }

  Future<void> resetPasswordApiEvent(
      ResetPasswordApiEvent event,
      Emitter<AuthState> emit,
      ) async {
    primaryFocus!.unfocus();
    if (event.password.isPasswordValid) {
      emit(ResetPasswordApiLoadingState());
      try {
        final result = await _authResetPasswordUseCase.call(
          ResetPasswordParams(password: event.confirmPassword),
        );
        if (result is SuccessState) {
          emit(ResetPasswordApiSuccessState());
        } else if (result is ErrorState) {
          emit(ResetPasswordApiErrorState());
        }
      } on AuthException catch (error) {
        // AppSnackBar.showErrorMessage(error.toString());
        emit(ResetPasswordApiErrorState());
      } on ApiException catch (error) {
        // AppSnackBar.showErrorMessage(error.toString());
        emit(ResetPasswordApiErrorState());
      }
    } else {
      emit(ResetPasswordApiErrorState());
    }
  }
}
