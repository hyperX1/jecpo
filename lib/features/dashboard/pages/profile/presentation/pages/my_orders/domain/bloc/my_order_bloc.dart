import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/datasources/my_order_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/models/detail_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/data/models/my_order_model.dart';

part 'my_order_event.dart';
part 'my_order_state.dart';

class MyOrderBloc extends Bloc<MyOrderEvent, MyOrderState> {
  final MyOrderRemoteDataSourceImpl _repository;

  MyOrderBloc(this._repository) : super(MyOrderInitialState()) {
    on<FetchPendingOrdersEvent>(_fetchPendingOrders);
    on<FetchDeliveredOrdersEvent>(_fetchDeliveredOrders);
    on<GetOrderDetailsEvent>(_getOrderDetails);
  }

  Future<void> _fetchPendingOrders(
      FetchPendingOrdersEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderLoadingState());

    final result = await _repository.getMyOrders(page: event.page, status: event.status);
    if (result is SuccessState) {
      final myOrderList = (result.value['order_list'] as List)
          .map((e) => MyOrderModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(myOrderList);
      } else {
        event.pagingController.appendPage(myOrderList, currentPage + 1);
      }
      emit(MyOrderSuccessState());
    }
    else if (result is ErrorState) {
      emit(MyOrderErrorState(result.failure));
    }
  }

  Future<void> _fetchDeliveredOrders(
      FetchDeliveredOrdersEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderLoadingState());

    final result = await _repository.getMyOrders(page: event.page, status: event.status);
    if (result is SuccessState) {
      final myOrderList = (result.value['order_list'] as List)
          .map((e) => MyOrderModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(myOrderList);
      } else {
        event.pagingController.appendPage(myOrderList, currentPage + 1);
      }
      emit(MyOrderSuccessState());
    } else if (result is ErrorState) {
      emit(MyOrderErrorState(result.failure));
    }
  }

  Future<void> _getOrderDetails(
      GetOrderDetailsEvent event, Emitter<MyOrderState> emit) async {
    emit(DetailsLoadingState());

    final result = await _repository.getOrderDetails(orderId: event.orderId);
    if (result is SuccessState) {
      emit(DetailsSuccessState(model: result.value));
    } else if (result is ErrorState) {
      emit(DetailsErrorState(result.failure));
    }
  }


}