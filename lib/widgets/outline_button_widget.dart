import 'package:jecpoapp/exports.dart';

class OutlineButtonWidget extends StatelessWidget {
  const OutlineButtonWidget(
      {super.key,
      required this.onPressed,
      this.width,
      this.height,
      required this.text,
      this.textColor,
        this.borderColor,
      this.radius});
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final String text;
  final Color? textColor;
  final double? radius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.maxFinite,
      height: height ?? 50.h,
      child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.transparent,
            side: BorderSide(width: 1, color: borderColor ?? Colors.grey),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius ?? 58).r,
            ),
          ),
          onPressed: onPressed,
          child: Center(
            child: Text(
              text,
              style: Theme.of(context)
                  .primaryTextTheme
                  .headlineMedium
                  ?.copyWith(color: textColor ?? AppColors.dark5F6C72),
            ),
          )),
    );
  }
}
