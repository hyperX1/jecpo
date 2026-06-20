

import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class ChangePassState extends AuthState {}

class ChangePasswordLoadingState extends ChangePassState with LoaderState {
  @override
  List<Object?> get props => [];
}

class ChangePasswordErrorState extends ChangePassState {
  final String errorMessage;
  ChangePasswordErrorState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}

class ChangePasswordSuccessState extends ChangePassState {
  @override
  List<Object?> get props => [];
}
