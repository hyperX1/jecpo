part of 'order_detail_bloc.dart';

abstract class OrderDetailState extends Equatable {
  const OrderDetailState();
  @override
  List<Object?> get props => [];
}

class OrderDetailInitialState extends OrderDetailState {}

class OrderDetailLoadingState extends OrderDetailState {}

class OrderDetailSuccessState extends OrderDetailState {
  final OrderDetailModel orderDetails;
  const OrderDetailSuccessState({required this.orderDetails});
}

class OrderDetailErrorState extends OrderDetailState {
  final Failure? failure;
  const OrderDetailErrorState(this.failure);
}