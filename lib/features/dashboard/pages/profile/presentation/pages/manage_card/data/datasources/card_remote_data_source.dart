import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';

sealed class CardRemoteDataSources {
  Future<AppResultState> getPaymentCards();
  Future<AppResultState> makeDefaultCard({required String cardId});
  Future<AppResultState> addCard({required String cardToken});
}

class CardRemoteDataSourcesImpl implements CardRemoteDataSources {
  @override
  Future<AppResultState> getPaymentCards() async {
    try {
      final result = await _helper.execute(
          method: Method.get, url: ApiUrl.getCards, headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<PaymentCardModel> model =
            list.map((e) => PaymentCardModel.fromJson(e)).toList();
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
  Future<AppResultState> makeDefaultCard({required String cardId}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.makeDefaultCard,
          headerWithAuth: true,
          data: {'card_id': cardId});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(true);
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
  Future<AppResultState> addCard({required String cardToken}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          url: ApiUrl.addCard,
          headerWithAuth: true,
          data: {'card_token': cardToken});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(true);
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
