import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jecpoapp/configs/firebase/social_media_auth_manager.dart';
import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/otp/otp_state.dart';
import 'package:jecpoapp/features/auth/presentation/widgets/auth_login_input.dart';
import 'package:jecpoapp/features/auth/presentation/widgets/social_sign_in_button.dart';
import '../bloc/auth_login_form/auth_login_form_bloc.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final BehaviorSubject<bool> visiblePassword = BehaviorSubject.seeded(true);
  final _formKey = GlobalKey<FormState>();

  void _login(BuildContext context) {
    final authForm = context.read<AuthLoginFormBloc>().state;
    context.read<AuthBloc>().add(
          AuthLoginEvent(
            authForm.email.trim(),
            authForm.password.trim(),
          ),
        );
    // Navigator.of(context).pushNamedAndRemoveUntil(
    //   Routes.dashboard,
    //   (route) => false,
    // );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthLoginFormBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (_, state) {
          if (state is AuthLoginFailureState) {
            appSnackBar(context, Colors.red, state.message);
          } else if (state is AuthLoginSuccessState) {
            // final user = state.data;
            Navigator.of(context).pushNamedAndRemoveUntil(
              Routes.dashboard,
              (route) => false,
            );
          } else if (state is OtpNotVerifiedState) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.otpVerificationScreen,
              (Route<dynamic> route) => false,
              arguments: <String, dynamic>{
                "isFromForgetPassword": false,
                "email": state.email,
              },
            );
          }
        },
        builder: (context, state) {
          final formBloc = context.read<AuthLoginFormBloc>();
          return AuthScaffold(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Hello there,',
                        style: Theme.of(context).primaryTextTheme.bodyMedium,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Welcome back',
                        style: Theme.of(context).primaryTextTheme.headlineLarge,
                      ),
                    ),
                    SizedBox(height: 0.04.sh),
                    const AuthLoginInput(),
                    SizedBox(height: 0.02.sh),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushNamed(Routes.forgetPasswordScreen);
                        },
                        child: Text(
                          'Forgot password?',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .headlineSmall
                              ?.copyWith(color: AppColors.primaryColor),
                        ),
                      ),
                    ),
                    SizedBox(height: 0.03.sh),
                    AppLoaderElevatedButton(
                        text: "Login",
                        state: state,
                        onPressed:
                            context.watch<AuthLoginFormBloc>().state.isValid
                                ? () {
                                    _login(context);
                                  }
                                : null),
                    SizedBox(height: 0.04.sh),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 0.16.sw,
                          height: 2.h,
                          color: AppColors.grayF0F0F0,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          'Or continue with',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .bodyMedium
                              ?.copyWith(letterSpacing: 0),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          width: 0.16.sw,
                          height: 2.h,
                          color: AppColors.grayF0F0F0,
                        ),
                      ],
                    ),
                    SizedBox(height: 0.04.sh),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SocialSignInButton(
                          iconPath: Assets.png.google.path,
                          onPressed: () async {
                            GoogleSignInAccount? auth =
                                await SocialAuthService.signInWithGoogle();
                            if (auth != null) {
                              context.read<AuthBloc>().add(
                                    AuthSocialLoginEvent(
                                      email: auth.email,
                                      providerId: auth.id,
                                      name: auth.displayName!,
                                      providerName: 'google',
                                    ),
                                  );
                            }
                          },
                        ),
                        SocialSignInButton(
                          iconPath: Assets.png.apple.path,
                          onPressed: () async {
                            UserCredential? auth =
                                await SocialAuthService.signInWithApple();
                            if (auth != null) {
                              context.read<AuthBloc>().add(
                                    AuthSocialLoginEvent(
                                      email: auth.user!.email!,
                                      providerId: auth.credential!.providerId,
                                      name: auth.user!.displayName!,
                                      providerName: 'apple',
                                    ),
                                  );
                            }
                          },
                        ),
                        SocialSignInButton(
                          iconPath: Assets.png.fb.path,
                          onPressed: () async {
                            Map<String, dynamic>? auth = await SocialAuthService.signInWithFacebook();
                            if (auth != null) {
                              context.read<AuthBloc>().add(
                                    AuthSocialLoginEvent(
                                      email: auth['email'],
                                      providerId: auth['id'],
                                      name: auth['name'],
                                      providerName: 'facebook',
                                    ),
                                  );
                            }
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 0.04.sh),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: RichText(
                        text: TextSpan(
                            text:
                                'Continue with Google, Apple or Facebook, you agree to ',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .bodySmall
                                ?.copyWith(fontSize: 10.sp, letterSpacing: 0),
                            children: [
                              TextSpan(
                                text: 'JECPO ',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10.sp,
                                    ),
                              ),
                              TextSpan(
                                text: 'Terms and Conditions & Privacy Policy',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .bodySmall
                                    ?.copyWith(
                                        fontSize: 10.sp, letterSpacing: 0),
                              ),
                            ]),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 0.04.sh),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: RichText(
                        text: TextSpan(
                          text: 'Not a member? ',
                          style: Theme.of(context)
                              .primaryTextTheme
                              .bodyMedium
                              ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0),
                          children: [
                            TextSpan(
                              text: 'Sign up now',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                  ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () =>
                                    Navigator.of(context).pushReplacementNamed(
                                      Routes.registerScreen,
                                    ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
