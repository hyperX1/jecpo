part of 'card_bloc.dart';

sealed class CardEvent extends Equatable {
  const CardEvent();

  @override
  List<Object> get props => [];
}

class FetchPaymentCardsEvent extends CardEvent {}

class MakeDefaultCardEvent extends CardEvent {
  final String cardId;

  const MakeDefaultCardEvent({required this.cardId});
}

class AddCardEvent extends CardEvent {
  final String name;
  final String number;
  final String expiry;
  final String cvv;

  const AddCardEvent(
      {required this.name,
      required this.number,
      required this.expiry,
      required this.cvv});
}
