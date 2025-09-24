// new_password_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../forgetpassword/passworw_reset.dart';

class NewPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void onSubmit() {
    if (formKey.currentState!.validate()) {
      Get.to(() => PasswordReset());
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
