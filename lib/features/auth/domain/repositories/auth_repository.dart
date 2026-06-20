import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/utils/enum_holder.dart';

import '../usecases/usecase_params.dart';

abstract class AuthRepository {
  Future<AppResultState> login(LoginParams params);
  Future<AppResultState> verifyOtp(OtpParams params);
  Future<AppResultState> logout();
  Future<AppResultState> register(RegisterParams params);
  Future<AppResultState> checkSignInStatus();
  Future<AppResultState> checkUserType();
  Future<AppResultState> selectUserType(UserType userType);
  Future<AppResultState> forgotPassword(String email);
  Future<AppResultState> resetPassword(ResetPasswordParams params);
  Future<AppResultState> changePassword(String password,String currentPassword);
  Future<AppResultState> resendOtp(String email);
  Future<AppResultState> socialLogin(SocialLoginParams params);
}
