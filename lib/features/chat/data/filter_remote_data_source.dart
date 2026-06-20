import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';

sealed class FilterRemoteDatasource {

  Future<AppResultState> filterChat({required UserModel model});
}

class FilterRemoteDataSourceImpl implements FilterRemoteDatasource {

  @override
  Future<AppResultState> filterChat({required UserModel model}) async {
    try {
      final result =  await _helper.execute(
        method: Method.post,
        url: ApiUrl.setFilters,
        headerWithAuth: true,
        data: {
          'is_exchange_email' : model.isExchangeEmail,
          'is_links' : model.isLinks,
          'is_phone_number' : model.isPhoneNumber
        }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        UserModel userModel = UserModel.fromJson(result.data);
        await LocalStorageHelper().saveUser(userModel);
        return AppResultState.success(userModel);
      }else{
        return AppResultState.error(Failure(message: result.message, errorCode: result.status??0));
      }
    } on ApiException catch (error){
      return AppResultState.error(Failure(message: error.message));

    }
    catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(message: e.toString(),));
    }
  }

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}