part of 'edit_profile_bloc.dart';

abstract class EditProfileState extends Equatable {
  const EditProfileState();
  @override
  List<Object?> get props => [];
}

class UserDetailInitialState extends EditProfileState {}

class UserDetailLoadingState extends EditProfileState {}

class SaveLoadingState extends EditProfileState {}

class UserDetailSuccessState extends EditProfileState {
  final UserModel userModel;
  const UserDetailSuccessState({required this.userModel});
}

class SaveSuccessState extends EditProfileState {}

class UserDetailErrorState extends EditProfileState {
  final Failure? failure;
  const UserDetailErrorState(this.failure);
}

class SaveErrorState extends EditProfileState {
  final Failure? failure;
  const SaveErrorState(this.failure);
}