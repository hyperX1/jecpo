import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class BulletedListItem extends StatelessWidget {
  final String text;
  final int? maxLines;
  final double? fontSize;
  final Color? color;

  const BulletedListItem({
    super.key,
    required this.text,
    this.maxLines,
    this.fontSize,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 8, top: 6),
          child: Icon(
            Icons.brightness_1,
            // size: 12.0,
            size: 5.0,
            color: color ?? AppColors.textColor,
          ),
        ),
        SizedBox(width: 0.02.sw),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).primaryTextTheme.bodySmall?.copyWith(letterSpacing: 0),
          ),
        ),
      ],
    );
  }
}