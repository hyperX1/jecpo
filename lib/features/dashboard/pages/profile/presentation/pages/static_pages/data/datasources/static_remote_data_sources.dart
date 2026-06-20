import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/data/models/faqs_model.dart';

sealed class StaticRemoteDataSources {
  Future<AppResultState> fetchTermsAndConditions();
  Future<AppResultState> fetchPrivacyAndPolicy();
  Future<AppResultState> fetchRefundPolicy();
  Future<AppResultState> fetchFaqs();
}

class StaticRemoteDataSourcesImpl implements StaticRemoteDataSources {
  @override
  Future<AppResultState> fetchTermsAndConditions() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.termsAndConditions,
          headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.data);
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
  Future<AppResultState> fetchPrivacyAndPolicy() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.privacyAndPolicy,
          headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.data);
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
  Future<AppResultState> fetchRefundPolicy() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.refundPolicy,
          headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.data);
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
  Future<AppResultState> fetchFaqs() async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.faqs,
          headerWithAuth: true);
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<FaqsModel> model = list.map((e)=>FaqsModel.fromJson(e)).toList();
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
