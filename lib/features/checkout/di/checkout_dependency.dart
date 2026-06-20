import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/datasources/address_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/data/datasources/order_detail_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/data/datasources/payment_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/address_bloc/address_bloc.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/order_details_bloc/order_detail_bloc.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/payment_bloc/payment_bloc.dart';

class CheckoutDependency {
  CheckoutDependency._();

  static void init() {
    getIt.registerFactory(
      () => OrderDetailBloc(
        getIt<OrderDetailRemoteDataSourceImpl>(),
      ),
    );
    getIt.registerFactory(
      () => AddressBloc(
        getIt<AddressRemoteDataSourceImpl>(),
      ),
    );
    getIt.registerFactory(
      () => PaymentBloc(
        getIt<PaymentRemoteDatasourceImpl>(),
      ),
    );

    getIt.registerLazySingleton(
      () => OrderDetailRemoteDataSourceImpl(),
    );

    getIt.registerLazySingleton(
      () => AddressRemoteDataSourceImpl(),
    );

    getIt.registerLazySingleton(
      () => PaymentRemoteDatasourceImpl(),
    );
  }
}
