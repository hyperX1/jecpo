part of 'filter_bloc.dart';

sealed class FilterEvent extends Equatable {
  const FilterEvent();

  @override
  List<Object> get props => [];
}

class UserDetailsEvent extends FilterEvent {}

class SaveChangesEvent extends FilterEvent {
  final UserModel userModel;

  const SaveChangesEvent({required this.userModel});
}