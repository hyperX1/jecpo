part of 'product_bloc.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class FetchProductEvent extends ProductEvent {
  final int page;
  final PagingController<int, BestProductModel> pagingController;

  const FetchProductEvent({required this.page, required this.pagingController});
}

class AddProductFavourite extends ProductEvent {
  final int id;

  const AddProductFavourite({required this.id});
}

class RemoveProductFavourite extends ProductEvent {
  final int id;

  const RemoveProductFavourite({required this.id});
}