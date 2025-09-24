import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/fetures/authentication/screen/sign_up_verificatiion.dart';
import 'package:pureluxhire_ecommerce_app/roots/rotues.dart';

class SignUpController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final rePasswordController = TextEditingController();
  final countryController = TextEditingController();

  final passwordVisible = false.obs;
  final rePasswordVisible = false.obs;


  void togglePasswordVisibility() {
    passwordVisible.value = !passwordVisible.value;
  }

  void toggleRePasswordVisibility() {
    rePasswordVisible.value = !rePasswordVisible.value;
  }

  void onSelectCountry(String countryName) {
    countryController.text = countryName;
  }

  void signUp() {
    if (formKey.currentState!.validate()) {
      Get.toNamed(Rotues.signUpVerification);
    }
  }

  void signInWithGoogle() {

  }
  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    countryController.dispose();
    super.onClose();
  }

}
