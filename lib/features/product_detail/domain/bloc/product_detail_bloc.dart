import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/product_detail/data/datasources/product_detail_remote_datasource.dart';
import 'package:jecpoapp/features/product_detail/data/models/product_detail_model.dart';
part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final ProductDetailRemoteDataSourceImpl _repository;

  ProductDetailBloc(this._repository) : super(ProductDetailInitialState()) {
    on<GetProductDetails>(_fetchProductDetails);
    on<AddProductFavourite>(_addFavourite);
    on<RemoveProductFavourite>(_removeFavourite);
    on<AddProductInCart>(_addProductInCart);
  }

  Future<void> _fetchProductDetails(
      GetProductDetails event, Emitter emit) async {
    emit(ProductDetailLoadingState());

    final result = await _repository.fetchProductDetails(productId: event.id);
    if (result is SuccessState) {
      emit(ProductDetailSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(ProductDetailErrorState(result.failure));
    }
  }

  Future<void> _addFavourite(AddProductFavourite event, Emitter emit) async {
    emit(FavouriteLoadingState());

    final result = await _repository.addProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavouriteSuccessState(isFavourite: result.value));
    } else if (result is ErrorState) {
      emit(FavouriteErrorState(result.failure));
    }
  }

  Future<void> _removeFavourite(
      RemoveProductFavourite event, Emitter emit) async {
    emit(FavouriteLoadingState());

    final result =
        await _repository.removeProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavouriteSuccessState(isFavourite: result.value));
    } else if (result is ErrorState) {
      emit(FavouriteErrorState(result.failure));
    }
  }

  Future<void> _addProductInCart(AddProductInCart event, Emitter emit) async {
    emit(AddCartLoadingState());

    final result = await _repository.addProductInCart(
        productId: event.id, quantity: event.quantity);
    if (result is SuccessState) {
      emit(AddCartSuccessState(message: result.value));
    } else if (result is ErrorState) {
      emit(AddCartErrorState(result.failure));
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE ProductDetailBloc =====");
    return super.close();
  }
}
