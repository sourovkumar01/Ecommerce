import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../roots/rotues.dart';

class ForgetPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  void forget() {
    if (formKey.currentState!.validate()) {
      Get.toNamed(Rotues.forgetPasswordCode);
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
