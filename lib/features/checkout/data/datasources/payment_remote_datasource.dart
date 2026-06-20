import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';

sealed class PaymentRemoteDatasource {
  Future<AppResultState> fetchAllCards();
}

class PaymentRemoteDatasourceImpl implements PaymentRemoteDatasource {
  @override
  Future<AppResultState> fetchAllCards() async {
    try {
      final result = await _helper.execute(
        method: Method.get,
        url: ApiUrl.getCards,
        headerWithAuth: true,
      );
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<PaymentCardModel> model = list.map((e)=>PaymentCardModel.fromJson(e)).toList();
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