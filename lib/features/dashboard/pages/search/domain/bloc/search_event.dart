part of 'search_bloc.dart';

sealed class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class FetchProductsEvent extends SearchEvent {
  final int page;
  final String? query;
  final PagingController<int, BestProductModel> pagingController;

  const FetchProductsEvent({required this.page, required this.pagingController,this.query});
}

class AddFavourite extends SearchEvent {
  final int id;

  const AddFavourite({required this.id});
}

class RemoveFavourite extends SearchEvent {
  final int id;

  const RemoveFavourite({required this.id});
}

