part of 'address_bloc.dart';

sealed class AddressEvent extends Equatable {
  const AddressEvent();

  @override
  List<Object> get props => [];
}

class FetchAddressEvent extends AddressEvent {}

class AddAddressEvent extends AddressEvent {
  final AddressModel model;

  const AddAddressEvent({required this.model});
}

class UpdateAddressEvent extends AddressEvent {
  final AddressModel model;

  const UpdateAddressEvent({required this.model});
}
