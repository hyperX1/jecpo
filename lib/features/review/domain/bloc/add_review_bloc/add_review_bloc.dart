import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/datasources/review_remote_data_source.dart';
import 'package:jecpoapp/features/review/data/models/write_review_model.dart';

part 'add_review_event.dart';
part 'add_review_state.dart';

class AddReviewBloc extends Bloc<AddReviewEvent, AddReviewState> {
  final ReviewRemoteDataSourceImpl _repository;

  AddReviewBloc(this._repository) : super(WriteInitialState()) {
    on<WriteReviewEvent>(_writeReview);
  }

  Future<void> _writeReview(
      WriteReviewEvent event, Emitter<AddReviewState> emit) async {
    emit(WriteLoadingState());
    if (event.model.review!.isEmpty) {
      emit(WriteErrorState(Failure(message: 'Please Enter Review')));
    } else if (event.model.images!.isEmpty) {
      emit(WriteErrorState(Failure(message: 'Please Add Images or Videos')));
    } else {
      final result = await _repository.addReview(model: event.model);
      if (result is SuccessState) {
        emit(WriteSuccessState(productId: result.value));
      } else if (result is ErrorState) {
        emit(WriteErrorState(result.failure));
      }
    }
  }
}
