import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/data/datasources/static_remote_data_sources.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/static_pages/data/models/faqs_model.dart';

part 'static_event.dart';
part 'static_state.dart';

class StaticBloc extends Bloc<StaticEvent, StaticState> {
  final StaticRemoteDataSourcesImpl _repository;

  StaticBloc(this._repository) : super(StaticInitialState()) {
    on<TermsAndConditionsEvent>(_getTermsAndConditions);
    on<RefundPolicyEvent>(_getRefundPolicy);
    on<PrivacyAndPolicyEvent>(_getPrivacyPolicy);
    on<FaqsEvent>(_getFaqs);
  }

  Future<void> _getTermsAndConditions(
      TermsAndConditionsEvent event, Emitter emit) async {
    emit(StaticLoadingState());

    final result = await _repository.fetchTermsAndConditions();
    if (result is SuccessState) {
      emit(StaticSuccessState(message: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message != null) {
        emit(StaticErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(StaticErrorState(result.failure));
      }
    }
  }

  Future<void> _getRefundPolicy(RefundPolicyEvent event, Emitter emit) async {
    emit(StaticLoadingState());

    final result = await _repository.fetchRefundPolicy();
    if (result is SuccessState) {
      emit(StaticSuccessState(message: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message != null) {
        emit(StaticErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(StaticErrorState(result.failure));
      }
    }
  }

  Future<void> _getPrivacyPolicy(
      PrivacyAndPolicyEvent event, Emitter emit) async {
    emit(StaticLoadingState());

    final result = await _repository.fetchPrivacyAndPolicy();
    if (result is SuccessState) {
      emit(StaticSuccessState(message: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message != null) {
        emit(StaticErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(StaticErrorState(result.failure));
      }
    }
  }

  Future<void> _getFaqs(
      FaqsEvent event, Emitter emit) async {
    emit(StaticLoadingState());

    final result = await _repository.fetchFaqs();
    if (result is SuccessState) {
      emit(FaqsSuccessState(faqsList: result.value));
    } else if (result is ErrorState) {
      if (result.failure?.message == null) {
        emit(StaticErrorState(Failure(message: 'Something went wrong')));
      } else {
        emit(StaticErrorState(result.failure));
      }
    }
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE StaticPagesBloc =====");
    return super.close();
  }
}
