part of 'favourite_bloc.dart';

abstract class FavouriteState extends Equatable {
  const FavouriteState();
  @override
  List<Object?> get props => [];
}

class FavouriteProductInitialState extends FavouriteState {}

class FavouriteProductLoadingState extends FavouriteState {}

class FavouriteProductSuccessState extends FavouriteState {}

class FavouriteProductErrorState extends FavouriteState {
  final Failure? failure;
  const FavouriteProductErrorState(this.failure);
}

class RemoveLoadingState extends FavouriteState {}

class RemoveSuccessState extends FavouriteState {}

class RemoveErrorState extends FavouriteState {
  final Failure? failure;
  const RemoveErrorState(this.failure);
}
