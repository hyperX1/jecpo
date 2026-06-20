import 'package:jecpoapp/exports.dart';

class TextButtonWidget extends StatelessWidget {
  const TextButtonWidget(
      {super.key,
        required this.onPressed,
        this.width,
        this.height,
        required this.text,
        this.textColor,
        this.radius});
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final String text;
  final Color? textColor;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.maxFinite,
      height: height ?? 50.h,
      child: TextButton(
          style: TextButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.transparent,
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
