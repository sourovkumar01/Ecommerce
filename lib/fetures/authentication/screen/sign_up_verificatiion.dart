import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import 'package:pureluxhire_ecommerce_app/fetures/authentication/screen/summit_verification_code.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/const/app_colors.dart';

class SignUpVerification extends StatelessWidget {
  const SignUpVerification({super.key});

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
                  text: "Check your email",
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "We sent a verification code to\nexample@email.com",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ),

              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                    children: [
                      const TextSpan(text: "Didn't receive the email? "),
                      TextSpan(
                        text: "Click to resend",
                        style: TextStyle(
                          color: AppColor.indexSeltdColro,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.to(() => SubmitVerificationCode());
                          },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.arrow_back_ios, size: 14, color: Colors.black54),
                    SizedBox(width: 5),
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
