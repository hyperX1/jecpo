import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpTextField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;
  const OtpTextField({
    required this.controller,
    this.onChanged,
    this.onCompleted,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      backgroundColor: Colors.transparent,
      appContext: context,
      length: 6,
      obscureText: false,
      autoFocus: true,
      keyboardType: TextInputType.number,
      autoDisposeControllers: false,
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.underline,
        borderRadius: BorderRadius.circular(5),
        fieldWidth: 45.59.w,
        // activeFillColor: AppColors.primaryColor,
        activeColor: AppColors.primaryColor,
        selectedFillColor: AppColors.primaryColor,
        selectedColor: AppColors.grayD8D8D8,
        inactiveColor: AppColors.grayD8D8D8,
        inactiveFillColor: AppColors.grayD8D8D8,
      ),
      animationDuration: const Duration(milliseconds: 300),
      // backgroundColor: Colors.transparent,
      cursorColor: Colors.black,
      // enableActiveFill: true,
      textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
            fontSize: 41.sp,
          ),
      controller: controller,
      onCompleted: onCompleted,
      onChanged: onChanged ?? (value) {},
      beforeTextPaste: (text) {
        return true;
      },
    );
  }
}