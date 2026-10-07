import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';

class PaymentDialogController extends GetxController {
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  final codeSent = false.obs;
  final loginSuccess = false.obs;

  void sendCode() {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar(
        "Email Error",
        "Please enter your email",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (!GetUtils.isEmail(email)) {
      Get.snackbar(
        "Email Error",
        "Please enter a valid email",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // TODO: API call

    codeSent.value = true;
  }

  void login() {
    final code = codeController.text.trim();

    if (code.isEmpty) {
      Get.snackbar(
        "Code Error",
        "Please enter verification code",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    print("Email: ${emailController.text}");
    print("Code: $code");

    // TODO:
    // Login API call
    //
    // API success hone ke baad:
    loginSuccess.value = true;
  }

  void back(BuildContext context) {
    if (codeSent.value) {
      codeSent.value = false;
      codeController.clear();
    } else {
      Navigator.of(context).pop();
      // Get.back();
    }
  }

  void resendCode() {
    // TODO: API call

    Get.snackbar(
      "Code Sent",
      "A new verification code has been sent",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    codeController.dispose();
    super.onClose();
  }
}
