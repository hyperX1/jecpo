import 'package:jecpoapp/core/utils/enum_holder.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_state.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/user_type_cubit.dart';

class AuthCheckScreen extends StatelessWidget {
  const AuthCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalContext.currentContext!
        .read<UserTypeCubit>()
        .setUserType(UserType.buyer);

    return BlocBuilder<AuthCheckSignInBloc, AuthCheckSignInState>(
      builder: (context, state) {
        if (state is AuthCheckSignInStatusLoadingState) {
          return SplashScreen();
        } else if (state is AuthCheckSignInStatusSuccessState) {
          if (state.data is UserModel) {
            var usr = (state.data as UserModel?);
            if (usr?.isVerify == false &&
                usr?.apiToken?.isNotEmpty == true) {
              AppConstants.TOKEN = usr?.apiToken ?? '';
              return OtpScreen(isFromForgetPassword: false, email:   usr?.email ?? '');
            } else {
              AppConstants.TOKEN = usr?.apiToken ?? '';
              return DashboardView();
            }
          }
        }
        return SplashScreen();
      },
    );
  }
}