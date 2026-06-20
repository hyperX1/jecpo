part of 'dispute_product_bloc.dart';

sealed class DisputeProductEvent extends Equatable {
  const DisputeProductEvent();

  @override
  List<Object> get props => [];
}

class AddDisputeEvent extends DisputeProductEvent{
  final DisputeProductModel model;

  const AddDisputeEvent({required this.model});
}