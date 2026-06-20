import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/edit_profile/data/datasources/edit_profile_remote_data_source.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final EditProfileRemoteDataSourceImpl _repository;

  EditProfileBloc(this._repository) : super(UserDetailInitialState()) {
    on<UserDetailsEvent>(_fetchUserDetails);
    on<SaveChangesEvent>(_updateProfile);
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

  Future<void> _updateProfile(
      SaveChangesEvent event, Emitter emit) async {
    emit(SaveLoadingState());
    if(event.userModel.firstName!.isEmpty){
      emit(SaveErrorState(Failure(message: 'First Name cannot be empty')));
    }else if(event.userModel.lastName!.isEmpty){
      emit(SaveErrorState(Failure(message: 'Last Name cannot be empty')));
    }else{
      String first = event.userModel.firstName ?? "";
      String last = event.userModel.lastName ?? "";
      final result = await _repository.updateProfile(
          firstName: first,
          lastName: last,
          image: event.userModel.image != null ? File(event.userModel.image!) : null);
      if (result is SuccessState) {
        emit(SaveSuccessState());
      }
      else if (result is ErrorState) {
        if(result.failure?.message != null){
          emit(SaveErrorState(Failure(message: 'Something went wrong')));
        }else{
          emit(SaveErrorState(result.failure));
        }
      }
    }

  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE EditProfileBloc =====");
    return super.close();
  }
}