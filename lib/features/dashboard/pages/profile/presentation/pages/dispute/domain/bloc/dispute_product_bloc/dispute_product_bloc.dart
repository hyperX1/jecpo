import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/datasources/dispute_remote_data_source.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/dispute_product_model.dart';

part 'dispute_product_event.dart';
part 'dispute_product_state.dart';

class DisputeProductBloc extends Bloc<DisputeProductEvent, DisputeProductState> {
  final DisputeRemoteDataSourceImpl _repository;

  DisputeProductBloc(this._repository) : super(AddDisputeInitialState()) {
    on<AddDisputeEvent>(_addDispute);
  }

  Future<void> _addDispute(
      AddDisputeEvent event, Emitter<DisputeProductState> emit) async {
    emit(AddDisputeLoadingState());
    if(event.model.reason!.isEmpty){
      emit(AddDisputeErrorState(Failure(message: 'Please Enter Reason')));
    }else if(event.model.description!.isEmpty){
      emit(AddDisputeErrorState(Failure(message: 'Please Enter Description')));
    }else if(event.model.images!.isEmpty){
      emit(AddDisputeErrorState(Failure(message: 'Please Add Images or Videos')));
    }else{
      final result = await _repository.addDisputedProduct(model: event.model);
      if (result is SuccessState) {
        emit(AddDisputeSuccessState());
      }
      else if (result is ErrorState) {
        emit(AddDisputeErrorState(result.failure));
      }
    }
  }
}