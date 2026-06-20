import 'package:jecpoapp/exports.dart';

class FaqWidget extends StatelessWidget {
  final String title;
  final String content;
  const FaqWidget({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          iconTheme: const IconThemeData(size: 30),
        ),
        child: ExpansionTile(
          backgroundColor: AppColors.grayF5F5F5,
          collapsedBackgroundColor: AppColors.grayF5F5F5,
          iconColor: AppColors.dark323232,
          collapsedIconColor: AppColors.dark323232,
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          expandedAlignment: Alignment.centerLeft,
          childrenPadding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 10.h),
          title: Text(title,style: Theme.of(context).primaryTextTheme.headlineSmall),
          children: [
            Text(content,style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.dark565656),)
          ],
        ),
      ),
    );
  }
}
