import 'package:equatable/equatable.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/errors/failures.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

import '../../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class AuthVerifyOtpUseCase implements UseCase<UserModel, Params> {
  final AuthRepository _authRepository;
  const AuthVerifyOtpUseCase(this._authRepository);

  @override
  Future<AppResultState> call(Params params) async {
    // if (!params.email.isEmailValid) {
    //   return AppResultState.error(InvalidEmailFailure());
    // }

    if (params.otp.isEmpty) {
      return AppResultState.error(InvalidOtpFailure());
    }
    //TODO Uncomment for Alpha Dev
    //return AppResultState.success('Successfully verified');

    //TODO Uncomment for Beta Dev
      final result = await _authRepository.verifyOtp(params);

    if (result is SuccessState) {
      return AppResultState.success('Successfully verified');
    } else if (result is ErrorState) {
      return AppResultState.error(result.failure);
    }
    return AppResultState.loading('Something went wrong');
  }
}

class Params extends Equatable {
  final String email;
  final String otp;

  const Params({required this.email, required this.otp});

  @override
  List<Object?> get props => [email, otp];
}
