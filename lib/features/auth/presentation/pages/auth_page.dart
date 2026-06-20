import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/core/extensions/integer_sizedbox_extension.dart';
import 'package:jecpoapp/core/themes/app_color.dart';
import 'package:jecpoapp/routes/routes.dart';

import '../../../../core/themes/app_font.dart';
import '../../../../widgets/button_widget.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orange,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "judul".tr(),
                style: AppFont.bold.s16,
                textAlign: TextAlign.center,
              ),
              60.hS,
              AppButtonWidget(
                label: "Login".tr(),
                callback: () {
                  Navigator.pushNamed(context, Routes.loginScreen);
                },
              ),
              20.hS,
              AppButtonWidget(
                label: "Register".tr(),
                callback: () {
                  Navigator.pushNamed(context, Routes.registerScreen);
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
