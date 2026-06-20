
import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/product_detail/data/models/product_detail_model.dart';

sealed class ProductDetailRemoteDatasource {

  Future<AppResultState> fetchProductDetails({required int productId});
  Future<AppResultState> addProductFavourite({required int productId});
  Future<AppResultState> removeProductFavourite({required int productId});
  Future<AppResultState> addProductInCart({required int productId, required int quantity});
}

class ProductDetailRemoteDataSourceImpl implements ProductDetailRemoteDatasource {

  @override
  Future<AppResultState> fetchProductDetails({required int productId}) async {
    try {
      final result =  await _helper.execute(
        method: Method.get,
        url: "${ApiUrl.products}/$productId",
        headerWithAuth: true,
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        ProductDetailModel model = ProductDetailModel.fromJson(result.data);
        return AppResultState.success(model);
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

  @override
  Future<AppResultState> addProductInCart({required int productId, required int quantity}) async {
    try {
      final result =  await _helper.execute(
        method: Method.post,
        url: ApiUrl.addCart,
        headerWithAuth: true,
        data: {
          'product_id' : productId,
          'quantity' : quantity
        }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        return AppResultState.success(result.message);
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