import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/chat/bloc/filter_bloc/filter_bloc.dart';
import 'package:jecpoapp/features/chat/data/filter_remote_data_source.dart';

class FilterChatDependency {
  FilterChatDependency._();

  static void init() {
    getIt.registerFactory(
          () => FilterBloc(
        getIt<FilterRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => FilterRemoteDataSourceImpl(),
    );
  }
}
