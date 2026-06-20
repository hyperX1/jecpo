import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/datasources/home_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';

part 'home_product_event.dart';
part 'home_product_state.dart';

class HomeProductBloc extends Bloc<HomeProductEvent, HomeProductState> {
  final HomeRemoteDataSourceImpl _repository;

  HomeProductBloc(this._repository) : super(HomeBestProductInitialState()) {
    on<BestProductsEvent>(_fetchBestProducts);
    on<AddFavEvent>(_addFavourite);
    on<RemoveFavEvent>(_removeFavourite);
  }

  Future<void> _fetchBestProducts(BestProductsEvent event, Emitter emit) async {
    emit(HomeBestProductLoadingState());

    final result = await _repository
        .fetchBestProducts(PaginationModel(page: 1, perPage: 4));
    if (result is SuccessState) {
      emit(HomeBestProductSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(HomeBestProductErrorState(result.failure));
    }
  }

  Future<void> _addFavourite(AddFavEvent event, Emitter emit) async {
    emit(FavouriteLoadingState());

    final result = await _repository.addProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavouriteSuccessState(isFavourite: result.value,productId: event.id));
    } else if (result is ErrorState) {
      emit(FavouriteErrorState(result.failure));
    }
  }

  Future<void> _removeFavourite(RemoveFavEvent event, Emitter emit) async {
    emit(FavouriteLoadingState());

    final result =
    await _repository.removeProductFavourite(productId: event.id);
    if (result is SuccessState) {
      emit(FavouriteSuccessState(isFavourite: result.value,productId: event.id));
    } else if (result is ErrorState) {
      emit(FavouriteErrorState(result.failure));
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE HomeProductBloc =====");
    return super.close();
  }
}