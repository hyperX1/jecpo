import 'package:jecpoapp/exports.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedItem;
  final String hint;
  final Function(T?) onChanged;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final EdgeInsets padding;
  final TextStyle? textStyle;
  final Widget? dropdownIcon;
  final Widget Function(T)? itemBuilder;

  const CustomDropdown({
    super.key,
    required this.items,
    this.selectedItem,
    required this.onChanged,
    this.itemBuilder,
    this.hint = 'Select an item',
    this.borderColor = Colors.black,
    this.borderWidth = 1.0,
    this.borderRadius = 18,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
    this.textStyle,
    this.dropdownIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor, width: borderWidth),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 3,
            blurRadius: 10,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: selectedItem,
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          hint: Text(
            hint,
            style: textStyle ??
                Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.dark323232),
          ),
          icon: dropdownIcon ?? Icon(Icons.keyboard_arrow_down_rounded, size: 40),
          isExpanded: true,
          items: items.map<DropdownMenuItem<T>>((T value) {
            return DropdownMenuItem<T>(
              value: value,
              child: itemBuilder != null
                  ? itemBuilder!(value)
                  : Text(
                value.toString(),
                style: textStyle ??
                    Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.black),
              ),
            );
          }).toList(),
          onChanged: (T? newValue) {
            onChanged(newValue);
          },
        ),
      ),
    );
  }
}
