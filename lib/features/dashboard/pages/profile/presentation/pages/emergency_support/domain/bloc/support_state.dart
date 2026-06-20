part of 'support_bloc.dart';

abstract class SupportState extends Equatable {
  const SupportState();
  @override
  List<Object?> get props => [];
}

class SupportInitialState extends SupportState {}

class SupportLoadingState extends SupportState {}

class SupportSuccessState extends SupportState {
  final UserModel userModel;

  const SupportSuccessState({required this.userModel});
}

class SupportErrorState extends SupportState {
  final Failure? failure;
  const SupportErrorState(this.failure);
}
