import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/search/data/datasources/search_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/search/domain/bloc/search_bloc.dart';

class SearchDependency {
  SearchDependency._();

  static void init() {
    getIt.registerFactory(
          () => SearchBloc(
        getIt<SearchRemoteDatasourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => SearchRemoteDatasourceImpl(),
    );
  }
}