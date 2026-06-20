import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/datasources/home_remote_datasource.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/banner_model.dart';

part 'banner_event.dart';
part 'banner_state.dart';


class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final HomeRemoteDataSourceImpl _repository;

  BannerBloc(this._repository) : super(BannerInitialState()) {
    on<GetBannersEvent>(_fetchCategories);
  }

  Future<void> _fetchCategories(GetBannersEvent event, Emitter emit) async {
    emit(BannerLoadingState());

    final result = await _repository.fetchBanners();
    if (result is SuccessState) {
      emit(BannerSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(BannerErrorState(result.failure));
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE BannersBloc =====");
    return super.close();
  }
}
