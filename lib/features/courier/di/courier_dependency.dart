import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/courier/data/datasources/courier_remote_datasource.dart';
import 'package:jecpoapp/features/courier/domain/bloc/courier_bloc.dart';

class CourierDependency {
  CourierDependency._();

  static void init() {
    getIt.registerFactory(
          () => CourierBloc(
        getIt<CourierRemoteDatasourceImpl>(),
      ),
    );
    getIt.registerLazySingleton(
          () => CourierRemoteDatasourceImpl(),
    );
  }
}
