import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase
    implements UseCase<void, Params> {
  final AuthRepository _authRepository;

  ResetPasswordUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params params) async {
    if (!params.password.isPasswordValid) {
      return AppResultState.error(InvalidPasswordFailure());
    }
    final AppResultState result = await _authRepository.resetPassword(params);
    if (result is SuccessState) {
      return AppResultState.success(result.value);
    } else if (result is ErrorState) {
      return AppResultState.error(result.failure);
    }
    return AppResultState.error('Something went wrong');
  }
}

class Params extends Equatable {
  final String password;
  final String oldPassword;
  final int isForgot;

  const Params({
    required this.password,
    this.oldPassword = '',
    this.isForgot = 1,
  });

  @override
  List<Object?> get props => [password, oldPassword, isForgot];
}
