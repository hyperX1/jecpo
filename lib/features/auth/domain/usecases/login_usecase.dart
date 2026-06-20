import 'package:equatable/equatable.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/errors/failures.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthLoginUseCase implements UseCase<UserModel, Params> {
  final AuthRepository _authRepository;
  const AuthLoginUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params params) async {
    if (!params.email.isEmailValid) {
      return AppResultState.error(InvalidEmailFailure());
    }

    if (!params.password.isPasswordValid) {
      return AppResultState.error(InvalidPasswordFailure());
    }

    final result = await _authRepository.login(params);

    if (result is SuccessState) {
      return AppResultState.success(result.value);
    } else if (result is ErrorState) {
      return AppResultState.error(result.failure);
    }
    return AppResultState.loading('Something went wrong');
  }
}

class Params extends Equatable {
  final String email;
  final String password;
  const Params({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [
        email,
        password,
      ];
}
