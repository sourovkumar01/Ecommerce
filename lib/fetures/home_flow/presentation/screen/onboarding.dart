import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_colors.dart';
import 'package:pureluxhire_ecommerce_app/fetures/home_flow/presentation/wigets/button.dart';
import '../../../../roots/rotues.dart';
import '../../controller/onboding_controllre.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    OnbodingControllre onbodingControllre = Get.put(OnbodingControllre());

    return Scaffold(
      backgroundColor: AppColor.bacgourdColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 21.w, right : 21.w ,top: 30.h),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                 SizedBox(
                        height:  620.h,
                        child:PageView.builder(
                      allowImplicitScrolling: true,
                      itemCount: onbodingControllre.pagList.length,
                      onPageChanged: (index) =>
                          onbodingControllre.updateIndex(index),
                      itemBuilder: (context, index) {
                        return SizedBox(child: onbodingControllre.pagList[index]);
                      },
                    )),
                  SizedBox(height: 5),
                  
              
                  Obx(
                        () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(onbodingControllre.pagList.length, (
                          index,
                          ) {
                        bool isSelected =
                            onbodingControllre.currentPageIndex.value == index;
              
                        return AnimatedContainer(
                          duration: const Duration(
                            milliseconds: 300,
                          ), // smooth animation
                          width: isSelected ? 22.w : 8.w,
                          height: 10.h,
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColor.indexSeltdColro
                                : AppColor.noSletdColor,
                            borderRadius: BorderRadius.circular(
                              isSelected ? 10 : 50,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Padding(
                    padding:  EdgeInsets.only(bottom: 10),
                    child: customOnbodingButton(onTap: onTapSkipButton, text: 'Skip'),
                  ),
                ],),
            )
            ),
          ),
        ),

    );
  }

  void onTapSkipButton() {
    Get.offNamed(Rotues.roloing);
    print('rolignscren');
  }
}