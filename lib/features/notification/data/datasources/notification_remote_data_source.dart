import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';

sealed class NotificationRemoteDatasource {
  Future<AppResultState> fetchNotification({required int page});
  Future<AppResultState> markAllRead();
}

class NotificationRemoteDatasourceImpl implements NotificationRemoteDatasource {
  @override
  Future<AppResultState> fetchNotification({required int page}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.notification,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'page': page, 'per_page': 10});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'notification_list': result.data,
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
  Future<AppResultState> markAllRead() async {
    try {
      final result = await _helper.execute(
        method: Method.post,
        url: ApiUrl.readAllNotification,
        headerWithAuth: true,
      );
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
