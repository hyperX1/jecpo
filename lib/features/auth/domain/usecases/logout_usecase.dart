import 'package:jecpoapp/core/common/model/app_result_state.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthLogoutUseCase implements UseCase<void, NoParams> {
  final AuthRepository _authRepository;
  const AuthLogoutUseCase(this._authRepository);

  @override
  Future<AppResultState> call(NoParams params) async {
    return await _authRepository.logout();
  }
}
