import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/models/review_model.dart';
import 'package:jecpoapp/features/review/data/models/write_review_model.dart';

sealed class ReviewRemoteDataSource {
  Future<AppResultState> getReviews({required int page, required String productId});

  Future<AppResultState> addReview({required WriteReviewModel model});

  Future<AppResultState> getReviewData({required String productId});
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  @override
  Future<AppResultState> getReviews({required int page, required String productId}) async {
    try {
      final result = await _helper.execute(
        method: Method.get,
        url: ApiUrl.review,
        headerWithAuth: true,
        isQueryParameter: true,
        data: {'page': page, 'per_page': 10, 'product_id': int.parse(productId)},
      );
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success({
          'reviews_list': result.data,
          'total_pages': result.pagination?.totalPages ?? 1,
          'page': result.pagination?.pageNumber ?? 1,
        });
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

  @override
  Future<AppResultState> getReviewData({required String productId}) async {
    try {
      final result = await _helper.execute(
        method: Method.get,
        url: ApiUrl.getReviewData,
        headerWithAuth: true,
        isQueryParameter: true,
        data: {'product_id': int.parse(productId)},
      );
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {

        ReviewModel model = ReviewModel.fromJson(result.data);
        return AppResultState.success(model);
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


  @override
  Future<AppResultState> addReview({required WriteReviewModel model}) async {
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

      formData.fields.add(MapEntry('product_id', model.productId ?? ""));
      formData.fields.add(MapEntry('rating', model.rating.toString()));
      formData.fields.add(MapEntry('review', model.review ?? ""));

      if (multipartImages.isNotEmpty) {
        for (var image in multipartImages) {
          formData.files.add(MapEntry('media_files[]', image));
        }
      }

      final result = await _helper.execute(
        method: Method.post,
        url: ApiUrl.addReview,
        headerWithAuth: true,
        isMultipart: true,
        data: formData,
      );

      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        return AppResultState.success(result.data['product_id']);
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
