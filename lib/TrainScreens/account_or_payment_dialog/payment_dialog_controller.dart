import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/train_api.dart';
import '../../NetWork/app_exception.dart';

class PaymentDialogController extends GetxController {
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  final codeSent = false.obs;
  final loginSuccess = false.obs;
  final isLoading = false.obs;

  Future<void> sendCode() async {
    isLoading.value = true;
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
      isLoading.value = false;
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
      isLoading.value = false;
      return;
    }

    try {
      await TrainApi.loginOrSignup(email, "test");

      // Success
      Get.snackbar(
        "Success",
        "Otp sent success full",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    } on FetchDataException catch (e) {
      // Aapke custom exception
      Get.snackbar(
        "Error",
        "Error :$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      // Koi unexpected exception
      Get.snackbar(
        "Error",
        "Error :$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    }

    codeSent.value = true;
    isLoading.value = false;
  }

  Future<void> login() async {
    isLoading.value = true;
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
      isLoading.value = false;
      return;
    }

    // Login API call
    try {
      await TrainApi.verifyOtp(emailController.text.trim(), code);

      Get.snackbar(
        "Success",
        "Login success full",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      loginSuccess.value = true;
    } on FetchDataException catch (e) {
      // Aapke custom exception
      Get.snackbar(
        "Error",
        "Error :$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      // Koi unexpected exception
      Get.snackbar(
        "Error",
        "Error :$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    }

    isLoading.value = false;
  }

  void back(BuildContext context) {
    if (codeSent.value) {
      codeSent.value = false;
      codeController.clear();
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    codeController.dispose();
    super.onClose();
  }
}
