import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/datasources/home_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/categories_model.dart';

part 'home_categories_event.dart';
part 'home_categories_state.dart';

class HomeCategoriesBloc extends Bloc<HomeCategoriesEvent, HomeCategoriesState> {
  final HomeRemoteDataSourceImpl _repository;

  HomeCategoriesBloc(this._repository) : super(HomeInitialState()) {
    on<GetCategoriesEvent>(_fetchCategories);
  }

  Future<void> _fetchCategories(HomeCategoriesEvent event, Emitter emit) async {
    emit(HomeLoadingState());

    final result = await _repository
        .fetchCategories(PaginationModel(page: 1, perPage: 100));
    if (result is SuccessState) {
      emit(HomeSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(HomeErrorState(result.failure));
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE HomeCategoriesBloc =====");
    return super.close();
  }
}
