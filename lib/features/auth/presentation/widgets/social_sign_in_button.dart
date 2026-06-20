import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class SocialSignInButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onPressed;

  const SocialSignInButton({super.key, required this.iconPath, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: Container(
        width: 70.w,
        height: 60.h,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(iconPath),
            fit: BoxFit.scaleDown,
            scale: 3.5,
          ),
          color: AppColors.whiteEEEEEE,
          borderRadius: BorderRadius.circular(18.r),
        ),
      ),
    );
  }
}