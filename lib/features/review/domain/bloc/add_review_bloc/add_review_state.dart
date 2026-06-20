part of 'add_review_bloc.dart';

abstract class AddReviewState extends Equatable {
  const AddReviewState();
  @override
  List<Object?> get props => [];
}

class WriteInitialState extends AddReviewState {}

class WriteLoadingState extends AddReviewState {}

class WriteSuccessState extends AddReviewState {
  final String productId;

  const WriteSuccessState({required this.productId});
}

class WriteErrorState extends AddReviewState {
  final Failure? failure;
  const WriteErrorState(this.failure);
}