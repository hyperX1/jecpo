part of 'search_bloc.dart';
abstract class SearchState extends Equatable {
  const SearchState();
  @override
  List<Object?> get props => [];
}

class AllProductInitialState extends SearchState {}

class AllProductLoadingState extends SearchState {}

class AllProductSuccessState extends SearchState {}

class AllProductErrorState extends SearchState {
  final Failure? failure;
  const AllProductErrorState(this.failure);
}

class FavLoadingState extends SearchState {}

class FavSuccessState extends SearchState {
  final bool isFavourite;

  const FavSuccessState({required this.isFavourite});
}

class FavErrorState extends SearchState {
  final Failure? failure;
  const FavErrorState(this.failure);
}