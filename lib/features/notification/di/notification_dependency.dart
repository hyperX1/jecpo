import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/notification/data/datasources/notification_remote_data_source.dart';
import 'package:jecpoapp/features/notification/domain/bloc/notification_bloc.dart';

class NotificationDependency {
  NotificationDependency._();

  static void init() {
    getIt.registerFactory(
          () => NotificationBloc(
        getIt<NotificationRemoteDatasourceImpl>(),
      ),
    );
    getIt.registerLazySingleton(
          () => NotificationRemoteDatasourceImpl(),
    );
  }
}