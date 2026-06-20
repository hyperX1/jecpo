import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/datasources/my_cart_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/datasources/product_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/domain/bloc/my_cart_bloc/my_cart_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/domain/bloc/product_bloc/product_bloc.dart';

class CartDependency {
  CartDependency._();

  static void init() {
    getIt.registerFactory(
          () => ProductBloc(
        getIt<ProductRemoteDatasourceImpl>(),
      ),
    );

    getIt.registerFactory(
          () => MyCartBloc(
        getIt<MyCartRemoteDatasourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => ProductRemoteDatasourceImpl(),
    );
    getIt.registerLazySingleton(
          () => MyCartRemoteDatasourceImpl(),
    );
  }
}