import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthChangePasswordUseCase implements UseCase<void, Params> {
  final AuthRepository _authRepository;

  const AuthChangePasswordUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params param) async {
    final result = await _authRepository.changePassword(param.password,param.currentPassword);

    if (result is SuccessState) {
      return AppResultState.success(result.value);
    }
    return result;
  }
}

class Params extends Equatable {
  final String password;
  final String currentPassword;
  const Params({
    required this.password,
    required this.currentPassword,
  });

  @override
  List<Object?> get props => [
    password,
    currentPassword,
  ];
}

