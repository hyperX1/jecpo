import 'dart:async';

import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/errors/exceptions.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/core/utils/app_snackbar.dart';
import 'package:jecpoapp/features/auth/domain/usecases/resend_otp_usecase..dart';
import 'package:jecpoapp/features/auth/domain/usecases/usecase_params.dart';
import 'package:jecpoapp/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_event.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpEventHandler {
  final AuthVerifyOtpUseCase _verifyOtpUseCase;
  final AuthResendOtpUseCase _resendOtpUseCase;
  OtpEventHandler(this._verifyOtpUseCase, this._resendOtpUseCase );
  String tempToken = "";
  FutureOr<void> otpHandler(
      OtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    if (event is VerifyOtpEvent) {
      await _verifyOtpEvent(event, emit);
    } else if (event is ResendOtpEvent) {
      await _resendOtpEvent(event, emit);
    }
  }

  Future<void> _resendOtpEvent(
      ResendOtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    if (event.email.isEmailValid) {
      emit(ResendOTPLoadingState());
      try {
        final result = await _resendOtpUseCase.call(event.email);
        if(result is SuccessState){
          emit(ResendOTPApiSuccessState());
          AppSnackBar.showMessage(result.value);

        }else if(result is ErrorState){
          AppSnackBar.showErrorMessage(result.failure?.message??'Error');
          emit(ResendOTPErrorState());
        }
      } on AuthException catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ResendOTPErrorState());
      } on Exception catch (error) {
        AppSnackBar.showErrorMessage(error.toString());
        emit(ResendOTPErrorState());
      }
    }
  }

  Future<void> _verifyOtpEvent(
      VerifyOtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    if (event.otp.isEmpty) {
      AppSnackBar.showErrorMessage("Please Enter Your Otp");
    } else if (event.otp.length != 6) {
      AppSnackBar.showErrorMessage(("Otp Of 6 Digits Is Required"));
    } else {
      emit(VerifyOtpLoadingState());
      try {
        final result = await _verifyOtpUseCase.call(OtpParams(
          email: event.email,
          otp: event.otp,
        ));
        if (result is SuccessState) {
          emit(VerifyOtpSuccessState());
        } else if (result is ErrorState) {
          emit(VerifyOtpErrorState());
          AppSnackBar.showErrorMessage(result.failure?.message ?? 'Error');
        }
      } on Exception catch (e) {
        String errorMessage = "An unknown error occurred.";
        AppSnackBar.showErrorMessage(errorMessage);
        emit(VerifyOtpErrorState());
      }
    }
  }

}
