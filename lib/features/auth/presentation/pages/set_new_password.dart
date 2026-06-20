import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_events.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/forgot_password/forgot_password_states.dart';

class SetNewPassword extends StatelessWidget {
  final BehaviorSubject<bool> visiblePassword = BehaviorSubject.seeded(true);
  final BehaviorSubject<bool> visibleConfirmPassword = BehaviorSubject.seeded(true);
  final _newPasswordController = TextEditingController();
  final _confirmNewPasswordController = TextEditingController();
  String? otp;
  String? email;
  SetNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is ResetPasswordApiSuccessState) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.loginScreen,
                  (Route<dynamic> route) => false,
            );
          }
        },
      builder: (context, state) {
        return AuthScaffold(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Set New Password',
                      style: Theme.of(context).primaryTextTheme.headlineLarge,
                    ),
                    Text(
                      'Please enter your new password',
                      style: Theme.of(context).primaryTextTheme.bodyMedium?.copyWith(
                        color: AppColors.textColor2,
                        letterSpacing: 0
                      ),
                    ),
                    SizedBox(height: 0.03.sh),
                    StreamBuilder<bool>(
                      stream: visiblePassword,
                      builder: (context, sp) {
                        return CustomTextField(
                          hintText: 'New Password',
                          fillColor: AppColors.textFieldColor,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: sp.data,
                          firstSuffix: Assets.svg.showPasswordOff.path,
                          secondSuffix: Assets.svg.showPassword.path,
                          controller: _newPasswordController,
                          suffixTap: () => visiblePassword.add(!sp.data!),
                        );
                      },
                    ),
                    SizedBox(height: 10.h),
                    StreamBuilder<bool>(
                      stream: visibleConfirmPassword,
                      builder: (context, sp) {
                        return CustomTextField(
                          hintText: 'Confirm Password',
                          fillColor: AppColors.textFieldColor,
                          textInputType: TextInputType.visiblePassword,
                          obscureText: sp.data,
                          firstSuffix: Assets.svg.showPasswordOff.path,
                          secondSuffix: Assets.svg.showPassword.path,
                          controller: _confirmNewPasswordController,
                          suffixTap: () => visibleConfirmPassword.add(!sp.data!),
                        );
                      },
                    ),
                    SizedBox(height: 0.03.sh),
                    const BulletedListItem(
                      text: 'At least 12 characters long but 14 or more is better.',
                    ),
                    SizedBox(height: 10.h),
                    const BulletedListItem(
                      text: 'A combination of uppercase letters, lowercase letters, numbers, and symbols.',
                    ),
                    Spacer(),
                    AppLoaderElevatedButton(
                      state: state,
                      text: 'Continue',
                      onPressed: () {
                        if (_newPasswordController.text.isEmpty) {
                          AppSnackBar.showErrorMessage(
                              "Please Enter Password");
                          return;
                        } else if (_newPasswordController.text.length < 8) {
                          AppSnackBar.showErrorMessage(
                              "Password should be 8 digit long");
                          return;
                        } else if (_confirmNewPasswordController
                            .text.isEmpty) {
                          AppSnackBar.showErrorMessage(
                              "Please Enter Confirm Password");
                          return;
                        } else if (_confirmNewPasswordController.text !=
                            _newPasswordController.text) {
                          AppSnackBar.showErrorMessage(
                              "Password and confirm password should be same");
                          return;
                        } else {
                          context.read<AuthBloc>().add(ResetPasswordApiEvent(
                              password: _newPasswordController.text,
                              confirmPassword:
                              _confirmNewPasswordController.text,
                              email: email??'',
                              otp: otp??''));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}
