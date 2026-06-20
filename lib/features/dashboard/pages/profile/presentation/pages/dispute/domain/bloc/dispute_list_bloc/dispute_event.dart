part of 'dispute_bloc.dart';

sealed class DisputeEvent extends Equatable {
  const DisputeEvent();

  @override
  List<Object> get props => [];
}

class FetchDisputedActiveProductsEvent extends DisputeEvent {
  final int page;
  final String search;
  final PagingController<int, DisputeModel> pagingController;

  const FetchDisputedActiveProductsEvent(
      {required this.page,
      required this.pagingController,
      required this.search});
}

class FetchDisputedClosedProductsEvent extends DisputeEvent {
  final int page;
  final String search;
  final PagingController<int, DisputeModel> pagingController;

  const FetchDisputedClosedProductsEvent(
      {required this.page,
      required this.pagingController,
      required this.search});
}
