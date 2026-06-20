import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/models/detail_model.dart';

sealed class MyOrderRemoteDataSource {
  Future<AppResultState> getMyOrders(
      {required int page, required String status});

  Future<AppResultState> getOrderDetails(
      {required int orderId});
}

class MyOrderRemoteDataSourceImpl implements MyOrderRemoteDataSource {
  @override
  Future<AppResultState> getMyOrders(
      {required int page, required String status}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.orders,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'page': page, 'per_page': 10, 'status': status});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'order_list': result.data,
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
  Future<AppResultState> getOrderDetails({required int orderId}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.getOrderDetails,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'order_id': orderId});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        DetailModel model = DetailModel.fromJson(result.data);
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