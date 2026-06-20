import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/dispute_product_model.dart';

sealed class DisputeRemoteDataSource {
  Future<AppResultState> getDisputedProducts(
      {required int page, required String search});

  Future<AppResultState> addDisputedProduct(
      {required DisputeProductModel model});
}

class DisputeRemoteDataSourceImpl implements DisputeRemoteDataSource {
  @override
  Future<AppResultState> getDisputedProducts(
      {required int page, required String search}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.disputeCenter,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'page': page, 'per_page': 10, 'search': search});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'product_list': result.data,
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
  Future<AppResultState> addDisputedProduct({required DisputeProductModel model}) async {
    try {
      final List<MultipartFile> multipartImages = [];
      if (model.images != null && model.images!.isNotEmpty) {
        for (File image in model.images!) {
          multipartImages.add(await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ));
        }
      }
      final formData = FormData();

      formData.fields.add(MapEntry('order_id', model.orderId ?? ""));
      formData.fields.add(MapEntry('reason', model.reason ?? ""));
      formData.fields.add(MapEntry('description', model.description ?? ""));

      if (multipartImages.isNotEmpty) {
        for (var image in multipartImages) {
          formData.files.add(MapEntry('images[]', image));
        }
      }

      final result = await _helper.execute(
        method: Method.post,
        url: ApiUrl.addDispute,
        headerWithAuth: true,
        isMultipart: true,
        data: formData,
      );

      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(true);
      } else {
        return AppResultState.error(
          Failure(message: result.message, errorCode: result.status ?? 0),
        );
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);
      return AppResultState.error(Failure(message: e.toString()));
    }
  }


  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}
