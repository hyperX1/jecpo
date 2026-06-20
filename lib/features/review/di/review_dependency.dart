import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/datasources/review_remote_data_source.dart';
import 'package:jecpoapp/features/review/domain/bloc/add_review_bloc/add_review_bloc.dart';
import 'package:jecpoapp/features/review/domain/bloc/review_bloc/review_bloc.dart';

class ReviewDependency {
  ReviewDependency._();

  static void init() {
    getIt.registerFactory(
          () => AddReviewBloc(
        getIt<ReviewRemoteDataSourceImpl>(),
      ),
    );

    getIt.registerFactory(
          () => ReviewBloc(
        getIt<ReviewRemoteDataSourceImpl>(),
      ),
    );
    getIt.registerLazySingleton(
          () => ReviewRemoteDataSourceImpl(),
    );
  }
}