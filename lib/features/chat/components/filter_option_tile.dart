import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class FilterOptionTile extends StatelessWidget {
  final String title;
  final bool isEnabled; // Initial state of the switch
  final ValueChanged<bool>? onChanged; // Callback for switch value changes

  const FilterOptionTile({
    Key? key,
    required this.title,
    required this.isEnabled,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      margin: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.grayE9E9E9),
        color: AppColors.grayF9F9F9,
      ),
      child: ListTile(
        title: Text(
          title,
          style: Theme.of(context).primaryTextTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500, color: AppColors.dark323232),
        ),
        trailing: CupertinoSwitch(
          trackColor: AppColors.grayE5E5E5,
          activeColor: AppColors.primaryColor,
          thumbColor: isEnabled ? AppColors.grayE5E5E5 : AppColors.primaryColor,
          value: isEnabled,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

