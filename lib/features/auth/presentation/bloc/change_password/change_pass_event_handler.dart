
import 'dart:async';

import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:jecpoapp/features/auth/domain/usecases/usecase_params.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/chagne_pass_states.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/change_pass_events.dart';

class ChangePassHandler {
  final ResetPasswordUseCase _changePasswordUseCase;

  ChangePassHandler(this._changePasswordUseCase);

  FutureOr<void> changePassHandler(
    ChangePassEvent event,
    Emitter<AuthState> emit,
  ) async {
    if (event is ChangePasswordPhoneAddedEvent) {
      await changePasswordByAuthenticationService(event, emit);
    }
  }

  Future<void> changePasswordByAuthenticationService(
    ChangePasswordPhoneAddedEvent event,
    Emitter<AuthState> emit,
  ) async {
    print("pass: ${event.password}: ${event.confirmPassword}");
    if (event.currentPassword.isEmpty) {
      emit(ChangePasswordErrorState("Current Password should not empty."));
      return;
    } else if (event.password.isEmpty) {
      emit(ChangePasswordErrorState("New Password should not empty."));
      return;
    } else if (!event.password.isPasswordValid) {
      emit(ChangePasswordErrorState("Password is not valid"));
      return;
    } else if (!(event.password.compareTo(event.confirmPassword) == 0)) {
      emit(ChangePasswordErrorState("Password does not match"));
      return;
    }
    emit(ChangePasswordLoadingState());
    try {
      final result = await _changePasswordUseCase.call(
        ResetPasswordParams(
          oldPassword: event.currentPassword,
          password: event.password,
          isForgot: 0,
        ),
      );
      if (result is SuccessState) {
        emit(ChangePasswordSuccessState());
      } else if (result is ErrorState) {
        emit(ChangePasswordErrorState(result.failure?.message ?? 'Error'));
      }
    } on AuthException catch (error) {
      // AppSnackBar.showErrorMessage(error.toString());
      emit(ChangePasswordErrorState(error.toString()));
    } on ApiException catch (error) {
      // AppSnackBar.showErrorMessage(error.toString());
      emit(ChangePasswordErrorState(error.message));
    } on Exception catch (e) {
      // ErrorMessages.display(e.toString());
      print('change Password Error: $e');
      emit(ChangePasswordErrorState(e.toString()));
    }
  }
}
