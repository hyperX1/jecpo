import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/courier/data/datasources/courier_remote_datasource.dart';
import 'package:jecpoapp/features/courier/data/models/courier_model.dart';
import 'package:jecpoapp/features/courier/data/models/place_order_model.dart';

part 'courier_event.dart';
part 'courier_state.dart';

class CourierBloc extends Bloc<CourierEvent, CourierState> {
  final CourierRemoteDatasourceImpl _repository;

  CourierBloc(this._repository) : super(CourierInitialState()) {
    on<FetchCourierServicesEvent>(_fetchCourierServices);
    on<PlaceOrderEvent>(_placeOrder);
  }

  Future<void> _fetchCourierServices(
      FetchCourierServicesEvent event, Emitter<CourierState> emit) async {
    emit(CourierLoadingState());

    final result = await _repository.fetchCourierServices(
        page: event.page, query: event.query);
    if (result is SuccessState) {
      final courierList = (result.value['courier_list'] as List)
          .map((e) => CourierModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(courierList);
      } else {
        event.pagingController.appendPage(courierList, currentPage + 1);
      }
      emit(CourierSuccessState());
    } else if (result is ErrorState) {
      emit(CourierErrorState(result.failure));
    }
  }

  Future<void> _placeOrder(
      PlaceOrderEvent event, Emitter<CourierState> emit) async {
    emit(PlaceOrderLoadingState());

    final result = await _repository.placeOrder(placeOrderModel: event.model);
    if (result is SuccessState) {
      emit(PlaceOrderSuccessState(data: result.value));
    } else if (result is ErrorState) {
      emit(PlaceOrderErrorState(result.failure));
    }
  }
}
