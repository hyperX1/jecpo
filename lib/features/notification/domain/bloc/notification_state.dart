part of 'notification_bloc.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();
  @override
  List<Object?> get props => [];
}

class NotificationInitialState extends NotificationState {}

class NotificationLoadingState extends NotificationState {}
class MarkAllReadLoadingState extends NotificationState {}

class NotificationSuccessState extends NotificationState {}
class MarkAllReadSuccessState extends NotificationState {
  final String message;

  const MarkAllReadSuccessState({required this.message});
}

class NotificationErrorState extends NotificationState {
  final Failure? failure;
  const NotificationErrorState(this.failure);
}

class MarkAllReadErrorState extends NotificationState {
  final Failure? failure;
  const MarkAllReadErrorState(this.failure);
}