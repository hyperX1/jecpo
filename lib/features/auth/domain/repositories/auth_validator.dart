// import 'package:waterbery/common/error_messages/error_messages.dart';
// import 'package:waterbery/presentation/auth/view_model/bloc/forgot_password/forgot_password_events.dart';
// import 'package:waterbery/presentation/auth/view_model/bloc/login/login_events.dart';
// import 'package:waterbery/presentation/auth/view_model/bloc/signup/signup_events.dart';
// import 'package:waterbery/service/remote/credentials_validator.dart';
//
// class AuthValidator {
//   CredentialsValidator validator = CredentialsValidator();
//
//   bool loginCredentialsValid(LoginButtonPressEvent event) {
//     if (event.email.isEmpty) {
//       ErrorMessages.display("Please enter email address");
//       return false;
//     }
//     // else if (event.phone.length < 10) {
//     //   ErrorMessages.display("Please enter complete phone number");
//     //   return false;
//     // }
//     else if (event.password.isEmpty) {
//       ErrorMessages.display("Please enter the correct password");
//       return false;
//     } else if (!validator.validateEmail(event.email)) {
//       ErrorMessages.display("Please enter a valid email address");
//       return false;
//     }
//     // else if (event.countryCode.isEmpty) {
//     //   ErrorMessages.display("Please enter country code");
//     //   return false;
//     // }
//     else if (!validator.validatePassword(event.password)) {
//       ErrorMessages.display("Password Must Contain 8 Characters");
//       return false;
//     }
//     return true;
//   }
//
//   bool signUpCredentialsValid(CreateAccountEvent event) {
//     if (event.firstName.length > 15) {
//       ErrorMessages.display("First Name Can't be this long");
//       return false;
//     } else if (event.lastName.length > 15) {
//       ErrorMessages.display("Last Name Can't be this long");
//       return false;
//     } else if (event.firstName.isEmpty) {
//       ErrorMessages.display("Please Enter First Name");
//       return false;
//     } else if (event.lastName.isEmpty) {
//       ErrorMessages.display("Please Enter Last Name");
//       return false;
//     } else if (event.email.isEmpty) {
//       ErrorMessages.display("Please Enter Valid Email");
//       return false;
//     } else if (event.gender.isEmpty) {
//       ErrorMessages.display("Please Enter Gender");
//       return false;
//     } else if (event.password.isEmpty) {
//       ErrorMessages.display("Please Enter 8 Characters password");
//       return false;
//     } else if (event.confirmPassword.isEmpty) {
//       ErrorMessages.display("Please Re-enter 8 Characters password");
//       return false;
//     } else if (event.phone.isEmpty) {
//       ErrorMessages.display("Please Enter Phone Number");
//       return false;
//     } else if (event.countryCode!.isEmpty) {
//       ErrorMessages.display("Please Enter Country Code");
//       return false;
//     } else if (!validator.validateEmail(event.email)) {
//       ErrorMessages.display("Email Enter is Invalid");
//       return false;
//     } else if (!validator.validatePassword(event.password)) {
//       ErrorMessages.display("Password Must Contain 8 Characters");
//       return false;
//     } else if (event.password != event.confirmPassword) {
//       ErrorMessages.display("Password must be the same");
//       return false;
//     }
//     return true;
//   }
//
//   bool forgotPasswordPhoneValid(String email) {
//     if (email.isEmpty) {
//       ErrorMessages.display("Please enter your email");
//       return false;
//     }
//     return true;
//   }
//
//   bool resetPasswordFieldsValid(ResetPasswordApiEvent event) {
//     if (event.password.isEmpty) {
//       ErrorMessages.display("Please enter password");
//       return false;
//     } else if (!validator.validatePassword(event.password)) {
//       ErrorMessages.display("Password must be 8 characters long");
//       return false;
//     }
//     // else if (event.confirmPassword.isEmpty) {
//     //   ErrorMessages.display(lcGlobal.reEnterYourPasswordForConfirmation);
//     //   return false;
//     // } else if (event.password != event.confirmPassword) {
//     //   ErrorMessages.display(lcGlobal.passwordAndConfirmPasswordMustBeSame);
//     //   return false;
//     // }
//     return true;
//   }
// }
