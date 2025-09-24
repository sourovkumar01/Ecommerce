import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../login/login_screen.dart';
import '../screen/login_screen.dart';

class SubmitVerificationController extends GetxController {
  final pinController = TextEditingController();
  final currentPin = ''.obs;

  void onPinChanged(String value) {
    currentPin.value = value;
  }

  void resendCode() {
    Get.snackbar('Resent', 'Verification code resent to your email.');
  }

  void verifyCode() {
    if (currentPin.value.length < 4) {
      Get.snackbar('Error', 'Please enter the complete verification code.');
      return;
    }

    Get.snackbar('Success', 'Verification successful!');

    Future.delayed(const Duration(seconds:5), () {
      Get.offAll(() => LoginScreen());
    });
  }

  @override
  void onClose() {
    pinController.dispose();
    super.onClose();
  }
}
