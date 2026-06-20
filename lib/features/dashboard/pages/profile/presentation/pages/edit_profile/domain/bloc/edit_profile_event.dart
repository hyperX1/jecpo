part of 'edit_profile_bloc.dart';

sealed class EditProfileEvent extends Equatable {
  const EditProfileEvent();

  @override
  List<Object> get props => [];
}

class UserDetailsEvent extends EditProfileEvent {}

class SaveChangesEvent extends EditProfileEvent {
  final UserModel userModel;

  const SaveChangesEvent({required this.userModel});
}