import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/data/datasources/profile_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/domain/bloc/profile_bloc/profile_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/datasources/dispute_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/domain/bloc/dispute_list_bloc/dispute_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/domain/bloc/dispute_product_bloc/dispute_product_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/edit_profile/data/datasources/edit_profile_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/edit_profile/domain/bloc/edit_profile_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/emergency_support/data/support_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/emergency_support/domain/bloc/support_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/favourite/data/datasources/favourite_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/favourite/domain/bloc/favourite_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/data/datasources/card_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/domain/bloc/card_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/datasources/my_order_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/domain/bloc/my_order_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/data/datasources/static_remote_data_sources.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/domain/bloc/static_bloc.dart';

class ProfileDependency {
  ProfileDependency._();

  static void init() {
    getIt.registerFactory(
      () => ProfileBloc(
        getIt<ProfileRemoteDatasourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
      () => ProfileRemoteDatasourceImpl(),
    );

    getIt.registerFactory(
          () => EditProfileBloc(
        getIt<EditProfileRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => EditProfileRemoteDataSourceImpl(),
    );

    getIt.registerFactory(
          () => SupportBloc(
        getIt<SupportRemoteDataSourcesImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => SupportRemoteDataSourcesImpl(),
    );

    getIt.registerFactory(
          () => StaticBloc(
        getIt<StaticRemoteDataSourcesImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => StaticRemoteDataSourcesImpl(),
    );

    getIt.registerFactory(
          () => CardBloc(
        getIt<CardRemoteDataSourcesImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => CardRemoteDataSourcesImpl(),
    );

    getIt.registerFactory(
          () => DisputeBloc(
        getIt<DisputeRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerFactory(
          () => DisputeProductBloc(
        getIt<DisputeRemoteDataSourceImpl>(),
      ),
    );


    getIt.registerLazySingleton(
          () => DisputeRemoteDataSourceImpl(),
    );

    getIt.registerFactory(
          () => FavouriteBloc(
        getIt<FavouriteRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => FavouriteRemoteDataSourceImpl(),
    );

    getIt.registerFactory(
          () => MyOrderBloc(
        getIt<MyOrderRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
          () => MyOrderRemoteDataSourceImpl(),
    );
  }
}
