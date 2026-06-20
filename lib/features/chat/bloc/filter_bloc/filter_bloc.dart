import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/chat/data/filter_remote_data_source.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final FilterRemoteDataSourceImpl _repository;

  FilterBloc(this._repository) : super(UserDetailInitialState()) {
    on<UserDetailsEvent>(_fetchUserDetails);
    on<SaveChangesEvent>(_updateFilter);
  }

  Future<void> _fetchUserDetails(UserDetailsEvent event, Emitter emit) async {
    emit(UserDetailLoadingState());

    final result = await LocalStorageHelper().retrieveUser();
    if (result != null) {
      emit(UserDetailSuccessState(userModel: result));
    } else if (result is ErrorState) {
      emit(UserDetailErrorState(Failure(message: "Can't fetch user Details")));
    }
  }

  Future<void> _updateFilter(
      SaveChangesEvent event, Emitter emit) async {
    emit(SaveLoadingState());
    final result = await _repository.filterChat(model: event.userModel);
    if (result is SuccessState) {
      emit(SaveSuccessState(userModel: result.value));
    }
    else if (result is ErrorState) {
      if(result.failure?.message != null){
        emit(SaveErrorState(Failure(message: 'Something went wrong')));
      }else{
        emit(SaveErrorState(result.failure));
      }
    }

  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE FilterBloc =====");
    return super.close();
  }
}