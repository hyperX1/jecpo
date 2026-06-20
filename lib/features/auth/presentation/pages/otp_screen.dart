import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:jecpoapp/core/themes/text_styling.dart';
import 'package:jecpoapp/core/utils/app_snackbar.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_events.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_states.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_event.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_state.dart';
import 'package:jecpoapp/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:jecpoapp/features/auth/presentation/widgets/otp_text_field.dart';
import 'package:jecpoapp/routes/routes.dart';
import 'package:jecpoapp/widgets/button_widget.dart';
import 'package:rxdart/rxdart.dart';

class OtpScreen extends StatefulWidget {
  final bool isFromForgetPassword;
  String? email;

   OtpScreen({super.key, this.isFromForgetPassword = false, this.email, });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  bool? isFromForgetPassword;
  String? email;

  final int maxSeconds = 60;
  final BehaviorSubject<int> timerStream = BehaviorSubject<int>();

  @override
  void initState() {
    timerStream.add(maxSeconds);
    _startTimer();
    super.initState();
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    try {
      final args =
      ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
      isFromForgetPassword = args["isFromForgetPassword"];
      email = args["email"];
      print('OTPVerificationScreen email: ${email}:${isFromForgetPassword}');
    } catch (error) {}
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is VerifyOtpLoadingState || state is ResendOTPLoadingState) {
            print('state: ${state}');

          }
          if (state is ForgotPasswordOtpVerificationErrorState ||
              state is ResendOTPErrorState) {
            print('error: ForgotPasswordOtpVerificationErrorState');
          }
          if (state is VerifyOtpSuccessState) {
            print('success: VerifyOtpSuccessState');
            Navigator.pushNamedAndRemoveUntil(
                context, Routes.dashboard, (Route<dynamic> route) => false);
          } else if (state is ForgotPasswordOtpVerificationSuccessState) {
            Navigator.pushNamed(context, Routes.setNewPasswordScreen,
                arguments: <String, dynamic>{"otp": otpController.text, "email": email});
          } else if (state is ResendOTPApiSuccessState) {}
        },
      builder: (context, state) {
        return AuthScaffold(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    // if (fromPassword!)
                    //   const MyAppBar(
                    //     leading: MyBackButton(),
                    //   ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'OTP Verification',
                        style: Theme.of(context).primaryTextTheme.headlineLarge,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Please enter 6-digit code we have sent you on your email ${email}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textColor2,
                        ),
                      ),
                    ),
                    SizedBox(height: 0.04.sh),
                    OtpTextField(
                      onCompleted: (value){
                        if (isFromForgetPassword?? false) {

                          context.read<AuthBloc>().add(
                              ForgotPasswordOtpEvent(otp: otpController.text, email: email??''));
                        } else {
                          context.read<AuthBloc>().add(VerifyOtpEvent(
                            otp: otpController.text,
                            email: email??'',
                          ));
                        }
                      },
                        controller: otpController),
                    SizedBox(height: 0.04.sh),
                    Container(
                      width: 0.35.sw,
                      height: 0.06.sh,
                      decoration: BoxDecoration(
                        color: AppColors.whiteEFEFEF,
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                      child: Center(
                        child:
                        state is ResendOTPLoadingState
                            ? CircularProgressIndicator()
                            : StreamBuilder<int>(
                          stream: timerStream,
                          builder: (context, snapshot) {
                            if(snapshot.data == 0){
                              return InkWell(
                                onTap: (){
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  if (isFromForgetPassword ?? false) {
                                    context.read<AuthBloc>().add(ResendOTPForgotPassword(email: email ?? ''));
                                  } else {
                                    context.read<AuthBloc>().add(ResendOtpEvent(email: email ?? ''));
                                  }
                                  _resetTimer();
                                },
                                child: SizedBox(
                                  width: 0.35.sw,
                                  height: 0.06.sh,
                                  child: Center(
                                    child: Text(
                                      'Resend',
                                      style: Theme
                                          .of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                        color: AppColors.resendCodeColor,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }else {
                              return Text(
                                'Resend in ${_formatTimer(snapshot.data ?? 0)}',
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                  color: AppColors.resendCodeColor,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    Spacer(),
                    AppLoaderElevatedButton(
                      padding:
                      EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
                      state: state,
                      text: "Continue",
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();

                        if (isFromForgetPassword ?? false) {
                          if (otpController.text.isEmpty) {
                            AppSnackBar.showMessage(
                                "Please enter the correct OTP");
                            return;
                          } else if (otpController.text.length != 6) {
                            AppSnackBar.showErrorMessage(
                                "OTP must be 6 digits long");
                            return;
                          } else {
                            context.read<AuthBloc>().add(
                                ForgotPasswordOtpEvent(otp: otpController.text, email: email??''));
                          }
                        } else {
                          if (otpController.text.isEmpty) {
                            AppSnackBar.showErrorMessage(
                                "Please enter the correct OTP");
                            return;
                          } else if (otpController.text.length != 6) {
                            AppSnackBar.showErrorMessage(
                                "OTP must be 6 digits long");
                            return;
                          } else {
                            context
                                .read<AuthBloc>()
                                .add(VerifyOtpEvent(otp: otpController.text, email: email??''));
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          )
        );
      }
    );
  }

  void _startTimer() {
    final oneSec = Duration(seconds: 1);
    Timer.periodic(oneSec, (Timer t) {
      final int timerValue = timerStream.value - 1;
      if (timerValue < 0) {
        t.cancel();
      } else {
        timerStream.add(timerValue);
      }
    });
  }

  void _resetTimer() {
    timerStream.add(maxSeconds);
    _startTimer();
  }

  String _formatTimer(int snapshot) {
    final seconds = snapshot % 60;
    final minutes = snapshot ~/ 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
