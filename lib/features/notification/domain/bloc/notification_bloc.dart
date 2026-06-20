import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/notification/data/datasources/notification_remote_data_source.dart';
import 'package:jecpoapp/features/notification/data/models/notification_model.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRemoteDatasourceImpl _repository;

  NotificationBloc(this._repository) : super(NotificationInitialState()) {
    on<FetchNotificationsEvent>(_fetchNotifications);
    on<MarkAllReadEvent>(_markAsAllRead);
  }

  Future<void> _fetchNotifications(
      FetchNotificationsEvent event, Emitter<NotificationState> emit) async {
    emit(NotificationLoadingState());

    final result = await _repository.fetchNotification(
        page: event.page);
    if (result is SuccessState) {
      final courierList = (result.value['notification_list'] as List)
          .map((e) => NotificationModel.fromJson(e))
          .toList();

      final totalPages = result.value['total_pages'];
      final currentPage = result.value['page'];

      final isLastPage = currentPage >= totalPages;

      if (isLastPage) {
        event.pagingController.appendLastPage(courierList);
      } else {
        event.pagingController.appendPage(courierList, currentPage + 1);
      }
      emit(NotificationSuccessState());
    } else if (result is ErrorState) {
      emit(NotificationErrorState(result.failure));
    }
  }

  Future<void> _markAsAllRead(
      MarkAllReadEvent event, Emitter<NotificationState> emit) async {
    emit(MarkAllReadLoadingState());

    final result = await _repository.markAllRead();
    if (result is SuccessState) {
      emit(MarkAllReadSuccessState(message: result.value));
    } else if (result is ErrorState) {
      emit(NotificationErrorState(result.failure));
    }
  }

}