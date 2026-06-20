import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/common/widget/app_country_inputtextfield.dart';
import 'package:jecpoapp/core/common/widget/text_view.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:jecpoapp/core/themes/app_icons.dart';
import 'package:jecpoapp/core/themes/text_styling.dart';

import '../bloc/auth_register_form/auth_register_form_bloc.dart';
import 'auth_text_field.dart';

class AuthRegisterInput extends StatelessWidget {
  const AuthRegisterInput({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthRegisterFormBloc>();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

       // SizedBox(height: 38.h),

        SizedBox(
          height: 70.h,
          width: 1.sw,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              //SizedBox(width: 24.w),
              Expanded(
                child: AuthTextField<AuthRegisterFormBloc>(
                  label: "First name",
                  showShadow: false,
                  horizontalPadding: 0,
                  onChanged: (val) {
                    authBloc.add(RegisterFormFirstNameChangedEvent(val));
                  },
                ),
              ),
              SizedBox(width: 15.w),
              Expanded(
                child: AuthTextField<AuthRegisterFormBloc>(
                  label: "Last name",
                  horizontalPadding: 0,
                  showShadow: false,
                  onChanged: (val) {
                    authBloc.add(RegisterFormLastNameChangedEvent(val));
                  },
                ),
              ),
              //SizedBox(width: 24.w),
            ],
          ),
        ),
        AuthTextField<AuthRegisterFormBloc>(
          label: "input_email".tr(),
          showShadow: false,
          onChanged: (val) {
            authBloc.add(RegisterFormEmailChangedEvent(val));
          },
        ),
        Container(
          height: 50.h,
          width: 1.sw,
          alignment: Alignment.center,
          margin: EdgeInsets.fromLTRB(0.w, 10, 0.w, 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            color: AppColors.grayF5F5F5,
          ),
          child: AppCountryInputTextField(
            hintLabel: 'Phone Number',
            imageName: '',
            shouldObscure: false,
            imgWidth: 24.w,
            imgHeight: 24.h,
            onValidator: (value) {
              if (value!.length != 10) {
                return 'Please enter valid mobile number';
              }
              return null;
            },
            // myController: _phoneController,
            onChangedOccured: (val) {
              authBloc.add(RegisterFormPhoneChangedEvent(val));
            },
            onCountryChanged: (code) {
              if (!authBloc.isClosed) {
                authBloc.add(RegisterFormCountryCodeChangedEvent(code));
              }
            },
          ),
        ),

        AuthTextField<AuthRegisterFormBloc>(
          label: "Location".tr(),
          showShadow: false,
          onChanged: (val) {
            authBloc.add(RegisterFormLocationChangedEvent(val));
          },
        ),
        AuthTextField<AuthRegisterFormBloc>(
          label: "input_password".tr(),
          showShadow: false,
          onChanged: (val) {
            authBloc.add(RegisterFormPasswordChangedEvent(val));
          },
          isSecure: true,
        ),
        AuthTextField<AuthRegisterFormBloc>(
          label: "input_confirm_password".tr(),
          showShadow: false,
          onChanged: (val) {
            authBloc.add(RegisterFormConfirmPasswordChangedEvent(val));
          },
          isSecure: true,
        ),

        // Container(
        //   height: 50.h,
        //   width: 1.sw,
        //   alignment: Alignment.center,
        //   margin: EdgeInsets.fromLTRB(25.w, 10, 24.w, 10.h),
        //   decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(18.r),
        //       color: AppColors.whiteFFFFFF,
        //   ),
        //   child: DropdownButton(
        //     items: [
        //       DropdownMenuItem(
        //         value: "User",
        //         child: Text('User'),
        //       ),
        //       DropdownMenuItem(
        //         value: "Venue",
        //         child: Text('Venue'),
        //       )
        //       // 'User',
        //       // 'Venue'
        //     ],
        //     isDense: true,
        //     isExpanded: true,
        //     underline: SizedBox.shrink(),
        //     padding: EdgeInsets.symmetric(
        //       vertical: 2.h,
        //       horizontal: 10.w,
        //     ),
        //     hint: Text('Select Type'),
        //     value: context.watch<AuthRegisterFormBloc>().state.userType.isEmpty
        //         ? null
        //         : context.watch<AuthRegisterFormBloc>().state.userType,
        //     onChanged: (val) {
        //       if (val != null) {
        //         authBloc.add(RegisterFormUserTypeChangedEvent(val));
        //       }
        //     },
        //   ),
        // ),

        SizedBox(
          height: 50.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.w),
            child: Row(
              children: [
                Checkbox(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(6),
                    ),
                  ),
                  side: const BorderSide(
                    width: 2,
                    color: AppColors.dark1B1B1B,
                  ),
                  activeColor: AppColors.primaryColor,

                  // fillColor: const MaterialStatePropertyAll(
                  //     MyColors.blue4DAFE6),
                  value: context
                      .watch<AuthRegisterFormBloc>()
                      .state
                      .isAgreeTermAndCond,
                  onChanged: (val) {
                    authBloc
                        .add(RegisterFormIsAgreeTermAndCondChangedEvent(val));
                    //setState(() => _isAgree = value!);
                  },
                ),
                Expanded(
                  child: MyRichText(
                    //  margin: EdgeInsets.symmetric(horizontal: 25.w),
                    textAlign: TextAlign.start,
                    text1: "Agree to JECPO",
                    style1: myTextStyle.font_12w500.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: "Gilroy",
                    ),
                    text2: " Terms and Conditions",
                    style2: myTextStyle.font_12w500.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: "Gilroy",
                    ),
                    text3: " & ",
                    style3: myTextStyle.font_12w500.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: "Gilroy",
                    ),
                    text4: "Privacy Policy",
                    style4: myTextStyle.font_12w500.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: "Gilroy",
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
