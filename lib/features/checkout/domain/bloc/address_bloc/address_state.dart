part of 'address_bloc.dart';

abstract class AddressState extends Equatable {
  const AddressState();
  @override
  List<Object?> get props => [];
}

class AddAddressInitialState extends AddressState {}

class AddAddressLoadingState extends AddressState {}

class GetAddressLoadingState extends AddressState {}

class AddAddressSuccessState extends AddressState {
  final String message;
  const AddAddressSuccessState({required this.message});
}

class GetAddressSuccessState extends AddressState {
  final List<AddressModel> addressList;
  const GetAddressSuccessState(this.addressList);
}

class AddAddressErrorState extends AddressState {
  final Failure? failure;
  const AddAddressErrorState(this.failure);
}

class GetAddressErrorState extends AddressState {
  final Failure? failure;
  const GetAddressErrorState(this.failure);
}
