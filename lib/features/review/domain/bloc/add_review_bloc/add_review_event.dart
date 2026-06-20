part of 'add_review_bloc.dart';

sealed class AddReviewEvent extends Equatable {
  const AddReviewEvent();

  @override
  List<Object> get props => [];
}

class WriteReviewEvent extends AddReviewEvent{
  final WriteReviewModel model;

  const WriteReviewEvent({required this.model});
}