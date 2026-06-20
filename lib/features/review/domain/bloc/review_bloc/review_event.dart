part of 'review_bloc.dart';

sealed class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object> get props => [];
}

class FetchReviewStatsEvent extends ReviewEvent{
  final String productId;

  const FetchReviewStatsEvent({required this.productId});
}

class FetchReviewEvent extends ReviewEvent {
  final int page;
  final String productId;
  final PagingController<int, Reviews> pagingController;

  const FetchReviewEvent({required this.page, required this.pagingController, required this.productId});
}
