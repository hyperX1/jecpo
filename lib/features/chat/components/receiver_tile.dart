import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:jecpoapp/core/themes/app_color.dart';

class ReceiverTile extends StatelessWidget {
  final String content;
  final String date;
  const ReceiverTile(
      {super.key,
      required this.content,
      required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 50.w),
          child: Container(
            padding:
            EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.06),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(4),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    content,
                    style: Theme.of(context).primaryTextTheme.headlineMedium?.copyWith(color: AppColors.dark323232),
                  ),
                ),
                SizedBox(
                  width: 20.w,
                ),
                Text(
                  DateFormat('hh:mma').format(DateTime.parse(date)),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.dark323232),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
