import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phone_number_field/flutter_phone_number_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IntlPhoneTextField<T> extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final void Function(Country country)? onCountryChanged;
  final void Function(PhoneNumber)? onChanged;
  final String? initialValue;
  final Color? fillColor;

  IntlPhoneTextField(
      {super.key,
      this.controller,
      this.hintText,
      this.onCountryChanged,
        this.fillColor,
      this.initialValue, this.onChanged});

  final _border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18.r),
      borderSide: BorderSide(color: Colors.transparent.withOpacity(0)));

  @override
  Widget build(BuildContext context) {
    return FlutterPhoneNumberField(
      pickerDialogStyle: PickerDialogStyle(),
      controller: controller,
      onCountryChanged: onCountryChanged,
      keyboardType: const TextInputType.numberWithOptions(signed: true),
      onChanged: onChanged,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      initialCountryCode: (initialValue != null && initialValue!.isNotEmpty) ? initialValue : null,
      textAlignVertical: TextAlignVertical.center,
      flagsButtonPadding: EdgeInsets.only(left: 19.w),
      dropdownIconPosition: IconPosition.trailing,
      style: Theme.of(context)
          .primaryTextTheme
          .headlineMedium
          ?.copyWith(color: Theme.of(context).colorScheme.secondary),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      dropdownTextStyle: Theme.of(context)
          .primaryTextTheme
          .headlineMedium
          ?.copyWith(color: Theme.of(context).hintColor),
      dropdownIcon: Icon(
        FontAwesomeIcons.angleDown,
        color: const Color(0xFF101010),
        size: 8.w,
      ),
      decoration: InputDecoration(
          fillColor: fillColor ?? const Color(0xFFF2F2F2),
          border: _border,
          errorBorder: _border,
          enabledBorder: _border,
          focusedBorder: _border,
          disabledBorder: _border,
          focusedErrorBorder: _border.copyWith(
              borderSide: BorderSide(
                  width: 1.w, color: Theme.of(context).primaryColor)),
          contentPadding:
          EdgeInsets.symmetric(vertical: 17.h, horizontal: 19.w),
          filled: true,
          isCollapsed: true,
          isDense: true,
          counterText: "",
          hintText: hintText,
          hintStyle: Theme.of(context).inputDecorationTheme.hintStyle),
    );
  }
}
