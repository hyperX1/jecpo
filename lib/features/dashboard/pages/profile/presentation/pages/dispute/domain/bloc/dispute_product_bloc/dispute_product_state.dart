part of 'dispute_product_bloc.dart';

abstract class DisputeProductState extends Equatable {
  const DisputeProductState();
  @override
  List<Object?> get props => [];
}

class AddDisputeInitialState extends DisputeProductState {}

class AddDisputeLoadingState extends DisputeProductState {}

class AddDisputeSuccessState extends DisputeProductState {}

class AddDisputeErrorState extends DisputeProductState {
  final Failure? failure;
  const AddDisputeErrorState(this.failure);
}