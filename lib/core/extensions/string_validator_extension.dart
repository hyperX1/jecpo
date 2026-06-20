import 'package:jecpoapp/core/utils/regex_validator.dart';

extension StringValidatorExtension on String {
  bool get isEmailValid => RegexValidator.email.hasMatch(this);
  bool get isPasswordValid => RegexValidator.password.hasMatch(this);
  bool get isPhoneValid => RegexValidator.phone.hasMatch(this);
  String get firstWord => split(' ').first;
  String get capitalizeFirstWord {
    if (isEmpty) return this;
    final words = split(' ');
    words[0] = words[0].capitalize();
    return words.join(' ');
  }
}

extension CapitalizeExtension on String {
  String capitalize() {
    if (isEmpty) {
      return this;
    }
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
