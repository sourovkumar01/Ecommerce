import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/common/widget/coustom_text_fild.dart' show CustomTextField;
import '../../../core/const/app_colors.dart';
import '../../../core/global/cutom_button.dart';
import '../controllers/sign_in_controller.dart';
import '../forgetpassword/forget_password.dart';
import 'sign_up.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  final LoginController controller = Get.put(LoginController());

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
                    text: "Login to your account",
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
                  label: "Email",
                  prefixIcon: Icons.email_outlined,
                  controller: controller.emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                Obx(() => CustomTextField(
                  label: "Password",
                  obscureText: !controller.passwordVisible.value,
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: controller.passwordVisible.value
                      ? Icons.visibility
                      : Icons.visibility_off,
                  onSuffixIconTap: controller.togglePasswordVisibility,
                  controller: controller.passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                )),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => GestureDetector(
                      onTap: controller.toggleRememberMe,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColor.indexSeltdColro,
                          ),
                          color: controller.rememberMe.value
                              ? AppColor.indexSeltdColro
                              : Colors.transparent,
                        ),
                        child: controller.rememberMe.value
                            ? const Icon(
                          Icons.check,
                          size: 14,
                          color: Colors.white,
                        )
                            : null,
                      ),
                    )),
                    const SizedBox(width: 10),
                    const CustomText(text: "Remember me"),
                    Spacer(),
                    TextButton(
                      onPressed: () {
                        Get.to(() => ForgetPassword());
                      },
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(color: AppColor.indexSeltdColro),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: CusomButton(
                    text: 'Sign in',
                    textcolor: Colors.black,
                    onTap: controller.onTapSignIn,
                    bordercolor: Colors.black,
                  ),
                ),

                const SizedBox(height: 30),

                CusomButton(
                  text: 'Sign in with Google',
                  textcolor: Colors.black,
                  onTap: controller.onTapSignIn,
                  bgcolor: Colors.transparent,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomText(
                      text: 'Don’t have an account? ',
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => SignUpScreen());
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColor.indexSeltdColro,
                        ),
                      ),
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
