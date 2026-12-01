import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserProfileWidgetController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final birthdayController = TextEditingController();
  final addressController = TextEditingController();
  final pincodeController = TextEditingController();
  final stateController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();

  // Dropdown selections
  var selectedGender = RxnString();
  var selectedMaritalStatus = RxnString();

  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> maritalStatuses = [
    "Single",
    "Married",
    "Divorced",
    "Widowed"
  ];

  void submitForm(BuildContext context) {
    if (formKey.currentState!.validate()) {
      Get.snackbar("Success", "Form submitted successfully!",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    birthdayController.dispose();
    addressController.dispose();
    pincodeController.dispose();
    stateController.dispose();
    mobileController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
