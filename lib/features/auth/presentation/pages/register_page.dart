import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/widgets/auth_register_input.dart';
import '../bloc/auth_register_form/auth_register_form_bloc.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});
  final BehaviorSubject<bool> visiblePassword = BehaviorSubject.seeded(true);
  final BehaviorSubject<bool> visibleConfirmPassword =
      BehaviorSubject.seeded(true);
  final BehaviorSubject<bool> agreeToTerms = BehaviorSubject.seeded(false);

  void _register(BuildContext context) {
    final authForm = context.read<AuthRegisterFormBloc>().state;
    context.read<AuthBloc>().add(
      AuthRegisterEvent(
          firstName: authForm.firstName.trim(),
          lastName: authForm.lastName.trim(),
          email: authForm.email.trim(),
          countryCode: authForm.countryCode.trim(),
          phone: authForm.phone.trim(),
          location: authForm.location.trim(),
          password: authForm.password.trim(),
          confirmPassword: authForm.confirmPassword.trim(),
          userType: authForm.userType.trim()),
        );
    // Navigator.of(context).pushNamed(
    //   Routes.otpVerificationScreen,
    //     arguments: {
    //       'isForgetPassword' : false,
    //     }
    // );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthRegisterFormBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthRegisterFailureState) {
            appSnackBar(context, Colors.red, state.message);
          } else if (state is AuthRegisterSuccessState) {
            // final token = state.token;
            Navigator.of(context).pushNamed(
                  Routes.otpVerificationScreen,
                    arguments: {
                      'isFromForgetPassword' : false,
                    }
                );
            // Navigator.of(context).pushNamedAndRemoveUntil(
            //   Routes.dashboard,
            //   (route) => false,
            // );
          }
        },
        builder: (context, state) {
          final formBloc = context.read<AuthRegisterFormBloc>();
          return AuthScaffold(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Hello there,',
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodyMedium
                          ?.copyWith(letterSpacing: 0),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Register Yourself',
                      style: Theme.of(context).primaryTextTheme.headlineLarge,
                    ),
                  ),
                  SizedBox(height: 0.04.sh),
                  AuthRegisterInput(),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: CustomTextField(
                  //         hintText: 'First Name',
                  //         fillColor: AppColors.textFieldColor,
                  //         textInputType: TextInputType.name,
                  //         textCapitalization: TextCapitalization.words,
                  //         onChanged: (value) {
                  //           formBloc.add(RegisterFormFirstNameChangedEvent(value));
                  //         },
                  //       ),
                  //     ),
                  //     SizedBox(
                  //       width: 14.w,
                  //     ),
                  //     Expanded(
                  //       child: CustomTextField(
                  //         hintText: 'Last Name',
                  //         fillColor: AppColors.textFieldColor,
                  //         textInputType: TextInputType.name,
                  //         textCapitalization: TextCapitalization.words,
                  //         onChanged: (value) {
                  //           formBloc.add(RegisterFormLastNameChangedEvent(value));
                  //         },
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: 10.h),
                  // CustomTextField(
                  //   hintText: 'Email Address',
                  //   fillColor: AppColors.textFieldColor,
                  //   textInputType: TextInputType.name,
                  //   onChanged: (value) {
                  //     formBloc.add(RegisterFormEmailChangedEvent(value));
                  //   },
                  // ),
                  // SizedBox(height: 10.h),
                  // CustomTextField(
                  //   hintText: 'Location',
                  //   fillColor: AppColors.textFieldColor,
                  //   textInputType: TextInputType.name,
                  //   onChanged: (value) {
                  //     formBloc.add(RegisterFormLocationChangedEvent(value));
                  //   },
                  // ),
                  // SizedBox(height: 10.h),
                  // IntlPhoneTextField(
                  //     hintText: 'Phone Number',
                  //   onCountryChanged: (value){
                  //       formBloc.add(RegisterFormCountryCodeChangedEvent('+${value.dialCode}'));
                  //   },
                  //   onChanged: (value){
                  //     formBloc.add(RegisterFormPhoneChangedEvent(value.number));
                  //   },
                  // ),
                  // SizedBox(height: 10.h),
                  // StreamBuilder<bool>(
                  //   stream: visiblePassword,
                  //   builder: (context, sp) {
                  //     return CustomTextField(
                  //       hintText: 'New Password',
                  //       fillColor: AppColors.textFieldColor,
                  //       textInputType: TextInputType.visiblePassword,
                  //       obscureText: sp.data,
                  //       firstSuffix: Assets.svg.showPasswordOff.path,
                  //       secondSuffix: Assets.svg.showPassword.path,
                  //       suffixTap: () => visiblePassword.add(!sp.data!),
                  //       onChanged: (value) {
                  //         formBloc.add(RegisterFormPasswordChangedEvent(value));
                  //       },
                  //     );
                  //   },
                  // ),
                  // SizedBox(height: 10.h),
                  // StreamBuilder<bool>(
                  //   stream: visibleConfirmPassword,
                  //   builder: (context, sp) {
                  //     return CustomTextField(
                  //       hintText: 'Confirm Password',
                  //       fillColor: AppColors.textFieldColor,
                  //       textInputType: TextInputType.visiblePassword,
                  //       obscureText: sp.data,
                  //       firstSuffix: Assets.svg.showPasswordOff.path,
                  //       secondSuffix: Assets.svg.showPassword.path,
                  //       suffixTap: () => visibleConfirmPassword.add(!sp.data!),
                  //       onChanged: (value) {
                  //         formBloc.add(RegisterFormConfirmPasswordChangedEvent(value));
                  //       },
                  //     );
                  //   },
                  // ),
                  // SizedBox(height: 10.h),
                  // Row(
                  //   crossAxisAlignment: CrossAxisAlignment.end,
                  //   children: [
                  //     StreamBuilder<bool>(
                  //       stream: agreeToTerms,
                  //       builder: (context, snapshot) {
                  //         return CheckboxWidget(
                  //           value: snapshot.data ?? false,
                  //           onChanged: (value) {
                  //             formBloc.add(RegisterFormIsAgreeTermAndCondChangedEvent(value));
                  //             agreeToTerms.add(value ?? false);
                  //           },
                  //         );
                  //       },
                  //     ),
                  //     Expanded(
                  //       child: Text(
                  //         'Agree to JECPO Terms & Conditions & Privacy Policy',
                  //         style:
                  //             Theme.of(context).primaryTextTheme.displaySmall,
                  //         overflow: TextOverflow.fade,
                  //         maxLines: 2,
                  //       ),
                  //     )
                  //   ],
                  // ),
                  SizedBox(height: 0.03.sh),
                  AppLoaderElevatedButton(
                      text: "Register",
                      state: state,
                      onPressed: context
                          .watch<AuthRegisterFormBloc>()
                          .state
                          .isValid
                          ? () {
                        _register(context);
                      }
                          : null),
                  // AppButtonWidget(
                  //   label: 'Register',
                  //   callback: () => _register(context),
                  // ),
                  SizedBox(height: 0.04.sh),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: RichText(
                      text: TextSpan(
                        text: 'Already a member? ',
                        style:
                            Theme.of(context).primaryTextTheme.headlineMedium,
                        children: [
                          TextSpan(
                            text: 'Login',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .displayMedium
                                ?.copyWith(color: AppColors.primaryColor),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Navigator.of(context)
                                  .pushNamed(Routes.loginScreen),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
