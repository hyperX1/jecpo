import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/datasources/review_remote_data_source.dart';
import 'package:jecpoapp/features/review/data/models/review_model.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewRemoteDataSourceImpl _repository;

  ReviewBloc(this._repository) : super(ReviewInitialState()) {
    on<FetchReviewStatsEvent>(_fetchReviewStats);
    on<FetchReviewEvent>(_fetchPendingOrders);
  }

  Future<void> _fetchReviewStats(
      FetchReviewStatsEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoadingState());

    final result = await _repository.getReviewData(productId: event.productId);
    if (result is SuccessState) {
      final model = result.value;
      emit(ReviewStatsSuccessState(model: model));
    }
    else if (result is ErrorState) {
      emit(ReviewErrorState(result.failure));
    }
  }

  Future<void> _fetchPendingOrders(
      FetchReviewEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoadingState());

    final result = await _repository.getReviews(page: event.page,productId: event.productId);
    if (result is SuccessState) {
      final reviewList = (result.value['reviews_list'] as List)
          .map((e) => Reviews.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(reviewList);
      } else {
        event.pagingController.appendPage(reviewList, currentPage + 1);
      }
      emit(ReviewSuccessState());
    }
    else if (result is ErrorState) {
      emit(ReviewErrorState(result.failure));
    }
  }
}