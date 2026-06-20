import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';

sealed class ProductRemoteDatasource {

  Future<AppResultState> fetchBestProducts({required int page});
  Future<AppResultState> addProductFavourite({required int productId});
  Future<AppResultState> removeProductFavourite({required int productId});
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {

  @override
  Future<AppResultState> fetchBestProducts({required int page}) async {
    try {
      final result =  await _helper.execute(
        method: Method.get,
        url: ApiUrl.products,
        headerWithAuth: true,
        isQueryParameter: true,
        data: {
          'type' : 'best_selling',
          'page' : page,
          'per_page' : 10
        }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){

        return AppResultState.success({
          'product_list' : result.data['best_selling'],
          'total_pages' : result.pagination?.totalPages,
          'page' : result.pagination?.pageNumber
        });
      }else{
        return AppResultState.error(Failure(message: result.message, errorCode: result.status??0));
      }
    } on ApiException catch (error){
      return AppResultState.error(Failure(message: error.message));

    }
    catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(message: e.toString(),));
    }
  }

  @override
  Future<AppResultState> addProductFavourite({required int productId}) async {
    try {
      final result =  await _helper.execute(
          method: Method.post,
          url: ApiUrl.addFavourites,
          headerWithAuth: true,
          data: {
            'product_id' : productId
          }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        return AppResultState.success(true);
      }else{
        return AppResultState.error(Failure(message: result.message, errorCode: result.status??0));
      }
    } on ApiException catch (error){
      return AppResultState.error(Failure(message: error.message));

    }
    catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(message: e.toString(),));
    }
  }

  @override
  Future<AppResultState> removeProductFavourite({required int productId}) async {
    try {
      final result =  await _helper.execute(
          method: Method.post,
          url: ApiUrl.removeFavourites,
          headerWithAuth: true,
          data: {
            'product_id' : productId
          }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        return AppResultState.success(false);
      }else{
        return AppResultState.error(Failure(message: result.message, errorCode: result.status??0));
      }
    } on ApiException catch (error){
      return AppResultState.error(Failure(message: error.message));

    }
    catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(message: e.toString(),));
    }
  }

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}