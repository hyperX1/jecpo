import 'package:jecpoapp/exports.dart';

class CustomSwitch extends StatelessWidget {
  final bool? value;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final double? height;
  final double? width;
  final double? thumbHeight;
  final ValueChanged<bool> onChanged;
  const CustomSwitch({super.key, required this.value, required this.onChanged, this.thumbColor, this.activeColor, this.inactiveColor, this.height, this.width, this.thumbHeight});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: ()=>onChanged(!value!),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.decelerate,
        height: height ?? 25.h,
        width: width ?? 45.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          color: value == true ? activeColor ?? Colors.blue : inactiveColor ?? Colors.grey,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 300),
          alignment: value == true ? Alignment.centerRight : Alignment.centerLeft,
          curve: Curves.decelerate,
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Container(
                width: thumbHeight ?? 20.w,
                height: thumbHeight ?? 20.h,
                decoration: BoxDecoration(
                    color: thumbColor ?? Colors.white,
                    shape: BoxShape.circle
                )),
          ),
        ),
      ),
    );
  }
}