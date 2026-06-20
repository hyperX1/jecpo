import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/auth/domain/repositories/auth_repository.dart';

class AuthSocialLoginUseCase implements UseCase<UserModel, Params> {
  final AuthRepository _authRepository;
  const AuthSocialLoginUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params params) async {

    final result = await _authRepository.socialLogin(params);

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
  final String name;
  final String providerId;
  final String providerName;
  const Params({
    required this.email, required this.name, required this.providerId, required this.providerName,
  });

  @override
  List<Object?> get props => [
    email,
    name,
    providerId,
    providerName
  ];
}