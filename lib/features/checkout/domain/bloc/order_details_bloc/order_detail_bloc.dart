import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/datasources/order_detail_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/data/models/order_detail_model.dart';

part 'order_detail_event.dart';
part 'order_detail_state.dart';

class OrderDetailBloc extends Bloc<OrderDetailEvent, OrderDetailState> {
  final OrderDetailRemoteDataSourceImpl _repository;

  OrderDetailBloc(this._repository) : super(OrderDetailInitialState()) {
    on<FetchOrderDetailsEvent>(_fetchOrderDetails);
  }

  Future<void> _fetchOrderDetails(FetchOrderDetailsEvent event, Emitter emit) async {
    emit(OrderDetailLoadingState());

    final result = await _repository.fetchOrderDetails();
    if (result is SuccessState) {
      emit(OrderDetailSuccessState(orderDetails: result.value));
    } else if (result is ErrorState) {
      emit(OrderDetailErrorState(result.failure));
    }
  }
}