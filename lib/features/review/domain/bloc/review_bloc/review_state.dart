part of 'review_bloc.dart';

abstract class ReviewState extends Equatable {
  const ReviewState();
  @override
  List<Object?> get props => [];
}

class ReviewInitialState extends ReviewState {}

class ReviewLoadingState extends ReviewState {}

class ReviewSuccessState extends ReviewState {}

class ReviewStatsSuccessState extends ReviewState {
  final ReviewModel model;

  const ReviewStatsSuccessState({required this.model});
}


class ReviewErrorState extends ReviewState {
  final Failure? failure;
  const ReviewErrorState(this.failure);
}