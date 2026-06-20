import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/common/widget/app_elevated_button.dart';
import 'package:jecpoapp/exports.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.subtitle,
    required this.title,
    required this.submitText,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String submitText;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18).r),
      backgroundColor: AppColors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 32).r,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: myTextStyle.font_20w600.copyWith(
                      color: AppColors.dark323232,
                      fontFamily: "Gilroy",
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: myTextStyle.font_12w400.copyWith(
                      color: AppColors.gray262626,
                      fontFamily: "Gilroy",
                    ),
                  ),
                  SizedBox(height: 12.h),
                  SizedBox(
                    height: 40.h,
                    child: Row(
                      children: [
                        Expanded(
                          child: AppLoaderElevatedButton(
                            text: 'Cancel',
                            buttonBGColor: Colors.transparent,
                            outLineColor: AppColors.primaryColor,
                            isOutline: true,
                            state: null,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: AppLoaderElevatedButton(
                            text: submitText,
                            outLineColor: AppColors.primaryColor,
                            state: null,
                            onPressed: onTap,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
