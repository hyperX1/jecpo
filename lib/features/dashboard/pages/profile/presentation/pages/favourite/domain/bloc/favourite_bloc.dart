import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/favourite/data/datasources/favourite_remote_data_source.dart';

part 'favourite_event.dart';
part 'favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  final FavouriteRemoteDataSourceImpl _repository;

  FavouriteBloc(this._repository) : super(FavouriteProductInitialState()) {
    on<FetchProductsEvent>(_fetchProducts);
    on<RemoveFavourite>(_removeFavourite);
  }

  Future<void> _fetchProducts(
      FetchProductsEvent event, Emitter<FavouriteState> emit) async {
    emit(FavouriteProductLoadingState());

    final result = await _repository.getFavouriteProducts(page: event.page);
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
      emit(FavouriteProductSuccessState());
    } else if (result is ErrorState) {
      emit(FavouriteProductErrorState(result.failure));
    }
  }

  Future<void> _removeFavourite(RemoveFavourite event, Emitter emit) async {
    emit(RemoveLoadingState());

    final result =
        await _repository.removeProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(RemoveSuccessState());
    } else if (result is ErrorState) {
      emit(RemoveErrorState(result.failure));
    }
  }
}
