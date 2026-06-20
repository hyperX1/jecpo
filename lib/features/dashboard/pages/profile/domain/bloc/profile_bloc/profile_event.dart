part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class UserDetailsEvent extends ProfileEvent {}
class MyOrdersCountEvent extends ProfileEvent {}
class UpdatePushNotificationEvent extends ProfileEvent {
  final int status;

  const UpdatePushNotificationEvent({required this.status});
}