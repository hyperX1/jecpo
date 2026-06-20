part of 'my_order_bloc.dart';

sealed class MyOrderEvent extends Equatable {
  const MyOrderEvent();

  @override
  List<Object> get props => [];
}

class FetchPendingOrdersEvent extends MyOrderEvent {
  final int page;
  final String status;
  final PagingController<int, MyOrderModel> pagingController;

  const FetchPendingOrdersEvent(
      {required this.page,
      required this.pagingController,
      required this.status});
}

class FetchDeliveredOrdersEvent extends MyOrderEvent {
  final int page;
  final String status;
  final PagingController<int, MyOrderModel> pagingController;

  const FetchDeliveredOrdersEvent(
      {required this.page,
      required this.pagingController,
      required this.status});
}

class GetOrderDetailsEvent extends MyOrderEvent {
  final int orderId;

  const GetOrderDetailsEvent(
      {required this.orderId,});
}
