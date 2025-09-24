import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../forgetpassword/newpassword.dart' as Rotues;

class ForgetPasswordCodeController extends GetxController {
  final pinController = TextEditingController();
  var currentPin = ''.obs;
  void onPinChanged(String value) {
    currentPin.value = value;
  }
  void verifyCode() {
    if (currentPin.value.length < 4) {
      Get.snackbar(
        'Error',
        'Please enter the complete 4-digit verification code.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
     Get.to(() => Rotues.NewPasswerd());
  }
  // void verifyCode() {
  //   if (currentPin.value.length < 4) {
  //     Get.snackbar(
  //       'Error',
  //       'Please enter the complete 4-digit verification code.',
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.redAccent,
  //       colorText: Colors.white,
  //     );
  //     return;
  //   }
  //
  //   Get.toNamed(Rotues.NewPasswerd);
  // }

  @override
  void onClose() {
    pinController.dispose();
    super.onClose();
  }
}
