import 'package:jecpoapp/exports.dart';

class CustomCircularCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color selectedColor;
  final Color unSelectedColor;
  final double size;

  const CustomCircularCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.selectedColor = Colors.blue,
    this.unSelectedColor = Colors.grey,
    this.size = 24.0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // border: Border.all(
          //   color: value ? selectedColor : borderColor,
          //   width: borderWidth,
          // ),
          color: value ? selectedColor : unSelectedColor,
        ),
        child: Center(
          child: value
              ? Icon(
            Icons.check,
            size: size * 0.8,
            color: Colors.white,
          )
              : SizedBox.shrink(),
        ),
      ),
    );
  }
}
