import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/order_detail_model.dart';

sealed class OrderDetailRemoteDatasource {
  Future<AppResultState> fetchOrderDetails();
}

class OrderDetailRemoteDataSourceImpl implements OrderDetailRemoteDatasource {
  @override
  Future<AppResultState> fetchOrderDetails() async {
    try {
      final result = await _helper.execute(
        method: Method.get,
        url: ApiUrl.carts,
        headerWithAuth: true,
      );
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        OrderDetailModel model = OrderDetailModel.fromJson(result.data);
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
