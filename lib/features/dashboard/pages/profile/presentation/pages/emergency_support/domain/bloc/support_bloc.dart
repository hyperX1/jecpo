import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/emergency_support/data/support_remote_data_source.dart';

part 'support_event.dart';
part 'support_state.dart';

class SupportBloc extends Bloc<SupportEvent, SupportState> {
  final SupportRemoteDataSourcesImpl _repository;

  SupportBloc(this._repository) : super(SupportInitialState()) {
    on<GetAdminDetailsEvent>(_getAdminDetails);
  }

  Future<void> _getAdminDetails(
      GetAdminDetailsEvent event, Emitter emit) async {
    emit(SupportLoadingState());

    final result = await _repository.getAdminDetails();
    if (result is SuccessState) {
      emit(SupportSuccessState(userModel: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message == null) {
        emit(SupportErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(SupportErrorState(result.failure));
      }
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE StaticPagesBloc =====");
    return super.close();
  }
}