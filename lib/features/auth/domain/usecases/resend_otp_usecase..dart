import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthResendOtpUseCase implements UseCase<UserModel, String> {
  final AuthRepository _authRepository;

  const AuthResendOtpUseCase(this._authRepository);

  @override
  Future<AppResultState> call(String email) async {
    final result = await _authRepository.resendOtp(email);
    return result;
  }
}
