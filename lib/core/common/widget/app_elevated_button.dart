import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/exports.dart';

class AppLoaderElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final dynamic state;
  final String text;
  final Widget? prefixIcon, suffixIcon;
  final Color? buttonBGColor, disabledTextColor, textColor, outLineColor;
  final double height, loaderWidth;
  final double? width;
  final TextStyle? textStyle;
  final EdgeInsets padding;
  final Gradient? gradient;
  final bool isOutline;

  const AppLoaderElevatedButton({
    super.key,
    required this.text,
    required this.state,
    this.onPressed,
    this.buttonBGColor,
    this.height = 50,
    this.loaderWidth = 65,
    this.disabledTextColor,
    this.textColor,
    this.outLineColor,
    this.prefixIcon,
    this.suffixIcon,
    this.textStyle,
    this.width,
    this.padding = EdgeInsets.zero,
    this.gradient,
    this.isOutline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: AnimatedContainer(
        margin: padding,
        decoration: BoxDecoration(
          color: onPressed != null
              ? buttonBGColor ?? AppColors.primaryColor
              : AppColors.transparent,
          borderRadius: BorderRadius.circular(
            loader ? 30 : 18.r,
          ),
          gradient: gradient,
        ),
        duration: const Duration(milliseconds: 500),
        height: height.h,
        width: loader
            ? loaderWidth
            : width == null
                ? 100.sw
                : width!.h,
        child: loader
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      textColor ?? AppColors.whiteFFFFFF,
                    ),
                    backgroundColor: Colors.transparent,
                  ),
                ),
              )
            : ElevatedButton(
                onPressed: onPressed,
                style: ButtonStyle(
                  // foregroundColor: WidgetStateProperty.all(
                  //   isOutline ?  AppColors.appBlue : AppColors.whiteFFFFFF,
                  // ),
                  backgroundColor: WidgetStateProperty.all(
                    // onPressed != null ? AppColors.gradient0014FFTo00E5FF : null,
                    onPressed == null
                        ? null
                        : isOutline
                            ? buttonBGColor ?? AppColors.white
                            : (buttonBGColor ?? AppColors.primaryColor),
                  ),
                  shadowColor: WidgetStateProperty.all(Colors.transparent),
                  shape: ButtonStyleButton.allOrNull<OutlinedBorder>(
                    RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(loader ? 30.0 : 18.r),
                        side: isOutline
                            ? BorderSide(
                                color: outLineColor ?? AppColors.primaryColor)
                            : BorderSide.none),
                  ),
                ),
                child: FittedBox(
                  child: Row(
                    children: [
                      prefixIcon ?? const SizedBox(),
                      const SizedBox(width: 10),
                      Text(
                        loader ? "" : text,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: textStyle ??
                            Theme.of(context)
                                .primaryTextTheme
                                .displayMedium
                                ?.copyWith(color: isOutline
                                ? textColor ?? AppColors.primaryColor
                                : (textColor ?? AppColors.white),),
                            // myTextStyle.font_16w700.copyWith(
                            //   color: isOutline
                            //       ? textColor ?? AppColors.primaryColor
                            //       : (textColor ?? AppColors.white),
                            // ),
                      ),
                      const SizedBox(width: 10),
                      suffixIcon ?? const SizedBox(),
                    ],
                  ),
                ),
                // ),
              ),
      ),
    );
  }

  bool get loader => state is LoaderState;
}

mixin LoaderState {}
