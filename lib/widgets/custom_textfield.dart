import 'package:flutter/services.dart';
import 'package:jecpoapp/core/utils/debouncer.dart';
import 'package:jecpoapp/exports.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    required this.hintText,
    this.fieldStyle,
    this.prefix,
    this.controller,
    this.textInputType,
    this.onChanged,
    this.focusNode,
    this.maxLines,
    this.validator,
    this.enabled,
    this.onFieldSubmitted,
    this.maxLength,
    this.textInputAction,
    this.showBorder = true,
    this.textCapitalization,
    this.onTap,
    this.inputFormatters,
    this.readOnly,
    this.autoValidateMode,
    this.firstSuffix,
    this.fillColor,
    this.obscureText = false,
    this.secondSuffix,
    this.suffixTap,
    this.customSuffix,
    this.expands,
    this.alignLabelWithHint,
    this.textVerticalAlign,
    super.key,
    this.prefixTap,
    this.withDebounce,
    this.hintStyle,
    this.scrollController,
    this.contentPadding, this.onTapOutside,
  });

  final String hintText;
  final TextStyle? fieldStyle;
  final String? prefix;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final Function(String)? onChanged;
  final int? maxLines;
  final String? Function(String?)? validator;
  final Function(String)? onFieldSubmitted;
  final bool? enabled;
  final FocusNode? focusNode;
  final int? maxLength;
  final TextInputAction? textInputAction;
  final bool showBorder;
  final VoidCallback? onTap;
  final bool? readOnly;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final AutovalidateMode? autoValidateMode;
  final String? firstSuffix;
  final String? secondSuffix;
  final bool? obscureText;
  final VoidCallback? suffixTap;
  final VoidCallback? prefixTap;
  final Color? fillColor;
  final Widget? customSuffix;
  final bool? withDebounce;
  final bool? expands;
  final bool? alignLabelWithHint;
  final TextAlignVertical? textVerticalAlign;
  final ScrollController? scrollController;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? hintStyle;
  final Function(PointerDownEvent)? onTapOutside;
  final Debouncer _debouncer =
      Debouncer(delay: const Duration(milliseconds: 500));

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      borderRadius: BorderRadius.circular(18.0),
      color: Colors.transparent,
      elevation: 0.3,
      shadowColor: AppColors.dark565656.withOpacity(0.2),
      child: TextFormField(
        scrollController: scrollController,
        textCapitalization: textCapitalization ?? TextCapitalization.words,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        controller: controller,
        expands: expands ?? false,
        textAlignVertical: textVerticalAlign ?? TextAlignVertical.center,
        onChanged: (value) {
          if (withDebounce == true) {
            _debouncer.run(() {
              onChanged?.call(value);
            });
          } else {
            onChanged?.call(value);
          }
        },
        focusNode: focusNode,
        validator: validator,
        maxLines: obscureText == true ? 1 : maxLines,
        autofocus: false,
        enabled: enabled ?? true,
        obscureText: obscureText ?? false,
        textInputAction: textInputAction ?? TextInputAction.next,
        keyboardType: textInputType ?? TextInputType.text,
        onTap: onTap,
        onTapOutside: (pointer) {
          onTapOutside!(pointer);
          FocusScope.of(context).unfocus();
        },
        readOnly: readOnly ?? false,
        obscuringCharacter: '*',
        inputFormatters: inputFormatters ??
            [
              LengthLimitingTextInputFormatter(maxLength),
            ],
        decoration: InputDecoration(
          alignLabelWithHint: alignLabelWithHint,
          contentPadding: contentPadding,
          hintStyle:
              hintStyle ?? Theme.of(context).inputDecorationTheme.hintStyle,
          prefixIcon: prefix != null
              ? InkWell(
                  onTap: prefixTap,
                  child: SvgPicture.asset(
                    prefix!,
                    fit: BoxFit.scaleDown,
                  ),
                )
              : null,
          fillColor:
              fillColor ?? Theme.of(context).inputDecorationTheme.fillColor,
          suffixIcon: customSuffix != null
              ? Padding(
                  padding: EdgeInsets.only(right: 10.w), child: customSuffix)
              : (firstSuffix != null
                  ? InkWell(
                      onTap: suffixTap,
                      child: Padding(
                        padding: EdgeInsets.only(right: 20.w),
                        child: SvgPicture.asset(
                          obscureText == true ? secondSuffix! : firstSuffix!,
                          fit: BoxFit.scaleDown,
                          colorFilter: const ColorFilter.mode(
                              Colors.black, BlendMode.srcIn),
                        ),
                      ),
                    )
                  : null),
          suffixIconConstraints: BoxConstraints(),
          hintText: hintText,
        ),
        onFieldSubmitted: onFieldSubmitted,
        style: fieldStyle?.copyWith(letterSpacing: 0) ??
            Theme.of(context)
                .primaryTextTheme
                .bodyMedium
                ?.copyWith(letterSpacing: 0),
      ),
    );
  }
}
