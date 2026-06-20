import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/datasources/payment_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRemoteDatasourceImpl _repository;

  PaymentBloc(this._repository) : super(PaymentInitialState()) {
    on<FetchPaymentCardsEvent>(_fetchPaymentCards);
  }

  Future<void> _fetchPaymentCards(FetchPaymentCardsEvent event, Emitter emit) async {
    emit(PaymentLoadingState());

    final result = await _repository.fetchAllCards();
    if (result is SuccessState) {
      emit(PaymentSuccessState(cardList: result.value));
    } else if (result is ErrorState) {
      emit(PaymentErrorState(result.failure));
    }
  }
}