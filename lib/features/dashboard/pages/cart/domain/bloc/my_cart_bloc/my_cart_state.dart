part of 'my_cart_bloc.dart';

abstract class MyCartState extends Equatable {
  const MyCartState();
  @override
  List<Object?> get props => [];
}

class MyCartInitialState extends MyCartState {}

class MyCartLoadingState extends MyCartState {}

class QuantityLoadingState extends MyCartState {}

class PromoCodeLoadingState extends MyCartState {}

class MyCartSuccessState extends MyCartState {
  final MyCartModel myCart;
  const MyCartSuccessState({required this.myCart});
}

class PromoCodeSuccessState extends MyCartState {
  final PromoCode promoCode;
  const PromoCodeSuccessState({required this.promoCode});
}

class QuantitySuccessState extends MyCartState {}

class MyCartErrorState extends MyCartState {
  final Failure? failure;
  const MyCartErrorState(this.failure);
}

class QuantityErrorState extends MyCartState {
  final Failure? failure;
  const QuantityErrorState(this.failure);
}

class PromoCodeErrorState extends MyCartState {
  final Failure? failure;
  const PromoCodeErrorState(this.failure);
}
