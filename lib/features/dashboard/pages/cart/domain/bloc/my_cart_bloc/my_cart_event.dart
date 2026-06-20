part of 'my_cart_bloc.dart';

sealed class MyCartEvent extends Equatable {
  const MyCartEvent();

  @override
  List<Object> get props => [];
}

class FetchMyCartEvent extends MyCartEvent {}

class UpdateQuantityEvent extends MyCartEvent {
  final int productId;
  final int quantity;

  const UpdateQuantityEvent({required this.productId, required this.quantity});
}

class ApplyPromoCodeEvent extends MyCartEvent {
  final String code;

  const ApplyPromoCodeEvent({required this.code});
}
