import 'package:jecpoapp/core/common/widget/text_view.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:jecpoapp/core/themes/text_styling.dart';
import 'package:circle_flags/circle_flags.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppCountryInputTextField extends StatefulWidget {
  const AppCountryInputTextField({
    super.key,
    required this.hintLabel,
    required this.imageName,
    required this.shouldObscure,
    this.imgWidth,
    this.imgHeight,
    this.isUserEnabled = true,
    this.floatingBehavior = false,
    this.textFieldFocusNode,
    this.myController,
    this.onValidator,
    this.onChangedOccured,
    this.backgroundColor,
    this.onCountryChanged,
  });

  final String hintLabel;
  final String? imageName;
  final bool shouldObscure;
  final double? imgWidth;
  final double? imgHeight;
  final bool? isUserEnabled;
  final FocusNode? textFieldFocusNode;
  final bool floatingBehavior;
  final TextEditingController? myController;
  final void Function(String)? onChangedOccured;
  final String? Function(String?)? onValidator;
  final void Function(String)? onCountryChanged;
  final Color? backgroundColor;

  @override
  State<AppCountryInputTextField> createState() =>
      _AppCountryInputTextFieldState();
}

class _AppCountryInputTextFieldState extends State<AppCountryInputTextField> {
  var countryPhoneCode = "1";
  var countryCode = "us";
  var flagEmoji = "";

  @override
  void initState() {
    super.initState();
    //flagEmoji = Util.countryCodeToFlagEmoji(countryCode);

    Future.delayed(const Duration(seconds: 2), () {
      if (widget.onCountryChanged != null) {
        widget.onCountryChanged!("+$countryPhoneCode");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            showCountryPicker(
              useSafeArea: true,
              context: context,
              showPhoneCode: true,
              countryListTheme: CountryListThemeData(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                searchTextStyle: myTextStyle.font_14w400
                    .copyWith(fontWeight: FontWeight.w500),
                textStyle: myTextStyle.font_14w400.copyWith(
                    fontWeight: FontWeight.w500, color: AppColors.gray757575),
                bottomSheetHeight: .8.sh,
                backgroundColor: AppColors.whiteFFFFFF,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.h),
                  topRight: Radius.circular(40.h),
                ),
                inputDecoration: InputDecoration(
                  fillColor: AppColors.grayF5F5F5,
                  filled: true,
                  hintText: 'Search',
                  hintStyle: myTextStyle.font_14w400.copyWith(
                      fontWeight: FontWeight.w500, color: AppColors.gray757575),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.dark1B1B1B,
                    // size: 14.67.h,
                  ),
                  border: OutlineInputBorder(
                    borderSide:
                    const BorderSide(color: AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(18.h),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18.r),
                    borderSide: const BorderSide(
                      color: AppColors.transparent,
                    ),
                  ),
                ),
              ),
              onSelect: (Country country) {
                debugPrint('Select country: ${country.displayName}');
                debugPrint('Select country: ${country.phoneCode}');
                debugPrint('Select country: ${country.flagEmoji}');
                widget.onCountryChanged!("+${country.phoneCode}");
                setState(() {
                  flagEmoji = country.flagEmoji;
                  countryPhoneCode = country.phoneCode;
                  countryCode = country.countryCode;
                });
              },
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(left: 20.h),
                child: CircleFlag(
                  countryCode,
                  size: 30.w,
                ),
              ),
              SizedBox(
                width: 9.w,
              ),
              const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.dark1B1B1B,
              ),
              SizedBox(
                width: 13.w,
              ),
              TextView(
                '+$countryPhoneCode ',
                style: myTextStyle.font_14w400.copyWith(
                    fontWeight: FontWeight.w500, color: AppColors.gray757575),
              ),
              SizedBox(width: 14.w),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: const VerticalDivider(
                  width: 0,
                  thickness: 1,
                  color: AppColors.gray757575,
                ),
              ),
              SizedBox(width: 13.5.w),
            ],
          ),
        ),
        Expanded(
          child: TextFormField(
            obscureText: widget.shouldObscure,
            enabled: widget.isUserEnabled ?? false,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            focusNode: widget.textFieldFocusNode,
            controller: widget.myController,
            maxLength: 10,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onTapOutside: (value) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              counterText: '',
              isCollapsed: true,
              contentPadding: EdgeInsets.zero,
              errorStyle: const TextStyle(height: 0, fontSize: 10),
              border: InputBorder.none,
              hintText: widget.hintLabel,
              hintStyle: myTextStyle.font_14w400.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.gray757575,
              ),
              // const TextStyle(
              //   fontFamily: "Gilroy",
              //   fontWeight: FontWeight.w500,
              //   fontSize: 14,
              //   color: AppColors.whiteF5F5F5,
              // ),
              //floatingLabelStyle: AppTheme.HintTextField,
              floatingLabelBehavior: widget.floatingBehavior == false
                  ? FloatingLabelBehavior.never
                  : FloatingLabelBehavior.never,
              // labelStyle: AppTheme.HintTextField,
              // focusedBorder: OutlineInputBorder(
              //   borderSide: const BorderSide(
              //       color: primaryLightColor, width: .5),
              //   borderRadius: BorderRadius.circular(18.0),
              // ),
            ),
            validator: widget.onValidator,
            onChanged: widget.onChangedOccured,
            style: myTextStyle.font_14w400.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  void reset() {
    countryPhoneCode = "84";
    countryCode = "vn";
    widget.onCountryChanged!("+$countryPhoneCode");
  }

  @override
  void dispose() {
    //reset();
    super.dispose();
  }
}
