import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/chagne_pass_states.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/change_password/change_pass_events.dart';

class ChangePasswordView extends StatelessWidget {
  ChangePasswordView({super.key});
  final ValueNotifier<bool> _currentVisiblePassword = ValueNotifier(true);
  final ValueNotifier<bool> _newVisiblePassword = ValueNotifier(true);
  final ValueNotifier<bool> _confirmVisiblePassword = ValueNotifier(true);
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmNewPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        bottom: false,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if(state is ChangePasswordErrorState){
            AppSnackBar.showErrorMessage(state.errorMessage);
          }
          else if (state is ChangePasswordSuccessState) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return SafeArea(
              child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Change Password',
                          style:
                              Theme.of(context).primaryTextTheme.headlineLarge),
                      Text(
                        'In order to change password you need to enter the current password',
                        style: Theme.of(context).primaryTextTheme.bodyMedium,
                      ),
                      SizedBox(
                        height: 35.h,
                      ),
                      Text('Current Password',
                          style:
                              Theme.of(context).primaryTextTheme.displayMedium),
                      SizedBox(
                        height: 10.h,
                      ),
                      ValueListenableBuilder(
                          valueListenable: _currentVisiblePassword,
                          builder: (ctx, value, _) => CustomTextField(
                                hintText: 'Current Password',
                                controller: _currentPasswordController,
                                fillColor: AppColors.textFieldColor,
                                textInputType: TextInputType.visiblePassword,
                                obscureText: value,
                                firstSuffix: Assets.svg.showPasswordOff.path,
                                secondSuffix: Assets.svg.showPassword.path,
                                suffixTap: () =>
                                    _currentVisiblePassword.value = !value,
                              )),
                      SizedBox(
                        height: 30.h,
                      ),
                      Text(
                        'Set New Password',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .displayMedium
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.secondary),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      ValueListenableBuilder(
                          valueListenable: _newVisiblePassword,
                          builder: (ctx, value, _) => CustomTextField(
                                hintText: 'New Password',
                                controller: _newPasswordController,
                                fillColor: AppColors.textFieldColor,
                                textInputType: TextInputType.visiblePassword,
                                obscureText: value,
                                firstSuffix: Assets.svg.showPasswordOff.path,
                                secondSuffix: Assets.svg.showPassword.path,
                                suffixTap: () =>
                                    _newVisiblePassword.value = !value,
                              )),
                      SizedBox(
                        height: 10.h,
                      ),
                      ValueListenableBuilder(
                          valueListenable: _confirmVisiblePassword,
                          builder: (ctx, value, _) => CustomTextField(
                                hintText: 'Confirm Password',
                                controller: _confirmNewPasswordController,
                                fillColor: AppColors.textFieldColor,
                                textInputType: TextInputType.visiblePassword,
                                obscureText: value,
                                firstSuffix: Assets.svg.showPasswordOff.path,
                                secondSuffix: Assets.svg.showPassword.path,
                                suffixTap: () =>
                                    _confirmVisiblePassword.value = !value,
                              )),
                      SizedBox(
                        height: 32.h,
                      ),
                      const BulletedListItem(
                          text:
                              'At least 12 characters long but 14 or more is better.'),
                      SizedBox(
                        height: 10.h,
                      ),
                      const BulletedListItem(
                          text:
                              'A combination of uppercase letters, lowercase letters, numbers, and symbols.'),
                      const Spacer(),
                      SizedBox(
                        height: 10.h,
                      ),
                      AppLoaderElevatedButton(
                        state: state,
                        text: 'Change Password',
                        onPressed: () {
                          context
                              .read<AuthBloc>()
                              .add(ChangePasswordPhoneAddedEvent(
                                currentPassword:
                                    _currentPasswordController.text,
                                password: _newPasswordController.text,
                                confirmPassword:
                                    _confirmNewPasswordController.text,
                              ));
                        },
                      ),
                    ],
                  ),
                ),
              )
            ],
          ));
        },
      ),
    );
  }
}
