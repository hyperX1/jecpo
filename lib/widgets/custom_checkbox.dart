import 'package:jecpoapp/exports.dart';

class CustomCheckbox extends StatelessWidget {
  final bool selected;
  final ValueChanged<bool> onChanged;
  final BoxShape? shape;
  final Color? color;
  const CustomCheckbox(
      {required this.selected,
        super.key,
        required this.onChanged,
        this.shape,
        this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!selected),
      child: Container(
        height: 18.h,
        width: 18.w,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryColor : Colors.transparent,
          border: selected == false
              ? Border.all(
            color: AppColors.primaryColor,
            width: 0.8,
          )
              : null,
          borderRadius:
          shape != BoxShape.circle ? BorderRadius.circular(6.r) : null,
          shape: shape ?? BoxShape.rectangle,
        ),
        child: Center(
          child: selected == true
              ? SvgPicture.asset(Assets.svg.icCheck.path,fit: BoxFit.scaleDown,)
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
