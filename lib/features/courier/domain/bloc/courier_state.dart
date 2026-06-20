part of 'courier_bloc.dart';

abstract class CourierState extends Equatable {
  const CourierState();
  @override
  List<Object?> get props => [];
}

class CourierInitialState extends CourierState {}

class CourierLoadingState extends CourierState {}
class PlaceOrderLoadingState extends CourierState {}

class CourierSuccessState extends CourierState {}

class PlaceOrderSuccessState extends CourierState {
  final Map<String, dynamic> data;

  const PlaceOrderSuccessState({required this.data});
}

class CourierErrorState extends CourierState {
  final Failure? failure;
  const CourierErrorState(this.failure);
}

class PlaceOrderErrorState extends CourierState {
  final Failure? failure;
  const PlaceOrderErrorState(this.failure);
}