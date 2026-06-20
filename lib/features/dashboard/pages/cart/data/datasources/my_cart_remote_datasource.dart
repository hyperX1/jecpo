
import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/promo_code_model.dart';

sealed class MyCartRemoteDatasource {

  Future<AppResultState> fetchMyCart();
  Future<AppResultState> updateProductQuantity({required int productId, required int quantity});
  Future<AppResultState> applyPromoCode({required String code});
}

class MyCartRemoteDatasourceImpl implements MyCartRemoteDatasource {

  @override
  Future<AppResultState> fetchMyCart() async {
    try {
      final result =  await _helper.execute(
        method: Method.get,
        url: ApiUrl.carts,
        headerWithAuth: true,
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        if(result.data is List){
          return AppResultState.error(Failure(message: result.message));
        }else{
          MyCartModel model = MyCartModel.fromJson(result.data);
          return AppResultState.success(model);
        }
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
  Future<AppResultState> updateProductQuantity({required int productId, required int quantity}) async {
    try {
      final result =  await _helper.execute(
        method: Method.post,
        url: ApiUrl.cartsUpdateQuantity,
        headerWithAuth: true,
        data: {
          'product_id' : productId,
          'quantity' : quantity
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
  Future<AppResultState> applyPromoCode({required String code}) async {
    try {
      final result =  await _helper.execute(
        method: Method.post,
        url: ApiUrl.applyPromoCode,
        headerWithAuth: true,
        data: {
          'promocode' : code
        }
      );
      if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
        final model = PromoCode.fromJson(result.data);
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

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}