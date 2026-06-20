import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/product_detail/data/datasources/product_detail_remote_datasource.dart';
import 'package:jecpoapp/features/product_detail/domain/bloc/product_detail_bloc.dart';

class ProductDetailDependency {
  ProductDetailDependency._();

  static void init() {
    getIt.registerFactory(
          () => ProductDetailBloc(
        getIt<ProductDetailRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => ProductDetailRemoteDataSourceImpl(),
    );
  }
}