import 'package:equatable/equatable.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';

import '../../../../../core/errors/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthRegisterUseCase implements UseCase<void, Params> {
  final AuthRepository _authRepository;
  const AuthRegisterUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params params) async {
    if (!params.phone.isPhoneValid) {
      // return Left(InvalidPhoneFailure());
      return AppResultState.error(InvalidPhoneFailure());
    }

    if (!params.email.isEmailValid) {
      return AppResultState.error(InvalidEmailFailure());
    }

    if (!params.password.isPasswordValid ||
        !params.confirmPassword.isPasswordValid) {
      return AppResultState.error(InvalidPasswordFailure());
    }

    if (params.password != params.confirmPassword) {
      return AppResultState.error(PasswordNotMatchFailure());
    }

    AppResultState result = await _authRepository.register(params);
    if (result is SuccessState) {
      return AppResultState.success(result.value);
    } else if (result is ErrorState) {
      return AppResultState.error(result.failure);
    }
    return AppResultState.success(result);
  }
}

class Params extends Equatable {
  final String username;
  final String email;
  final String password;
  final String confirmPassword;
  final String firstName;
  final String lastName;
  final String countryCode;
  final String phone;
  final String userType;
  const Params({
    required this.username,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.firstName,
    required this.lastName,
    required this.countryCode,
    required this.phone,
    required this.userType,
  });

  @override
  List<Object?> get props => [
        username,
        email,
        password,
        confirmPassword,
        firstName,
        lastName,
        countryCode,
        phone,
        userType
      ];
}
