import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/core/const/app_images.dart';
import '../../../core/common/widget/coustom_text.dart';
import '../../../core/common/widget/coustom_text_fild.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/global/cutom_button.dart';
import '../controllers/forgetcontroller/forget_pass_controller.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({Key? key}) : super(key: key);

  final ForgetPasswordController controller = Get.put(ForgetPasswordController());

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
                Center(child: Image.asset(AppImages.login3)),
                const SizedBox(height: 20),
                Center(
                  child: CustomText(
                    text: "Forgot your password?",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: CustomText(
                    text: "Enter your email address to reset your password ",
                    fontSize: 16,
                    color: Colors.grey,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: "Email",
                  controller: controller.emailController,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    } else if (!GetUtils.isEmail(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: CusomButton(
                    text: 'Continue',
                    textcolor: Colors.black,
                    onTap: controller.forget,
                    bordercolor: Colors.black,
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
                      Icon(Icons.arrow_back_sharp, size: 14, color: Colors.black54),
                      SizedBox(width: 20),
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
