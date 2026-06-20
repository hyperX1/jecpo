import 'package:jecpoapp/exports.dart';

class ItemUpdateButton extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  const ItemUpdateButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 25.h,
        width: 22.w,
        decoration: BoxDecoration(
            color: AppColors.grayD9D9D9,
            borderRadius: BorderRadius.circular(6.r)),
        child: SvgPicture.asset(
          icon,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}
