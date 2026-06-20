import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';

abstract class ChangePassEvent extends AuthEvent {}

class ChangePasswordPhoneAddedEvent extends ChangePassEvent {
  final String currentPassword;
  final String password;
  final String confirmPassword;

  ChangePasswordPhoneAddedEvent({
    required this.confirmPassword,
    required this.currentPassword,
    required this.password,
  });

  @override
  List<Object?> get props => [currentPassword, password, confirmPassword];
}
