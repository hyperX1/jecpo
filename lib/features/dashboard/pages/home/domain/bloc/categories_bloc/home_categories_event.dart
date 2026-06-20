part of 'home_categories_bloc.dart';

sealed class HomeCategoriesEvent extends Equatable {
  const HomeCategoriesEvent();

  @override
  List<Object> get props => [];
}

class GetCategoriesEvent extends HomeCategoriesEvent {}
