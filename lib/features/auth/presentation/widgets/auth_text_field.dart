import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/extensions/string_validator_extension.dart';
import 'package:jecpoapp/core/themes/text_styling.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth_login_form/auth_login_form_bloc.dart';

import '../../../../../core/themes/app_color.dart';
import '../bloc/auth_register_form/auth_register_form_bloc.dart';

class AuthTextField<T> extends StatefulWidget {
  final String label;
  final bool? isSecure;
  final List<TextInputFormatter>? inputFormat;
  final void Function(String)? onChanged;
  final String? initialValue;
  final bool showShadow;
  final double? horizontalPadding;

  const AuthTextField(
      {super.key,
      required this.label,
      required this.onChanged,
      this.isSecure,
      this.inputFormat,
      this.initialValue,
      this.showShadow = false,
      this.horizontalPadding});

  @override
  State<AuthTextField<T>> createState() => _AuthTextFieldState<T>();
}

class _AuthTextFieldState<T> extends State<AuthTextField<T>> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final formBloc = context.read<T>();
    return Padding(
      padding: EdgeInsets.symmetric(
       // horizontal: widget.horizontalPadding ?? 24.w,
        vertical: 10.h,
      ),
      child: Container(
        decoration: BoxDecoration(
            borderRadius:
                widget.showShadow ? BorderRadius.circular(18.r) : null,
            boxShadow: widget.showShadow
                ? [
                    BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 12,
                        spreadRadius: 0,
                        offset: Offset(0, 4))
                  ]
                : null),
        // borderRadius: widget.showShadow ? BorderRadius.circular(18.r) : null,
        // color: AppColors.transparent,
        // elevation: widget.showShadow ? 12.0 : 0,
        // shadowColor: widget.showShadow ? AppColors.shadowColor : AppColors.transparent,
        child: TextFormField(
          initialValue: widget.initialValue,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: widget.isSecure ?? false ? _isVisible : false,
          cursorColor: AppColors.primaryColor,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormat,
          validator: (val) {
            if (formBloc is AuthRegisterFormBloc) {
              if (widget.label == "input_user_name".tr() && val == "") {
                return "Username cannot be empty";
              } else if (widget.label == "input_email".tr() &&
                  !formBloc.state.email.isEmailValid) {
                return "Invalid email";
              } else if ((widget.label == "input_password".tr() ||
                      widget.label == "input_confirm_password".tr()) &&
                  val!.length < 6) {
                return "Password must be at least 6 characters";
              } else if (widget.label == "input_password".tr() &&
                  !formBloc.state.password.isPasswordValid) {
                return "The password must be a combination of letters and numbers";
              } else if (widget.label == "input_confirm_password".tr() &&
                  !formBloc.state.confirmPassword.isPasswordValid) {
                return "The password must be a combination of letters and numbers";
              } else if (widget.label == "input_confirm_password".tr() &&
                  formBloc.state.password != formBloc.state.confirmPassword) {
                return "Passwords are not the same";
              }
            }
            if (formBloc is AuthLoginFormBloc) {
              if (widget.label == "input_email".tr() &&
                  !formBloc.state.email.isEmailValid) {
                return "Invalid email";
              } else if ((widget.label == "input_password".tr() ||
                      widget.label == "input_confirm_password".tr()) &&
                  val!.length < 6) {
                return "Password must be at least 6 characters";
              } else if (widget.label == "input_password".tr() &&
                  !formBloc.state.password.isPasswordValid) {
                return "The password must be a combination of letters and numbers";
              }
            }

            return null;
          },
          decoration: InputDecoration(
            label: Text(widget.label),
            labelStyle: myTextStyle.font_14w400.copyWith(
                fontWeight: FontWeight.w500, color: AppColors.gray757575),
            suffixIcon: widget.isSecure ?? false
                ? IconButton(
                    onPressed: () {
                      _toggleVisibility();
                    },
                    icon: Icon(
                      _isVisible
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                    ),
                    splashRadius: 20.r,
                  )
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: AppColors.transparent,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
              borderSide: BorderSide(
                color: AppColors.transparent,
              ),
            ),
            counterText: '',
            filled: true,
            fillColor: AppColors.grayF5F5F5,
            border: //InputBorder.none,
                OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
              ),
              borderRadius: BorderRadius.circular(18.r),
            ),
          ),
        ),
      ),
    );
  }
}
