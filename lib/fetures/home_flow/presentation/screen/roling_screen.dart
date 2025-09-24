import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_colors.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import 'package:pureluxhire_ecommerce_app/core/global/cutom_button.dart';

import '../../../authentication/screen/login_screen.dart';
import '../../../authentication/screen/sign_up.dart';

class RolingScreen extends StatelessWidget {
  const RolingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bacgourdColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: 56.w,
              vertical: 16.h,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 15.h),
                  Text(
                    'Get Started',
                    style: TextStyle(
                      color: AppColor.titleTexColor,
                      fontSize: 34.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Image.asset(AppImages.onboding6PNG),
                  SizedBox(height: 10.h),
                  CusomButton(text: 'Sign In', onTap: onTapSignIn,),
                  SizedBox(height: 10.h),
                  CusomButton(
                    text: 'Sign up',
                    textcolor: Colors.black87,
                    onTap: onTapSingUP,
                    bgcolor: Colors.transparent,
              
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onTapSingUP() {
    Get.off(() => SignUpScreen());

  }

  void onTapSignIn() {
    Get.off(() => LoginScreen());
  }
}
