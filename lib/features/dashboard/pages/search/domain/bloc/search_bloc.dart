import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/search/data/datasources/search_remote_datasource.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRemoteDatasourceImpl _repository;

  SearchBloc(this._repository) : super(AllProductInitialState()) {
    on<FetchProductsEvent>(_fetchProducts);
    on<AddFavourite>(_addFavourite);
    on<RemoveFavourite>(_removeFavourite);
  }

  Future<void> _fetchProducts(
      FetchProductsEvent event, Emitter<SearchState> emit) async {
    emit(AllProductLoadingState());

    final result = await _repository.fetchAllProducts(
        page: event.page, query: event.query);
    if (result is SuccessState) {
      final courierList = (result.value['product_list'] as List)
          .map((e) => BestProductModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(courierList);
      } else {
        event.pagingController.appendPage(courierList, currentPage + 1);
      }
      emit(AllProductSuccessState());
    } else if (result is ErrorState) {
      emit(AllProductErrorState(result.failure));
    }
  }

  Future<void> _addFavourite(AddFavourite event, Emitter emit) async {
    emit(FavLoadingState());

    final result = await _repository.addProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavSuccessState(isFavourite: result.value));
    } else if (result is ErrorState) {
      emit(FavErrorState(result.failure));
    }
  }

  Future<void> _removeFavourite(
      RemoveFavourite event, Emitter emit) async {
    emit(FavLoadingState());

    final result =
    await _repository.removeProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavSuccessState(isFavourite: result.value));
    } else if (result is ErrorState) {
      emit(FavErrorState(result.failure));
    }
  }
}