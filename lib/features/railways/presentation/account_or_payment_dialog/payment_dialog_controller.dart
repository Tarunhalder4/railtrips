import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:makeyourtripapp/core/network/train_api.dart';
import 'package:makeyourtripapp/core/utils/function.dart';
import '../../../../core/utils/app_exception.dart';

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
      showESnack("Error","Please enter your email");
      isLoading.value = false;
      return;
    }

    if (!GetUtils.isEmail(email)) {
      showESnack("Error","Please enter a valid email");
      isLoading.value = false;
      return;
    }

    try {
      await TrainApi.loginOrSignup(email, "test");
      codeSent.value = true;
      // Success
      showSSnack("Success","Otp sent success full");
    } on FetchDataException catch (e) {
      // Aapke custom exception
      showESnack("Error","$e");
    } catch (e) {
      // Koi unexpected exception
      showESnack("Error","$e");
    }
    isLoading.value = false;
  }

  Future<void> login() async {
    isLoading.value = true;
    final code = codeController.text.trim();

    if (code.isEmpty) {
      showESnack("Error","Please enter verification code");
      isLoading.value = false;
      return;
    }

    // Login API call
    try {
      await TrainApi.verifyOtp(emailController.text.trim(), code);

      showSSnack("Success","Login success full");
      loginSuccess.value = true;
    } on FetchDataException catch (e) {
      // Aapke custom exception
      showESnack("Error","$e");
    } catch (e) {
      // Koi unexpected exception
      showESnack("Error","$e");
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
