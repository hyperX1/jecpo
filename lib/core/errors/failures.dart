import 'package:jecpoapp/core/common/model/app_result_state.dart';

class ServerFailure extends Failure {
  ServerFailure({super.message});
}

class CacheFailure extends Failure {
  CacheFailure({super.message});
}

class EmptyFailure extends Failure {
  EmptyFailure({super.message});
}

class CredentialFailure extends Failure {
  @override
  String? get message => 'Credential Email';
  CredentialFailure({super.message});
}

class DuplicateEmailFailure extends Failure {
  @override
  String? get message => 'Duplicate Email';
  DuplicateEmailFailure({super.message});
}

class PasswordNotMatchFailure extends Failure {

  @override
  String? get message => 'Password does not match';
  PasswordNotMatchFailure({super.message});
}

class InvalidEmailFailure extends Failure {

  @override
  String? get message => 'Invalid Email';
  InvalidEmailFailure({super.message});
}

class InvalidPhoneFailure extends Failure {

  @override
  String? get message => 'Invalid Phone';
  InvalidPhoneFailure({super.message});
}

class InvalidPasswordFailure extends Failure {

  @override
  String? get message => 'Invalid Password';
  InvalidPasswordFailure({super.message});
}

class InvalidOtpFailure extends Failure {
  @override
  String? get message => 'Invalid OTP';
  InvalidOtpFailure({super.message});
}