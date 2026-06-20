import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/datasources/dispute_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/dispute_model.dart';

part 'dispute_event.dart';
part 'dispute_state.dart';

class DisputeBloc extends Bloc<DisputeEvent, DisputeState> {
  final DisputeRemoteDataSourceImpl _repository;

  DisputeBloc(this._repository) : super(DisputeInitialState()) {
    on<FetchDisputedActiveProductsEvent>(_fetchActiveDisputedProducts);
    on<FetchDisputedClosedProductsEvent>(_fetchClosedDisputedProducts);
  }

  Future<void> _fetchActiveDisputedProducts(
      FetchDisputedActiveProductsEvent event, Emitter<DisputeState> emit) async {
    emit(DisputeLoadingState());

    final result = await _repository.getDisputedProducts(page: event.page, search: event.search);
    if (result is SuccessState) {
      final productList = (result.value['product_list'] as List)
          .map((e) => DisputeModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(productList);
      } else {
        event.pagingController.appendPage(productList, currentPage + 1);
      }
      emit(DisputeSuccessState());
    }
    else if (result is ErrorState) {
      emit(DisputeErrorState(result.failure));
    }
  }

  Future<void> _fetchClosedDisputedProducts(
      FetchDisputedClosedProductsEvent event, Emitter<DisputeState> emit) async {
    emit(DisputeLoadingState());

    final result = await _repository.getDisputedProducts(page: event.page, search: event.search);
    if (result is SuccessState) {
      final productList = (result.value['product_list'] as List)
          .map((e) => DisputeModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(productList);
      } else {
        event.pagingController.appendPage(productList, currentPage + 1);
      }
      emit(DisputeSuccessState());
    } else if (result is ErrorState) {
      emit(DisputeErrorState(result.failure));
    }
  }
}