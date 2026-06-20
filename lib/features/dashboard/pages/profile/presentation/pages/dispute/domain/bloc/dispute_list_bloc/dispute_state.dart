part of 'dispute_bloc.dart';

abstract class DisputeState extends Equatable {
  const DisputeState();
  @override
  List<Object?> get props => [];
}

class DisputeInitialState extends DisputeState {}

class DisputeLoadingState extends DisputeState {}

class DisputeSuccessState extends DisputeState {}

class DisputeErrorState extends DisputeState {
  final Failure? failure;
  const DisputeErrorState(this.failure);
}