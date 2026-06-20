part of 'my_order_bloc.dart';

abstract class MyOrderState extends Equatable {
  const MyOrderState();
  @override
  List<Object?> get props => [];
}

class MyOrderInitialState extends MyOrderState {}

class MyOrderLoadingState extends MyOrderState {}

class DetailsLoadingState extends MyOrderState {}

class MyOrderSuccessState extends MyOrderState {}
class DetailsSuccessState extends MyOrderState {
  final DetailModel model;

  const DetailsSuccessState({required this.model});
}

class MyOrderErrorState extends MyOrderState {
  final Failure? failure;
  const MyOrderErrorState(this.failure);
}

class DetailsErrorState extends MyOrderState {
  final Failure? failure;
  const DetailsErrorState(this.failure);
}