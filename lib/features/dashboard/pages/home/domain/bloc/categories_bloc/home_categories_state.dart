part of 'home_categories_bloc.dart';

abstract class HomeCategoriesState extends Equatable {
  const HomeCategoriesState();
  @override
  List<Object?> get props => [];
}

class HomeInitialState extends HomeCategoriesState {}

class HomeLoadingState extends HomeCategoriesState {}

class HomeSuccessState extends HomeCategoriesState {
  final List<Categories> categories;
  const HomeSuccessState(this.categories);
}

class HomeErrorState extends HomeCategoriesState {
  final Failure? failure;
  const HomeErrorState(this.failure);
}
