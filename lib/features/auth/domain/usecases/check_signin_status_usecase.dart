import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/usecases/usecase.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/auth/domain/repositories/auth_repository.dart';

class AuthCheckSignInStatusUseCase implements UseCase<UserModel, NoParams> {
  final AuthRepository _authRepository;
  const AuthCheckSignInStatusUseCase(this._authRepository);

  @override
  Future<AppResultState> call(NoParams params) async {
    return await _authRepository.checkSignInStatus();
  }
}
