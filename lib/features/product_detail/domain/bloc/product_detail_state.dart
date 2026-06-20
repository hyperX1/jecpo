part of 'product_detail_bloc.dart';

abstract class ProductDetailState extends Equatable {
  const ProductDetailState();
  @override
  List<Object?> get props => [];
}

class ProductDetailInitialState extends ProductDetailState {}

class ProductDetailLoadingState extends ProductDetailState {}

class FavouriteLoadingState extends ProductDetailState {}

class AddCartLoadingState extends ProductDetailState {}

class FavouriteSuccessState extends ProductDetailState {
  final bool isFavourite;

  const FavouriteSuccessState({required this.isFavourite});
}

class AddCartSuccessState extends ProductDetailState {
  final String message;

  const AddCartSuccessState({required this.message});
}

class ProductDetailSuccessState extends ProductDetailState {
  final ProductDetailModel productDetail;
  const ProductDetailSuccessState(this.productDetail);
}

class ProductDetailErrorState extends ProductDetailState {
  final Failure? failure;
  const ProductDetailErrorState(this.failure);
}

class FavouriteErrorState extends ProductDetailState {
  final Failure? failure;
  const FavouriteErrorState(this.failure);
}

class AddCartErrorState extends ProductDetailState {
  final Failure? failure;
  const AddCartErrorState(this.failure);
}
