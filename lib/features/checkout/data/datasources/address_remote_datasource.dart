import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/address_model.dart';

sealed class AddressRemoteDatasource {
  Future<AppResultState> fetchAddress();
  Future<AppResultState> addAddress(AddressModel model);
  Future<AppResultState> updateAddress(AddressModel model);
}

class AddressRemoteDataSourceImpl implements AddressRemoteDatasource {
  @override
  Future<AppResultState> fetchAddress() async {
    try {
      final result = await _helper.execute(
        method: Method.get,
        url: ApiUrl.getAddress,
        headerWithAuth: true,
      );
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<AddressModel> model =
            list.map((e) => AddressModel.fromJson(e)).toList();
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
  Future<AppResultState> addAddress(AddressModel model) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.addAddress,
          headerWithAuth: true,
          data: model.toJson());
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.message);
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
  Future<AppResultState> updateAddress(AddressModel model) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.updateAddress,
          headerWithAuth: true,
          data: model.toJson());
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.message);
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
