part of 'notification_bloc.dart';

sealed class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class FetchNotificationsEvent extends NotificationEvent {
  final int page;
  final PagingController<int, NotificationModel> pagingController;

  const FetchNotificationsEvent({required this.page, required this.pagingController});
}

class MarkAllReadEvent extends NotificationEvent{}