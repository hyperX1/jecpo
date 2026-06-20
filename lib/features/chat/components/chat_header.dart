import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ChatHeader extends StatelessWidget {
  final String? name;
  final String? image;
  final VoidCallback onTap;
  const ChatHeader({super.key, this.image, this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
        color: AppColors.grayFCFCFC,
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: Colors.grey.shade300
          )
        )
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: Center(
              child: Container(
                height: 26.h,
                width: 26.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.black),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    Assets.svg.icBackArrow.path,
                    height: 10.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 14.w,
          ),
          CustomImagePreview(
            size: 60.r,
            isCircular: true,
            color: AppColors.grayE9E9E9,
            image ?? "",
          ),
          SizedBox(
            width: 10.w,
          ),
          Expanded(
            child: Text(name ?? "",
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.start,
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          InkWell(
            onTap: onTap,
            child: SvgPicture.asset(
              Assets.svg.icFilter.path,
              height: 15.h,
              width: 15.w,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
