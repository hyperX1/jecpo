import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class CheckboxWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;

  const CheckboxWidget({super.key, this.onChanged, this.value = false});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.sp)),
      fillColor:
          WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.white;
      }),
      value: value,
      onChanged: onChanged,
    );
  }
}
