
import 'package:jecpoapp/core/api/api_exception.dart';
import 'package:jecpoapp/core/api/network_status_constants.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/banner_model.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/categories_model.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';

sealed class HomeRemoteDatasource {
  Future<AppResultState> fetchBanners();
  Future<AppResultState> fetchCategories(PaginationModel model);
  Future<AppResultState> fetchBestProducts(PaginationModel model);
  Future<AppResultState> addProductFavourite({required int productId});
  Future<AppResultState> removeProductFavourite({required int productId});
}

class HomeRemoteDataSourceImpl implements HomeRemoteDatasource {

  @override
  Future<AppResultState> fetchBanners() async {
    try {
     final result =  await _helper.execute(
        method: Method.get,
        url: ApiUrl.homeBanners,
        headerWithAuth: true,
      );
     if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
       Iterable list = result.data;
       List<BannerModel> banners = list.map((data) => BannerModel.fromJson(data)).toList();

       return AppResultState.success(banners);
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
  Future<AppResultState> fetchCategories(PaginationModel model) async {
    try {
     final result =  await _helper.execute(
        method: Method.get,
        url: ApiUrl.categories,
        headerWithAuth: true,
        data: model.toMap(),
      );
     if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
       Iterable list = result.data;
       List<Categories> categories = list.map((data) => Categories.fromJson(data)).toList();

       return AppResultState.success(categories);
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
  Future<AppResultState> fetchBestProducts(PaginationModel model) async {
    try {
     final result =  await _helper.execute(
        method: Method.get,
        url: ApiUrl.products,
        headerWithAuth: true,
        data: model.toMap(),
      );
     if(result.status == NetworkStatusConstants.STATUS_CODE_OK){
       ProductModel model =  ProductModel.fromJson(result.data);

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

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}