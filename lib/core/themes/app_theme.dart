import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_color.dart';
import 'app_font.dart';

class AppTheme {
  AppTheme._();

  static ThemeData data(bool isDark) {
    return ThemeData(
      brightness: isDark ? Brightness.dark : Brightness.light,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.navy : AppColors.purple,
        centerTitle: true,
        elevation: 2.h,
        titleTextStyle: AppFont.bold.s16,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: isDark ? AppColors.blue : AppColors.lightPurple,
        foregroundColor: isDark ? Colors.white : Colors.black,
        elevation: 2.h,
        extendedTextStyle: AppFont.normal.s14,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? AppColors.blue : AppColors.lightPurple,
          elevation: 2.h,
          textStyle: AppFont.normal.s14,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
      ),
      scaffoldBackgroundColor: AppColors.grayFCFCFC,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: "Gilroy", //GoogleFonts.poppins().fontFamily,
      inputDecorationTheme: InputDecorationTheme(
        errorMaxLines: 2,
        contentPadding: const EdgeInsets.all(20),
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.lightGrey,
          fontFamily: 'Gilroy',
          letterSpacing: 0,
        ),
        errorStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          fontFamily: 'Gilroy',
          color: ThemeData.light().colorScheme.error, // or any other color
          letterSpacing: 0,
        ),
        fillColor: AppColors.grey,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: const BorderSide(color: Colors.white, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: const BorderSide(color: Colors.transparent)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
      textTheme: TextTheme(
          bodySmall: TextStyle(
              fontSize: 10.sp, fontWeight: FontWeight.w400, letterSpacing: 0),
          headlineSmall: TextStyle(
              fontSize: 10.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
          labelLarge: TextStyle(
              fontSize: 24.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
          displaySmall: TextStyle(
              fontSize: 10.sp, fontWeight: FontWeight.w500, letterSpacing: 0),
          labelSmall: TextStyle(
              fontSize: 12.sp, fontWeight: FontWeight.w500, letterSpacing: 0),
          titleSmall: TextStyle(
              fontSize: 12.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
          bodyMedium: TextStyle(
              fontSize: 14.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
          titleMedium: TextStyle(
              fontSize: 20.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
          titleLarge: TextStyle(
              fontSize: 32.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
          labelMedium: TextStyle(
              fontSize: 18.sp, fontWeight: FontWeight.bold, letterSpacing: 0)),
      primaryTextTheme: TextTheme(
        bodySmall: TextStyle(
            fontSize: 12.sp, fontWeight: FontWeight.w400, letterSpacing: 0),
        bodyLarge: TextStyle(fontSize: 16.sp, letterSpacing: 0),
        labelSmall: TextStyle(
            fontSize: 16.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
        labelMedium: TextStyle(
            fontSize: 18.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
        displaySmall: TextStyle(
            fontSize: 12.sp, fontWeight: FontWeight.w300, letterSpacing: 0),
        headlineSmall: TextStyle(
            fontSize: 12.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
        displayMedium: TextStyle(
            fontSize: 14.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        headlineMedium: TextStyle(
            fontSize: 14.sp, fontWeight: FontWeight.w500, letterSpacing: 0),
        titleMedium: TextStyle(
            fontSize: 16.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        titleSmall: TextStyle(
            fontSize: 14.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        titleLarge: TextStyle(
            fontSize: 30.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        displayLarge: TextStyle(
            fontSize: 22.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        headlineLarge: TextStyle(
            fontSize: 26.sp, fontWeight: FontWeight.bold, letterSpacing: 0),
        labelLarge: TextStyle(
            fontSize: 24.sp, fontWeight: FontWeight.w600, letterSpacing: 0),
        bodyMedium: TextStyle(
            fontSize: 14.sp, fontWeight: FontWeight.w400, letterSpacing: 0),
      ).apply(
        displayColor: AppColors.textColor,
        bodyColor: AppColors.textColor,
      ),
    );
  }
}
