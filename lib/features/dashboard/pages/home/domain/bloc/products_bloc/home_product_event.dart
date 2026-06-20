part of 'home_product_bloc.dart';

sealed class HomeProductEvent extends Equatable {
  const HomeProductEvent();

  @override
  List<Object> get props => [];
}

class BestProductsEvent extends HomeProductEvent {}
class FeaturedProductsEvent extends HomeProductEvent {}
class SpecialProductsEvent extends HomeProductEvent {}
class AddFavEvent extends HomeProductEvent{
  final int id;

  const AddFavEvent({required this.id});

}
class RemoveFavEvent extends HomeProductEvent{
  final int id;

  const RemoveFavEvent({required this.id});
}