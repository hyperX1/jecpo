import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_event.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_check_sign_in/auth_check_sign_in_state.dart';

import '../../../../../../core/usecases/usecase.dart';
import '../../../../../../core/utils/logger.dart';
import '../../../../../core/common/model/app_result_state.dart';
import '../../../domain/usecases/check_signin_status_usecase.dart';

class AuthCheckSignInBloc
    extends Bloc<AuthCheckSignInEvent, AuthCheckSignInState> {
  final AuthCheckSignInStatusUseCase _checkSignInStatusUseCase;
  AuthCheckSignInBloc(
    this._checkSignInStatusUseCase,
  ) : super(AuthCheckSignInInitialState()) {
    on<AuthCheckSignInStatusEvent>(_checkSignInStatus);
  }

  Future _checkSignInStatus(
      AuthCheckSignInStatusEvent event, Emitter emit) async {
    emit(AuthCheckSignInStatusLoadingState());

    try {
      final AppResultState result =
          await _checkSignInStatusUseCase.call(NoParams());

      // emit(result);
      if (result is SuccessState) {
        emit(AuthCheckSignInStatusSuccessState(result.value));
      } else if (result is ErrorState) {
        emit(
          AuthCheckSignInStatusFailureState(result.failure?.message ?? 'Error'),
        );
      }
    } catch (error) {
      emit(
        AuthCheckSignInStatusFailureState(error.toString()),
      );
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE AuthBloc =====");
    return super.close();
  }
}
