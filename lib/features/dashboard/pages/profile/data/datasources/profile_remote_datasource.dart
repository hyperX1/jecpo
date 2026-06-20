import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

sealed class ProfileRemoteDataSource {
  Future<AppResultState> updatePushNotificationSettings({required int status});
  Future<AppResultState> fetchMyOrderDetailsCount();
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDataSource {
  @override
  Future<AppResultState> updatePushNotificationSettings(
      {required int status}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.pushNotification,
          headerWithAuth: true,
          data: {'status': status});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        UserModel model = UserModel.fromJson(result.data);
        await LocalStorageHelper().saveUser(model);
        return AppResultState.success(model);
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  @override
  Future<AppResultState> fetchMyOrderDetailsCount() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.myOrderCount,
          headerWithAuth: true,);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'pending' : result.data['pending_orders'],
          'delivered' : result.data['delivered_orders']
        });
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}
