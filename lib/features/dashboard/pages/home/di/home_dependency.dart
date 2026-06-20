import 'package:jecpoapp/configs/injector/injector_conf.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/datasources/home_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/banner_bloc/banner_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/categories_bloc/home_categories_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/products_bloc/home_product_bloc.dart';

class HomeDependency {
  HomeDependency._();

  static void init() {
    getIt.registerFactory(
      () => HomeCategoriesBloc(
        getIt<HomeRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerFactory(
      () => HomeProductBloc(
        getIt<HomeRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerFactory(
          () => BannerBloc(
        getIt<HomeRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
      () => HomeRemoteDataSourceImpl(),
    );
  }
}
