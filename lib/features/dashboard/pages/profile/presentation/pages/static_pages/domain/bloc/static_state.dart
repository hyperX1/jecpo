part of 'static_bloc.dart';

abstract class StaticState extends Equatable {
  const StaticState();
  @override
  List<Object?> get props => [];
}

class StaticInitialState extends StaticState {}

class StaticLoadingState extends StaticState {}

class StaticSuccessState extends StaticState {
  final String message;

  const StaticSuccessState({required this.message});
}

class FaqsSuccessState extends StaticState {
  final List<FaqsModel> faqsList;

  const FaqsSuccessState({required this.faqsList});
}

class StaticErrorState extends StaticState {
  final Failure? failure;
  const StaticErrorState(this.failure);
}
