import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthForgotPasswordUseCase implements UseCase<UserModel, String> {
  final AuthRepository _authRepository;
  const AuthForgotPasswordUseCase(this._authRepository);

  @override
  Future<AppResultState> call(String email) async {
    // if (!email.isPhoneValid) {
    //   return AppResultState.error(InvalidEmailFailure());
    // }

    // if (email.isEmpty) {
    //   return AppResultState.error(InvalidOtpFailure());
    // }

    //TODO Uncomment this for Alpha
   // return AppResultState.success('Successfully verified');


    //TODO Uncomment for Beta Dev
    final result = await _authRepository.forgotPassword(email);

    if (result is SuccessState) {
      return AppResultState.success('Successfully verified');
    } else if (result is ErrorState) {
      return AppResultState.error(result.failure);
    }
    return AppResultState.loading('Something went wrong');
  }
}
