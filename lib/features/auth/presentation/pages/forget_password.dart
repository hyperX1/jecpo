import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_events.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_states.dart';

class ForgetPassword extends StatelessWidget {
   ForgetPassword({super.key});
  final _forgetPasswordController = TextEditingController();
   final _countryCodeController = TextEditingController(text: "1");

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthInitialState) {
          } else if (state is ForgotPasswordOtpLoadingState) {}
          if (state is ForgotPasswordOtpErrorState) {
          } else if (state is ForgotPasswordOtpSuccessState) {
            print('ForgetPasswordScreen: ForgotPasswordOtpSuccessState');
            Navigator.pushNamed(
              context,
              Routes.otpVerificationScreen,
              arguments: <String, dynamic>{
                "isFromForgetPassword": true,
                "email":"+${_countryCodeController.text}${_forgetPasswordController.text}",
              },
            );
          }
        },
      builder: (context, state) {
        return AuthScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Forget Password',
                style: Theme.of(context).primaryTextTheme.headlineLarge,
              ),
              Text(
                'In order to reset your password you need to enter your registered phone number.',
                style: Theme.of(context).primaryTextTheme.bodyMedium?.copyWith(
                      color: AppColors.textColor2,
                  letterSpacing: 0
                    ),
              ),
              SizedBox(height: 0.04.sh),
              IntlPhoneTextField(
                hintText: 'Phone Number',
                controller: _forgetPasswordController,
                onCountryChanged: (code){
                  _countryCodeController.text = code.fullCountryCode;
                },
              ),
              Spacer(),
              AppLoaderElevatedButton(
                text: 'Continue',
                state: state,
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();

                  print('phone:+${_countryCodeController.text}:${_forgetPasswordController.text}');
                  if (_forgetPasswordController.text.isEmpty) {
                    AppSnackBar.showErrorMessage("Please enter your phone");
                    return;
                  } else {
                    context.read<AuthBloc>().add(
                      ForgotPasswordEmailAddedEvent(
                          email: "+${_countryCodeController.text}${_forgetPasswordController.text}"),
                    );
                  }
                },
              ),
            ],
          ),
        );
      }
    );
  }
}
