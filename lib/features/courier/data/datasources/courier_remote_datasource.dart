import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/courier/data/models/place_order_model.dart';

sealed class CourierRemoteDatasource {
  Future<AppResultState> fetchCourierServices({required int page,String? query});
  Future<AppResultState> placeOrder({required PlaceOrderModel placeOrderModel});
}

class CourierRemoteDatasourceImpl implements CourierRemoteDatasource {
  @override
  Future<AppResultState> fetchCourierServices(
      {required int page, String? query}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.courierService,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'q': query, 'page': page, 'per_page': 10});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'courier_list': result.data,
          'total_pages': result.pagination?.totalPages,
          'page': result.pagination?.pageNumber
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

  @override
  Future<AppResultState> placeOrder(
      {required PlaceOrderModel placeOrderModel}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.checkout,
          headerWithAuth: true,
          data: placeOrderModel.toJson());
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'message' :result.message,
          'products' : result.data['products']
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
