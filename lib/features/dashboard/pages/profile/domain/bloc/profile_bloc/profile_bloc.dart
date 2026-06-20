import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/data/datasources/profile_remote_datasource.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRemoteDatasourceImpl _repository;

  ProfileBloc(this._repository) : super(UserInitialState()) {
    on<UserDetailsEvent>(_fetchUserDetails);
    on<UpdatePushNotificationEvent>(_updatePushNotification);
    on<MyOrdersCountEvent>(_myOrdersCount);
  }

  Future<void> _fetchUserDetails(UserDetailsEvent event, Emitter emit) async {
    emit(UserLoadingState());

    final result = await LocalStorageHelper().retrieveUser();
    if (result != null) {
      emit(UserDetailSuccessState(userModel: result));
    } else if (result is ErrorState) {
      emit(UserErrorState(Failure(message: "Can't fetch user Details")));
    }
  }

  Future<void> _updatePushNotification(
      UpdatePushNotificationEvent event, Emitter emit) async {
    emit(UpdatePushLoadingState());

    final result =
        await _repository.updatePushNotificationSettings(status: event.status);
    if (result is SuccessState) {
      final userModel = result.value as UserModel;
      emit(UpdatePushSuccessState(
          userModel: userModel));
    } else if (result is ErrorState) {
      if(result.failure?.message != null){
        emit(UpdatePushErrorState(Failure(message: 'Something went wrong')));
      }else{
        emit(UpdatePushErrorState(result.failure));
      }
    }
  }

  Future<void> _myOrdersCount(
      MyOrdersCountEvent event, Emitter emit) async {
    emit(MyOrderDetailsLoadingState());

    final result =
        await _repository.fetchMyOrderDetailsCount();
    if (result is SuccessState) {
      emit(MyOrderDetailsSuccessState( pendingOrders: result.value['pending'], deliveredOrders: result.value['delivered']));
    } else if (result is ErrorState) {
      if(result.failure?.message == null){
        emit(MyOrderDetailsErrorState(Failure(message: 'Something went wrong')));
      }else{
        emit(MyOrderDetailsErrorState(result.failure));
      }
    }
  }



  @override
  Future<void> close() {
    logger.i("===== CLOSE ProfileBloc =====");
    return super.close();
  }
}
