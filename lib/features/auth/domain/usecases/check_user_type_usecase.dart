import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/utils/enum_holder.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthCheckUserTypeUseCase implements UseCase<UserType, NoParams> {
  final AuthRepository _authRepository;
  const AuthCheckUserTypeUseCase(this._authRepository);

  @override
  Future<AppResultState> call(NoParams params) async {
    return await _authRepository.checkUserType();
  }

  Future<AppResultState> save(UserType userType) async {
    return await _authRepository.selectUserType(userType);
  }
}
