import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/const/app_colors.dart';
import '../controllers/forgetcontroller/forget_password_code_controller.dart';


class ForgetPasswordCode extends StatelessWidget {
  ForgetPasswordCode({Key? key}) : super(key: key);

  final ForgetPasswordCodeController controller = Get.put(ForgetPasswordCodeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bacgourdColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset(AppImages.login3)),

              const SizedBox(height: 20),

              Center(
                child: CustomText(
                  text: "Submit Verification\nCode",
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "We have sent a verification code\n to your email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 40),

          PinCodeTextField(
            appContext: context,
            length: 4,
            controller: controller.pinController,
            autoDismissKeyboard: true,
            keyboardType: TextInputType.number,
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(8),
              fieldHeight: 55,
              fieldWidth: 50,
              activeFillColor: Colors.white,
              inactiveFillColor: Colors.grey.shade200,
              selectedFillColor: Colors.white,
              activeColor: Colors.blue,
              inactiveColor: Colors.grey,
              selectedColor: Colors.blue,
              borderWidth: 0,
            ),
            animationDuration: const Duration(milliseconds: 300),
            enableActiveFill: true,
            onChanged: controller.onPinChanged, // updates currentPin
            onCompleted: (value) {
              controller.currentPin.value = value;
            },
          ),


              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.verifyCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.indexSeltdColro,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Verify',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                    children: [
                      const TextSpan(text: "Didn't receive the code? "),
                      TextSpan(
                        text: "Click to resend",
                        style: TextStyle(
                          color: AppColor.indexSeltdColro,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.snackbar(
                              'Resent',
                              'Verification code resent to your email.',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.arrow_back_sharp, size: 14, color: Colors.black54),
                    SizedBox(height: 5),
                    Text(
                      "Back to login",
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
