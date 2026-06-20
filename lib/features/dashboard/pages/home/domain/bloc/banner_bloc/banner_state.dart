part of 'banner_bloc.dart';

abstract class BannerState extends Equatable {
  const BannerState();
  @override
  List<Object?> get props => [];
}

class BannerInitialState extends BannerState {}

class BannerLoadingState extends BannerState {}

class BannerSuccessState extends BannerState {
  final List<BannerModel> bannersList;
  const BannerSuccessState(this.bannersList);
}

class BannerErrorState extends BannerState {
  final Failure? failure;
  const BannerErrorState(this.failure);
}