import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/datasources/address_remote_datasource.dart';
import 'package:jecpoapp/features/checkout/data/models/address_model.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddressRemoteDataSourceImpl _repository;

  AddressBloc(this._repository) : super(AddAddressInitialState()) {
    on<FetchAddressEvent>(_getAddress);
    on<AddAddressEvent>(_addAddress);
    on<UpdateAddressEvent>(_updateAddress);
  }

  Future<void> _getAddress(FetchAddressEvent event, Emitter emit) async {
    emit(GetAddressLoadingState());

    final result = await _repository.fetchAddress();
    if (result is SuccessState) {
      emit(GetAddressSuccessState(result.value));
    } else if (result is ErrorState) {
      emit(GetAddressErrorState(result.failure));
    }
  }

  Future<void> _addAddress(AddAddressEvent event, Emitter emit) async {
    emit(AddAddressLoadingState());

    if (!_areFieldsValid(event.model)) {
      emit(AddAddressErrorState(
          Failure(message: "Please fill in all required fields")));
      return;
    }

    final result = await _repository.addAddress(event.model);
    if (result is SuccessState) {
      emit(AddAddressSuccessState(message: result.value));
    } else if (result is ErrorState) {
      emit(AddAddressErrorState(result.failure));
    }
  }

  Future<void> _updateAddress(UpdateAddressEvent event, Emitter emit) async {
    emit(AddAddressLoadingState());

    if (!_areFieldsValid(event.model)) {
      emit(AddAddressErrorState(
          Failure(message: "Please fill in all required fields")));
      return;
    }

    final result = await _repository.updateAddress(event.model);
    if (result is SuccessState) {
      emit(AddAddressSuccessState(message: result.value));
    } else if (result is ErrorState) {
      emit(AddAddressErrorState(result.failure));
    }
  }

  bool _areFieldsValid(AddressModel formState) {
    return formState.fullname?.isNotEmpty == true &&
        formState.phone?.isNotEmpty == true &&
        formState.country?.isNotEmpty == true &&
        formState.region?.isNotEmpty == true &&
        formState.city?.isNotEmpty == true &&
        formState.postcode?.isNotEmpty == true &&
        formState.address?.isNotEmpty == true &&
        formState.label?.isNotEmpty == true &&
        formState.isDefault == true;
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE AddressBloc =====");
    return super.close();
  }
}
