import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class AppButtonWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final String label;
  final VoidCallback? callback;
  final double? radius;
  final Color? color;
  final TextStyle? textStyle;
  final Color? textColor;
  final String? suffixIcon;
  final bool? isLoading;
  const AppButtonWidget(
      {super.key,
      this.width,
      required this.label,
      required this.callback,
      this.radius,
      this.color,
      this.height,
      this.textStyle,
        this.isLoading,
      this.suffixIcon, this.textColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.maxFinite,
      height: height ?? 50.h,
      child: ElevatedButton(
        onPressed: isLoading == true ? null : callback,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: color ?? AppColors.primaryColor,
          disabledBackgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius ?? 58).r),
        ),
        child: isLoading == true ?  Center(child: CircularProgressIndicator(color: Colors.white,),) : suffixIcon != null
            ? Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      label,
                      style: textStyle ??
                          Theme.of(context)
                              .primaryTextTheme
                              .displayMedium
                              ?.copyWith(color: textColor ?? Colors.white),
                    ),
                    SvgPicture.asset(
                      suffixIcon!,
                      fit: BoxFit.scaleDown,
                    )
                  ],
                ),
            )
            : Text(
                label,
                style: textStyle ??
                    Theme.of(context)
                        .primaryTextTheme
                        .displayMedium
                        ?.copyWith(color: textColor ?? Colors.white),
              ),
      ),
    );
  }
}
