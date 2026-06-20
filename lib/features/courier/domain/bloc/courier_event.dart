part of 'courier_bloc.dart';

sealed class CourierEvent extends Equatable {
  const CourierEvent();

  @override
  List<Object> get props => [];
}

class FetchCourierServicesEvent extends CourierEvent {
  final int page;
  final String? query;
  final PagingController<int, CourierModel> pagingController;

  const FetchCourierServicesEvent({required this.page, required this.pagingController,this.query});
}

class PlaceOrderEvent extends CourierEvent{
  final PlaceOrderModel model;

  const PlaceOrderEvent({required this.model});
}