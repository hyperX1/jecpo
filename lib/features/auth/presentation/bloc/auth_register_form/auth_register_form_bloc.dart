import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';

import '../../../../../../core/utils/logger.dart';

part 'auth_register_form_event.dart';
part 'auth_register_form_state.dart';

class AuthRegisterFormBloc extends Bloc<RegisterFormEvent, RegisterFormState> {
  AuthRegisterFormBloc() : super(const RegisterFormInitialState()) {
    on<RegisterFormEmailChangedEvent>(_emailChanged);
    on<RegisterFormPasswordChangedEvent>(_passwordChanged);
    on<RegisterFormConfirmPasswordChangedEvent>(_confirmPasswordChanged);
    on<RegisterFormFirstNameChangedEvent>(_firstnameChanged);
    on<RegisterFormLastNameChangedEvent>(_lastnameChanged);
    on<RegisterFormCountryCodeChangedEvent>(_countryCodeChanged);
    on<RegisterFormPhoneChangedEvent>(_phoneChanged);
    on<RegisterFormUserTypeChangedEvent>(_userTypeChanged);
    on<RegisterFormLocationChangedEvent>(_locationChanged);
    on<RegisterFormIsAgreeTermAndCondChangedEvent>(_isAgreeTermAndCondChanged);
  }
  Future _isAgreeTermAndCondChanged(
      RegisterFormIsAgreeTermAndCondChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: event.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: state.lastName,
            email: state.email,
            countryCode: state.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: event.isAgreeTermAndCond),
      ),
    );
  }

  Future _emailChanged(
      RegisterFormEmailChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: event.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: state.lastName,
            email: event.email,
            countryCode: state.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  Future _firstnameChanged(
      RegisterFormFirstNameChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: event.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: event.firstName,
            lastName: state.lastName,
            email: state.email,
            countryCode: state.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  Future _lastnameChanged(
      RegisterFormLastNameChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: event.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: event.lastName,
            email: state.email,
            countryCode: state.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  Future _countryCodeChanged(
      RegisterFormCountryCodeChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: event.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: state.lastName,
            email: state.email,
            countryCode: event.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  Future _phoneChanged(
      RegisterFormPhoneChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: event.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: state.lastName,
            email: state.email,
            countryCode: state.countryCode,
            phone: event.phone,
            password: state.password,
            confirmPassword: state.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  Future _userTypeChanged(
      RegisterFormUserTypeChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: event.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
          firstName: state.firstName,
          lastName: state.lastName,
          email: state.email,
          countryCode: state.countryCode,
          phone: state.phone,
          password: state.password,
          confirmPassword: state.confirmPassword,
          userType: event.userType,
          isAgreeTermAndCond: state.isAgreeTermAndCond,
        ),
      ),
    );
  }

  Future _locationChanged(
      RegisterFormLocationChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: event.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
          firstName: state.firstName,
          lastName: state.lastName,
          email: state.email,
          countryCode: state.countryCode,
          phone: state.phone,
          password: state.password,
          confirmPassword: state.confirmPassword,
          userType: state.userType,
          isAgreeTermAndCond: state.isAgreeTermAndCond,
        ),
      ),
    );
  }

  Future _passwordChanged(
      RegisterFormPasswordChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: event.password,
        inputConfirmPassword: state.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
          firstName: state.firstName,
          lastName: state.lastName,
          email: state.email,
          countryCode: state.countryCode,
          phone: state.phone,
          password: event.password,
          confirmPassword: state.confirmPassword,
          userType: state.userType,
          isAgreeTermAndCond: state.isAgreeTermAndCond,
        ),
      ),
    );
  }

  Future _confirmPasswordChanged(
      RegisterFormConfirmPasswordChangedEvent event, Emitter emit) async {
    emit(
      RegisterFormDataState(
        location: state.location,
        firstName: state.firstName,
        lastName: state.lastName,
        inputEmail: state.email,
        countryCode: state.countryCode,
        phone: state.phone,
        inputPassword: state.password,
        inputConfirmPassword: event.confirmPassword,
        userType: state.userType,
        isAgreeTermAndCond: state.isAgreeTermAndCond,
        inputIsValid: inputValidator(
            firstName: state.firstName,
            lastName: state.lastName,
            email: state.email,
            countryCode: state.countryCode,
            phone: state.phone,
            password: state.password,
            confirmPassword: event.confirmPassword,
            userType: state.userType,
            isAgreeTermAndCond: state.isAgreeTermAndCond),
      ),
    );
  }

  bool inputValidator({
    required String email,
    required String password,
    required String confirmPassword,
    required String firstName,
    required String lastName,
    required String countryCode,
    required String phone,
    required String userType,
    required bool? isAgreeTermAndCond,
  }) {
    if (firstName.isEmpty) {
      return false;
    }
    if (lastName.isEmpty) {
      return false;
    }
    if (!email.isEmailValid) {
      return false;
    }

    if (countryCode.isEmpty) {
      return false;
    }

    if (!phone.isPhoneValid) {
      return false;
    }

    if (password.length < 6 && confirmPassword.length < 6) {
      return false;
    }

    if (!password.isPasswordValid || !confirmPassword.isPasswordValid) {
      return false;
    }

    if (password != confirmPassword) {
      return false;
    }

    // if (userType.isEmpty) {
    //   return false;
    // }

    if (!(isAgreeTermAndCond ?? false)) {
      return false;
    }

    return true;
  }

  @override
  Future<void> close() {
    logger.i("===== CLOSE AuthRegisterFormBloc =====");
    return super.close();
  }
}
