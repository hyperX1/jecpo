import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/core/utils/app_snackbar.dart';
import 'package:jecpoapp/features/auth/domain/usecases/auth_social_login_use_case.dart';
import 'package:jecpoapp/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:jecpoapp/features/auth/domain/usecases/resend_otp_usecase..dart';
import 'package:jecpoapp/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/change_pass_event_handler.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/change_pass_events.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_event.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_event_handler.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_state.dart';

import '../../../../../../core/usecases/usecase.dart';
import '../../../../../../core/utils/logger.dart';
import '../../../../../core/common/model/app_result_state.dart';
import '../../../../../core/utils/enum_holder.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/usecases/check_signin_status_usecase.dart';
import '../../../domain/usecases/check_user_type_usecase.dart';
import '../../../domain/usecases/login_usecase.dart';
import '../../../domain/usecases/logout_usecase.dart';
import '../../../domain/usecases/register_usecase.dart';
import '../../../domain/usecases/usecase_params.dart';
import '../../../domain/usecases/verify_otp_usecase.dart';
import '../forgot_password/forgot_password_event_handler.dart';
import '../forgot_password/forgot_password_events.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthLoginUseCase _loginUseCase;
  final AuthVerifyOtpUseCase _verifyOtpUseCase;
  final AuthRegisterUseCase _registerUseCase;
  final AuthLogoutUseCase _logoutUseCase;
  final AuthCheckSignInStatusUseCase _checkSignInStatusUseCase;
  final AuthCheckUserTypeUseCase _checkUserTypeUseCase;
  final AuthResendOtpUseCase _resendOtpUseCase;
  final AuthForgotPasswordUseCase _authForgotPasswordUseCase;
  final ResetPasswordUseCase _authResetPasswordUseCase;
  final AuthSocialLoginUseCase _authSocialLoginUseCase;

  AuthBloc(
    this._loginUseCase,
    this._verifyOtpUseCase,
    this._logoutUseCase,
    this._registerUseCase,
    this._checkSignInStatusUseCase,
    this._checkUserTypeUseCase,
  this._resendOtpUseCase,
      this._authForgotPasswordUseCase,
      this._authResetPasswordUseCase,
      this._authSocialLoginUseCase

  ) : super(AuthInitialState()) {
    on<AuthLoginEvent>(_login);
    on<AuthLogoutEvent>(_logout);
    on<AuthRegisterEvent>(_register);
    //on<AuthCheckSignInStatusEvent>(_checkSignInStatus);
    on<AuthCheckUserTypeEvent>(_checkUserType);
    on<AuthSelectUserTypeEvent>(_selectUserType);
   // on<VerifyOtpEvent>(_verifyOtpEvent);
    on<OtpEvent>(OtpEventHandler(_verifyOtpUseCase, _resendOtpUseCase).otpHandler);
    on<ForgotPassEvent>(ForgotPassHandler(_verifyOtpUseCase, _authForgotPasswordUseCase, _authResetPasswordUseCase).forgotPassHandler);
    on<ChangePassEvent>(ChangePassHandler(_authResetPasswordUseCase).changePassHandler);
    on<AuthSocialLoginEvent>(_loginOnSocial);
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
        // emit(VerifyOtpSuccessState());

        //  else {
        //   emit(VerifyOtpErrorState());
        //   AppSnackBar.showErrorMessage('Otp error occur');
        // }
      } on Exception catch (e) {
        String errorMessage = "An unknown error occurred.";
        AppSnackBar.showErrorMessage(errorMessage);
        emit(VerifyOtpErrorState());
      }
    }
  }

  Future _login(AuthLoginEvent event, Emitter emit) async {
    emit(AuthLoginLoadingState());

    final result = await _loginUseCase.call(
      LoginParams(
        email: event.email,
        password: event.password,
      ),
    );

    if (result is SuccessState) {
      emit(AuthLoginSuccessState(result.value));
    } else if (result is ErrorState) {
      if(result.failure?.errorCode == 403){
        emit(OtpNotVerifiedState(email: result.failure?.message??''));
      }else{
        emit(AuthLoginFailureState(result.failure?.message ?? 'Error'));
      }
    }

    /*result.fold(
      (l) => emit(AuthLoginFailureState(mapFailureToMessage(l))),
      (user) {
        if (user.isOtpVerified ?? false) {
          emit(AuthLoginSuccessState(user));
        } else {
          emit(OtpNotVerifiedState(email: event.email));
        }
      },
    );*/
  }

  Future _loginOnSocial(AuthSocialLoginEvent event, Emitter emit) async {
    emit(AuthLoginLoadingState());

    final result = await _authSocialLoginUseCase.call(
      SocialLoginParams(
        email: event.email,
        name: event.name,
        providerId: event.providerId,
        providerName: event.providerName,

      ),
    );

    if (result is SuccessState) {
      emit(AuthLoginSuccessState(result.value));
    } else if (result is ErrorState) {
      if(result.failure?.errorCode == 403){
        emit(OtpNotVerifiedState(email: result.failure?.message??''));
      }else{
        emit(AuthLoginFailureState(result.failure?.message ?? 'Error'));
      }
    }
  }

  Future _logout(AuthLogoutEvent event, Emitter emit) async {
    emit(AuthLogoutLoadingState());

    final result = await _logoutUseCase.call(NoParams());

    // emit(result);
    if (result is SuccessState) {
      emit(AuthLogoutSuccessState("Logout Success"));
    } else if (result is ErrorState) {
      emit(
        AuthLogoutFailureState(result.failure?.message ?? 'Error'),
      );
    }

    /*result.fold(
      (l) => emit(AuthLogoutFailureState(mapFailureToMessage(l))),
      (r) => emit(const AuthLogoutSuccessState("Logout Success")),
    );*/
  }

  Future _register(AuthRegisterEvent event, Emitter emit) async {
    emit(AuthRegisterLoadingState());

    final AppResultState result = await _registerUseCase.call(
      RegisterParams(
          firstName: event.firstName,
          lastName: event.lastName,
          countryCode: event.countryCode,
          phone: event.phone,
          email: event.email,
          password: event.password,
          confirmPassword: event.confirmPassword,
          userType: event.userType,
          username: event.firstName),
    );

    // emit(result);
    if (result is SuccessState) {
      UserModel value = result.value as UserModel;
      emit(AuthRegisterSuccessState("Register Success", value.email ?? ''));
    } else if (result is ErrorState) {
      emit(AuthRegisterFailureState(result.failure?.message ?? 'Error'));
    }

    // result.fold(
    //   (l) => emit(AuthRegisterFailureState(mapFailureToMessage(l))),
    //   (r) => emit(AuthRegisterSuccessState("Register Success", event.email)),
    // );
  }

  // Future _checkSignInStatus(
  //     AuthCheckSignInStatusEvent event, Emitter emit) async {
  //   emit(AuthCheckSignInStatusLoadingState());
  //
  //   final AppResultState result =
  //       await _checkSignInStatusUseCase.call(NoParams());
  //
  //   // emit(result);
  //   if (result is SuccessState) {
  //     emit(AuthCheckSignInStatusSuccessState(result.value));
  //   } else if (result is ErrorState) {
  //     emit(
  //       AuthCheckSignInStatusFailureState(result.failure?.message ?? 'Error'),
  //     );
  //   }
  //   /*result.fold(
  //     (l) => emit(AuthCheckSignInStatusFailureState(mapFailureToMessage(l))),
  //     (r) => emit(AuthCheckSignInStatusSuccessState(r)),
  //   );*/
  // }

  Future _checkUserType(AuthCheckUserTypeEvent event, Emitter emit) async {
    emit(AuthCheckUserTypeLoadingState());

    final result = await _checkUserTypeUseCase.call(NoParams());

    if (result is SuccessState) {
      emit(AuthCheckUserTypeSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(
        AuthCheckUserTypeFailureState(result.failure?.message ?? 'Error'),
      );
    }

    /*result.fold(
      (l) => emit(AuthCheckUserTypeFailureState(mapFailureToMessage(l))),
      (r) => emit(AuthCheckUserTypeSuccessState(r)),
    );*/
  }

  Future _selectUserType(AuthSelectUserTypeEvent event, Emitter emit) async {
    emit(AuthCheckUserTypeLoadingState());

    final result = await _checkUserTypeUseCase.save(event.userType);

    // emit(result);
    if (result is SuccessState) {
      emit(AuthCheckUserTypeSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(
        AuthCheckUserTypeFailureState(result.failure?.message ?? 'Error'),
      );
    }

    /*result.fold(
      (l) => emit(AuthCheckUserTypeFailureState(mapFailureToMessage(l))),
      (r) => emit(AuthCheckUserTypeSuccessState(event.userType)),
    );*/
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE AuthBloc =====");
    return super.close();
  }
}
