import 'package:jecpoapp/exports.dart';

class BottomNavItem extends StatelessWidget {
  final String icon;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomNavItem({
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final color =
    isSelected ? AppColors.primaryColor : AppColors.grayCBCBCB;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          SizedBox(height: 5.h,),
          Text(
            text,
            style: Theme.of(context)
                .primaryTextTheme
                .bodySmall
                ?.copyWith(color: color,letterSpacing: 0),
          ),
        ],
      ),
    );
  }
}
