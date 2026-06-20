part of 'favourite_bloc.dart';

sealed class FavouriteEvent extends Equatable {
  const FavouriteEvent();

  @override
  List<Object> get props => [];
}

class FetchProductsEvent extends FavouriteEvent {
  final int page;
  final PagingController<int, BestProductModel> pagingController;

  const FetchProductsEvent({required this.page, required this.pagingController});
}

class RemoveFavourite extends FavouriteEvent {
  final int id;

  const RemoveFavourite({required this.id});
}