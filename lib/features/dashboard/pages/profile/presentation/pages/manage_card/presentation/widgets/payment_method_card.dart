import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class PaymentMethodCard extends StatelessWidget {
  final double? height;
  final double? width;
  final Color? color;
  final String label;
  final void Function()? onTap;
  final TextStyle? style;
  final List<BoxShadow>? boxShadow;
  final double? radius;
  final BoxBorder? border;
  final Color? labelColor;
  final EdgeInsets? padding;
  final MainAxisAlignment? alignment;
  final CrossAxisAlignment? crossAlignment;
  final String image;
  final String? subtitle;
  final bool isSelected;
  final double? imageHeight;
  final double? imageWidth;
  const PaymentMethodCard(
      {super.key,
      this.height,
      required this.image,
      this.isSelected = false,
      this.crossAlignment,
      this.subtitle,
      this.imageHeight,
      this.imageWidth,
      this.alignment,
      this.padding,
      this.border,
      this.radius,
      this.labelColor,
      this.boxShadow,
      this.width,
      this.color,
      required this.label,
      this.onTap,
      this.style});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius ?? 22.r),
      child: Container(
        padding: padding ?? EdgeInsets.symmetric(horizontal: 20.w),
        height: height ?? 50.h,
        width: width,
        decoration: BoxDecoration(
            border: border ?? Border.all(
              color: AppColors.grayE9E9E9
            ),
            color: color ?? AppColors.grayF9F9F9,
            borderRadius: BorderRadius.circular(radius ?? 22.r),
            boxShadow: boxShadow),
        child: Row(
          mainAxisAlignment: alignment ?? MainAxisAlignment.center,
          crossAxisAlignment: crossAlignment ?? CrossAxisAlignment.center,
          children: [
            SizedBox(
                width: 30.w,
                child: CustomImagePreview(image)),
            SizedBox(
              width: 26.w,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: style ??
                        Theme.of(context).primaryTextTheme.headlineMedium
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .labelSmall,
                    )
                ],
              ),
            ),
            Container(
              height: 14.h,
              width: 14.w,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? AppColors.primaryColor
                      : Colors.transparent,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                        offset: const Offset(0, 4),
                        blurRadius: 12.r,
                        color: Colors.black12)
                  ]
              ),
            )
          ],
        ),
      ),
    );
  }
}
