import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

sealed class SupportRemoteDataSources {
  Future<AppResultState> getAdminDetails();
}

class SupportRemoteDataSourcesImpl implements SupportRemoteDataSources {
  @override
  Future<AppResultState> getAdminDetails() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.adminDetails,
          headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        UserModel model = UserModel.fromJson(result.data);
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

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}