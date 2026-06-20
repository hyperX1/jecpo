part of 'profile_bloc.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();
  @override
  List<Object?> get props => [];
}

class UserInitialState extends ProfileState {}

class UserLoadingState extends ProfileState {}

class UpdatePushLoadingState extends ProfileState {}
class MyOrderDetailsLoadingState extends ProfileState {}

class UserDetailSuccessState extends ProfileState {
  final UserModel userModel;
  const UserDetailSuccessState({required this.userModel});
}

class UpdatePushSuccessState extends ProfileState {
  final UserModel userModel;
  const UpdatePushSuccessState({required this.userModel});
}

class MyOrderDetailsSuccessState extends ProfileState {
  final int pendingOrders;
  final int deliveredOrders;

  const MyOrderDetailsSuccessState({required this.pendingOrders, required this.deliveredOrders});
}

class UserErrorState extends ProfileState {
  final Failure? failure;
  const UserErrorState(this.failure);
}

class UpdatePushErrorState extends ProfileState {
  final Failure? failure;
  const UpdatePushErrorState(this.failure);
}

class MyOrderDetailsErrorState extends ProfileState {
  final Failure? failure;
  const MyOrderDetailsErrorState(this.failure);
}
