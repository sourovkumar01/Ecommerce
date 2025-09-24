import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/common/widget/coustom_text_fild.dart' show CustomTextField;
import '../../../core/const/app_colors.dart';
import '../../../core/global/cutom_button.dart';
import 'package:country_picker/country_picker.dart';

import '../controllers/sign_up_controller.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final controller = Get.find<SignUpController>();

  // final SignUpController controller = Get.put(SignUpController());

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
                Center(child: Image.asset(AppImages.login2)),

                const SizedBox(height: 20),

                Center(
                  child: CustomText(
                    text: "Create an account",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 10),

                Center(
                  child: CustomText(
                    text: "Welcome back, please enter your detail",
                    fontSize: 16,
                    color: Colors.grey,
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: controller.nameController,
                  label: "Full Name",
                  obscureText: false,
                  prefixIcon: Icons.perm_identity_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return " Enter your Full name ";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: controller.emailController,
                  label: "Email",
                 // obscureText: false,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter your Email";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: controller.phoneController,
                  label: "Phone",
                  obscureText: false,
                  prefixIcon: Icons.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Enter your Phone number ";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 10),

                // Password field with toggle
                Obx(() => CustomTextField(
                  controller: controller.passwordController,
                  label: "Password",
                  obscureText: !controller.passwordVisible.value,
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: controller.passwordVisible.value
                      ? Icons.visibility
                      : Icons.visibility_off,
                  onSuffixIconTap: controller.togglePasswordVisibility,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                )),

                const SizedBox(height: 10),

                Obx(() => CustomTextField(
                  controller: controller.rePasswordController,
                  label: "Re-type Password",
                  obscureText: !controller.rePasswordVisible.value,
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: controller.rePasswordVisible.value
                      ? Icons.visibility
                      : Icons.visibility_off,
                  onSuffixIconTap: controller.toggleRePasswordVisibility,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please re-enter your password';
                    }
                    if (value != controller.passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                )),

                const SizedBox(height: 10),

                GestureDetector(
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      showPhoneCode: false,
                      onSelect: (Country country) {
                        controller.countryController.text = country.name;
                      },
                    );
                  },
                  child: AbsorbPointer(
                    child: CustomTextField(
                      controller: controller.countryController,
                      label: "Country",
                      obscureText: false,
                      prefixIcon: Icons.flag_outlined,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Country is required";
                        }
                        return null;
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: CusomButton(
                    text: 'Sign up',
                    textcolor: Colors.black,
                    onTap: controller.signUp,
                    bordercolor: Colors.black,
                  ),
                ),

                const SizedBox(height: 20),

                CusomButton(
                  text: 'Sign in with Google',
                  textcolor: Colors.black,
                  onTap: controller.signInWithGoogle,
                  bgcolor: Colors.transparent,
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: 'Already have an account?',
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
