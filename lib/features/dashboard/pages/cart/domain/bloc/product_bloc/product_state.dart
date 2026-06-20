part of 'product_bloc.dart';

abstract class ProductState extends Equatable {
  const ProductState();
  @override
  List<Object?> get props => [];
}

class ProductInitialState extends ProductState {}

class ProductLoadingState extends ProductState {}

class FavouriteLoadingState extends ProductState {}

class FavouriteSuccessState extends ProductState {
  final bool isFavourite;

  const FavouriteSuccessState({required this.isFavourite});
}

class FavouriteErrorState extends ProductState {
  final Failure? failure;
  const FavouriteErrorState(this.failure);
}

class ProductSuccessState extends ProductState {}

class ProductErrorState extends ProductState {
  final Failure? failure;
  const ProductErrorState(this.failure);
}


