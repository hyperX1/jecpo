import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jecpoapp/configs/injector/injector_conf.dart';

import 'app_color.dart';


final myTextStyle = getIt.get<TextStyleCustom>();

class TextStyleCustom extends TextTheme {
  final TextStyle _textStyle = const TextStyle(
    fontFamily: "Poppins",
    color: AppColors.dark161616,
  );

  final TextStyle _gilroyWhiteStyle = const TextStyle(
    fontFamily: "Gilroy",
    color: AppColors.grayFCFCFC,
    letterSpacing: 0
  );

  TextStyle get gilroyWhiteStyle => _gilroyWhiteStyle;

  @override
  TextStyle get titleLarge => _textStyle;

  ///28 font family
  TextStyle get gilroy_28wLarge => gilroyWhiteStyle.copyWith(
    fontSize: 28.sp,
    fontWeight: FontWeight.bold,
    color: Colors.black
  );
  TextStyle get gilroy_18wMedium => gilroyWhiteStyle.copyWith(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
  );

  TextStyle get gilroy_90wLarge => gilroyWhiteStyle.copyWith(
    fontSize: 90.sp,
    fontWeight: FontWeight.bold,
  );

  TextStyle get gilroy_8wSmall => gilroyWhiteStyle.copyWith(
    fontSize: 8.sp,
    fontWeight: FontWeight.w600,
  );

  TextStyle get gilroy_5wSmall => gilroyWhiteStyle.copyWith(
    fontSize: 5.sp,
    fontWeight: FontWeight.w400,
  );


  ///48 font family (Main Heading)
  TextStyle get inter_12wSmall => GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 12
  );


  ///48 font family (Main Heading)
  TextStyle get font_48wMedium => titleLarge.copyWith(
        fontWeight: FontWeight.w500,
        fontSize: 48.sp,
      );

  ///39 font family (Main Heading)
  TextStyle get font_39wMedium => titleLarge.copyWith(
        fontWeight: FontWeight.w500,
        fontSize: 39.sp,
      );

  ///32 font family (Main Heading)
  TextStyle get font_32w700 =>
      titleLarge.copyWith(fontWeight: FontWeight.w700, fontSize: 32.sp);

  ///26 font family (Main Heading)
  TextStyle get font_26w700 => titleLarge.copyWith(
        fontSize: 26.sp,
        fontWeight: FontWeight.w700,
      );

  ///22 font family (Main Heading)
  TextStyle get font_22w700 => titleLarge.copyWith(
        fontSize: 22.sp,
        fontWeight: FontWeight.w700,
      );

  ///20 font family (Main Heading)
  TextStyle get font_20w500 =>
      titleLarge.copyWith(fontWeight: FontWeight.w500, fontSize: 20.sp);

  TextStyle get font_20w600 =>
      titleLarge.copyWith(fontWeight: FontWeight.w600, fontSize: 20.sp);

  TextStyle get font_20w700 =>
      titleLarge.copyWith(fontWeight: FontWeight.w700, fontSize: 20.sp);

  ///18 font family (Button Text)
  TextStyle get font_18w400 => titleLarge.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 18.sp,
      );

  TextStyle get font_18w500 => titleLarge.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
  );

  TextStyle get font_18w600 => titleLarge.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 18.sp,
      );

  TextStyle get font_18w700 => titleLarge.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 18.sp,
      );

  ///22 font family (Button Text)
  ///
  TextStyle get font_22w600 => titleLarge.copyWith(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
  );

  ///16 font family (Button Text)
  ///
  TextStyle get font_16w700 => titleLarge.copyWith(
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      );

  ///14 font family (Button Text)
  TextStyle get font_14w700 => titleLarge.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  TextStyle get font_14w600 => titleLarge.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: 14.sp,
  );

  TextStyle get font_14w500 => titleLarge.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
  );

  TextStyle get font_14w400 => titleLarge.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  ///13 font family (Button Text)
  TextStyle get font_13w600 =>
      titleLarge.copyWith(fontWeight: FontWeight.w600, fontSize: 13.44.sp);

////12
  TextStyle get font_12w500 => titleLarge.copyWith(
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
      );

  TextStyle get font_12w700 => titleLarge.copyWith(
    fontWeight: FontWeight.w700,
    fontSize: 12.sp,
  );

  TextStyle get font_12w400 => titleLarge.copyWith(
    fontWeight: FontWeight.w400,
    fontSize: 12.sp,
  );

  ///11 font family (Button Text)
  TextStyle get font_11w700 => titleLarge.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 11.sp,
      );

  ///10 font family (Button Text)
  TextStyle get font_10w400 => titleLarge.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 10.sp,
      );

  TextStyle get font_10w300 => titleLarge.copyWith(
    fontWeight: FontWeight.w300,
    fontSize: 10.sp,
  );

  TextStyle get font_10w700 => titleLarge.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 10.sp,
      );

  TextStyle get font_10w900 => titleLarge.copyWith(
        fontWeight: FontWeight.w900,
        fontSize: 10.sp,
      );
}
