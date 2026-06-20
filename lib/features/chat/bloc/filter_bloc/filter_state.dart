part of 'filter_bloc.dart';

abstract class FilterState extends Equatable {
  const FilterState();
  @override
  List<Object?> get props => [];
}

class UserDetailInitialState extends FilterState {}

class UserDetailLoadingState extends FilterState {}

class SaveLoadingState extends FilterState {}

class UserDetailSuccessState extends FilterState {
  final UserModel userModel;
  const UserDetailSuccessState({required this.userModel});
}

class SaveSuccessState extends FilterState {
  final UserModel userModel;
  const SaveSuccessState({required this.userModel});
}

class UserDetailErrorState extends FilterState {
  final Failure? failure;
  const UserDetailErrorState(this.failure);
}

class SaveErrorState extends FilterState {
  final Failure? failure;
  const SaveErrorState(this.failure);
}
