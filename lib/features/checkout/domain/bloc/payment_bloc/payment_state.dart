part of 'payment_bloc.dart';

abstract class PaymentState extends Equatable {
  const PaymentState();
  @override
  List<Object?> get props => [];
}

class PaymentInitialState extends PaymentState {}

class PaymentLoadingState extends PaymentState {}

class PaymentSuccessState extends PaymentState {
  final List<PaymentCardModel> cardList;
  const PaymentSuccessState({required this.cardList});
}

class PaymentErrorState extends PaymentState {
  final Failure? failure;
  const PaymentErrorState(this.failure);
}