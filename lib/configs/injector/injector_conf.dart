import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:jecpoapp/core/common/widget/connection/internet_connectivity_cubit.dart';
import 'package:jecpoapp/core/themes/text_styling.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/user_type_cubit.dart';
import 'package:jecpoapp/features/chat/di/filter_chat_dependency.dart';
import 'package:jecpoapp/features/checkout/di/checkout_dependency.dart';
import 'package:jecpoapp/features/courier/di/courier_dependency.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/di/cart_dependency.dart';
import 'package:jecpoapp/features/dashboard/pages/home/di/home_dependency.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/di/profile_dependency.dart';
import 'package:jecpoapp/features/dashboard/pages/search/di/search_dependency.dart';
import 'package:jecpoapp/features/notification/di/notification_dependency.dart';
import 'package:jecpoapp/features/product_detail/di/product_detail_dependency.dart';
import 'package:jecpoapp/features/review/di/review_dependency.dart';

import 'injector.dart';

final getIt = GetIt.I;

void configureDependencies() {
  AuthDepedency.init();
  HomeDependency.init();
  ProductDetailDependency.init();
  CartDependency.init();
  CheckoutDependency.init();
  CourierDependency.init();
  SearchDependency.init();
  ProfileDependency.init();
  NotificationDependency.init();
  ReviewDependency.init();
  FilterChatDependency.init();

  getIt.registerLazySingleton(
    () => ThemeBloc(),
  );

  getIt.registerLazySingleton(
    () => TranslateBloc(),
  );

  getIt.registerLazySingleton(
        () => UserTypeCubit(
      SecureLocalStorage(
        getIt<FlutterSecureStorage>(),
      ),
    ),
  );

  getIt.registerLazySingleton(
    () => ApiHelper(
      getIt<Dio>(),
    ),
  );

  getIt.registerLazySingleton(
    () => Dio()
      ..interceptors.add(
        getIt<ApiInterceptor>(),
      ),
  );

  getIt.registerLazySingleton(
    () => ApiInterceptor(),
  );

  getIt.registerLazySingleton(
    () => SecureLocalStorage(
      getIt<FlutterSecureStorage>(),
    ),
  );

  getIt.registerLazySingleton(
    () => HiveLocalStorage(),
  );

  getIt.registerLazySingleton(
    () => NetworkInfo(
      getIt<InternetConnectionChecker>(),
    ),
  );

  getIt.registerLazySingleton(
    () => InternetConnectionChecker(),
  );

  getIt.registerLazySingleton(
    () => const FlutterSecureStorage(),
  );

  getIt.registerLazySingleton(
    () => ConnectionCubit(),
  );

  getIt.registerLazySingleton(() => TextStyleCustom());
}
