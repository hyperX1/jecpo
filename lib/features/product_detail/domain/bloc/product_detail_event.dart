part of 'product_detail_bloc.dart';

sealed class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();

  @override
  List<Object> get props => [];
}

class GetProductDetails extends ProductDetailEvent {
  final int id;

  const GetProductDetails({required this.id});
}

class AddProductFavourite extends ProductDetailEvent {
  final int id;

  const AddProductFavourite({required this.id});
}

class RemoveProductFavourite extends ProductDetailEvent {
  final int id;

  const RemoveProductFavourite({required this.id});
}

class AddProductInCart extends ProductDetailEvent {
  final int id;
  final int quantity;

  const AddProductInCart({required this.id, required this.quantity});
}
