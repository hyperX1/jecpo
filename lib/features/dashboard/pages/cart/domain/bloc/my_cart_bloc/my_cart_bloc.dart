import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/datasources/my_cart_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/promo_code_model.dart';
part 'my_cart_event.dart';
part 'my_cart_state.dart';

class MyCartBloc extends Bloc<MyCartEvent, MyCartState> {
  final MyCartRemoteDatasourceImpl _repository;

  MyCartBloc(this._repository) : super(MyCartInitialState()) {
    on<FetchMyCartEvent>(_fetchMyCart);
    on<UpdateQuantityEvent>(_updateQuantity);
    on<ApplyPromoCodeEvent>(_applyPromoCode);
  }

  Future<void> _fetchMyCart(FetchMyCartEvent event, Emitter emit) async {
    emit(MyCartLoadingState());

    final result = await _repository.fetchMyCart();
    if (result is SuccessState) {
      emit(MyCartSuccessState(myCart: result.value));
    } else if (result is ErrorState) {
      emit(MyCartErrorState(result.failure));
    }
  }

  Future<void> _updateQuantity(UpdateQuantityEvent event, Emitter emit) async {
    emit(QuantityLoadingState());

    final result = await _repository.updateProductQuantity(
        productId: event.productId, quantity: event.quantity);
    if (result is SuccessState) {
      emit(QuantitySuccessState());
    } else if (result is ErrorState) {
      emit(QuantityErrorState(result.failure));
    }
  }

  Future<void> _applyPromoCode(ApplyPromoCodeEvent event, Emitter emit) async {
    emit(PromoCodeLoadingState());

    final result = await _repository.applyPromoCode(
        code: event.code);
    if (result is SuccessState) {
      emit(PromoCodeSuccessState(promoCode: result.value));
    } else if (result is ErrorState) {
      emit(PromoCodeErrorState(result.failure));
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE MyCartBloc =====");
    return super.close();
  }
}
