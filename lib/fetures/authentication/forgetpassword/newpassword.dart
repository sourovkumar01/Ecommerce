import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/common/widget/coustom_text_fild.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/global/cutom_button.dart';
import '../controllers/forgetcontroller/new_paa_controller.dart';

class NewPasswerd extends StatelessWidget {
  NewPasswerd({super.key});

  final controller = Get.put(NewPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bacgourdColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(AppImages.login1)),

                const SizedBox(height: 20),

                Center(
                  child: CustomText(
                    text: "Reset your password?",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 10),

                Center(
                  child: CustomText(
                    text: "Welcome back! Please enter your details",
                    fontSize: 16,
                    color: Colors.grey,
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  label: "Password",
                  obscureText: true,
                  prefixIcon: Icons.lock_outline,
                  controller: controller.passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  label: "Confirm Password",
                  obscureText: true,
                  prefixIcon: Icons.lock_outline,
                  controller: controller.confirmPasswordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != controller.passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: CusomButton(
                    text: 'Continue',
                    textcolor: Colors.black,
                    onTap: controller.onSubmit,
                    bordercolor: Colors.black,
                  ),
                ),

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: () => Get.back(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.arrow_back_sharp, size: 14, color: Colors.black54),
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
      ),
    );
  }
}
