import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/datasources/product_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRemoteDatasourceImpl _repository;

  ProductBloc(this._repository) : super(ProductInitialState()) {
    on<FetchProductEvent>(_fetchProducts);
    on<AddProductFavourite>(_addFavourite);
    on<RemoveProductFavourite>(_removeFavourite);
  }


  Future<void> _fetchProducts(
      FetchProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoadingState());

    final result = await _repository.fetchBestProducts(page: event.page);
    if (result is SuccessState) {
      final productList = (result.value['product_list'] as List)
          .map((e) => BestProductModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(productList);
      } else {
        event.pagingController.appendPage(productList, currentPage + 1);
      }
      emit(ProductSuccessState());
    } else if (result is ErrorState) {
      emit(ProductErrorState(result.failure));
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

  @override
  Future<void> close() {
    logger.i("===== CLOSE ProductBloc =====");
    return super.close();
  }
}