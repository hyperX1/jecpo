part of 'card_bloc.dart';

abstract class CardState extends Equatable {
  const CardState();
  @override
  List<Object?> get props => [];
}

class CardInitialState extends CardState {}

class CardLoadingState extends CardState {}

class DefaultLoadingState extends CardState {}

class AddCardLoadingState extends CardState {}

class DefaultSuccessState extends CardState {
  final String cardId;

  const DefaultSuccessState({required this.cardId});
}

class CardSuccessState extends CardState {
  final List<PaymentCardModel> cardList;

  const CardSuccessState({required this.cardList});
}

class AddCardSuccessState extends CardState{}

class CardErrorState extends CardState {
  final Failure? failure;
  const CardErrorState(this.failure);
}

class DefaultErrorState extends CardState {
  final Failure? failure;
  const DefaultErrorState(this.failure);
}

class AddCardErrorState extends CardState {
  final Failure? failure;
  const AddCardErrorState(this.failure);
}
