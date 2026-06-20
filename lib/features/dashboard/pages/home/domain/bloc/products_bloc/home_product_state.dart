part of 'home_product_bloc.dart';

abstract class HomeProductState extends Equatable {
  const HomeProductState();
  @override
  List<Object?> get props => [];
}

class HomeBestProductInitialState extends HomeProductState {}

class HomeBestProductLoadingState extends HomeProductState {}

class HomeBestProductSuccessState extends HomeProductState {
  final ProductModel products;
  const HomeBestProductSuccessState(this.products);
}

class HomeBestProductErrorState extends HomeProductState {
  final Failure? failure;
  const HomeBestProductErrorState(this.failure);
}

class FavouriteLoadingState extends HomeProductState {}

class FavouriteSuccessState extends HomeProductState {
  final bool isFavourite;
  final int productId;

  const FavouriteSuccessState({required this.isFavourite, required this.productId});
}

class FavouriteErrorState extends HomeProductState {
  final Failure? failure;
  const FavouriteErrorState(this.failure);
}
