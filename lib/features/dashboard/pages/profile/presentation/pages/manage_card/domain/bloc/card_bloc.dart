import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/core/utils/card_utils.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/data/datasources/card_remote_data_source.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

part 'card_event.dart';
part 'card_state.dart';

class CardBloc extends Bloc<CardEvent, CardState> {
  final CardRemoteDataSourcesImpl _repository;

  CardBloc(this._repository) : super(CardInitialState()) {
    on<FetchPaymentCardsEvent>(_getCards);
    on<MakeDefaultCardEvent>(_makeDefaultCard);
    on<AddCardEvent>(_addCard);
  }

  Future<void> _getCards(FetchPaymentCardsEvent event, Emitter emit) async {
    emit(CardLoadingState());

    final result = await _repository.getPaymentCards();
    if (result is SuccessState) {
      emit(CardSuccessState(cardList: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message != null) {
        emit(CardErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(CardErrorState(result.failure));
      }
    }
  }

  Future<void> _makeDefaultCard(MakeDefaultCardEvent event, Emitter emit) async {
    emit(DefaultLoadingState());

    final result = await _repository.makeDefaultCard(cardId: event.cardId);
    if (result is SuccessState) {
      emit(DefaultSuccessState(cardId: event.cardId));
    } else if (result is ErrorState) {
      if (result.failure?.message != null) {
        emit(DefaultErrorState(Failure(message: 'No Cards Added')));
      } else {
        emit(DefaultErrorState(result.failure));
      }
    }
  }

  Future<void> _addCard(AddCardEvent event, Emitter emit) async {
    emit(AddCardLoadingState());
    final name = CardUtils.validateCardName(event.name);
    final number = CardUtils.validateCardNum(event.number);
    final expiry = CardUtils.validateDate(event.expiry);
    final cvv = CardUtils.validateCVV(event.cvv);

    if(name != null){
      emit(AddCardErrorState(Failure(message: name)));
    }else if(number != null){
      emit(AddCardErrorState(Failure(message: number)));
    }else if(expiry != null){
      emit(AddCardErrorState(Failure(message: expiry)));
    }else if(cvv != null){
      emit(AddCardErrorState(Failure(message: cvv)));
    }else {
      String id = await Util.createStripe(
          name: event.name,
          card: CardDetails(
              number: event.number,
              expirationMonth: CardUtils.getExpiryDate(event.expiry)[0],
              expirationYear:  CardUtils.convertYearTo4Digits(CardUtils.getExpiryDate(event.expiry)[1]),
              cvc: event.cvv));

      final result = await _repository.addCard(cardToken: id);
      if (result is SuccessState) {
        emit(AddCardSuccessState());
      }
      else if (result is ErrorState) {
        if (result.failure?.message == null) {
          emit(AddCardErrorState(Failure(message: 'Something went wrong')));
        } else {
          emit(AddCardErrorState(result.failure));
        }
      }
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE CardBloc =====");
    return super.close();
  }
}
