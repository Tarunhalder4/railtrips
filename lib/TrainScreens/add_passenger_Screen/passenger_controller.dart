import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../Model/TrainModel/train_booking_request.dart';
import 'package:makeyourtripapp/TrainScreens/add_passenger_Screen/passenger_card.dart';

class PassengerController extends GetxController {
  final RxList<PassengerFormData> passengers = <PassengerFormData>[].obs;
  final TextEditingController mobileController = TextEditingController();

  final List<String> genders = [
    "male",
    "female",
    "transgender",
  ];

  final List<String> berthPreferences = [
    "No Preference",
    "Lower",
    "Middle",
    "Upper",
    "Side Lower",
    "Side Upper",
  ];

  @override
  void onInit() {
    super.onInit();

    // Minimum 1 passenger
    addPassenger();
  }

  TrainBookingRequest createBookingRequest({
    required String trainNumber,
    required String from,
    required String to,
    required String date,
    required String classCode,
    required String mobile,
  }) {
    final passengerList = passengers.map((passenger) {
      return PassengerRequest(
        name: passenger.nameController.text.trim(),
        age: int.parse(
          passenger.ageController.text.trim(),
        ),
        gender: passenger.gender.value,
        berth: passenger.berth.value,
      );
    }).toList();

    return TrainBookingRequest(
      trainNumber: trainNumber,
      from: from,
      to: to,
      date: date,
      classCode: classCode,
      mobile: mobile,
      passengers: passengerList,
    );
  }

  bool validatePassengers() {
    for (int i = 0; i < passengers.length; i++) {
      final passenger = passengers[i];

      final name = passenger.nameController.text.trim();
      final ageText = passenger.ageController.text.trim();

      if (name.isEmpty) {
        Get.snackbar(
          "Passenger ${i + 1}",
          "Please enter full name",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );

        return false;
      }

      if (name.length < 3) {
        Get.snackbar(
          "Passenger ${i + 1}",
          "Name must contain at least 3 characters",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );

        return false;
      }

      final age = int.tryParse(ageText);

      if (age == null || age < 1 || age > 120) {
        Get.snackbar(
          "Passenger ${i + 1}",
          "Please enter a valid age",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );

        return false;
      }
    }

    final mobile = mobileController.text.trim();

    if (mobile.isEmpty) {
      Get.snackbar(
        "Mobile Number Error",
        "Please enter mobile Number",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return false;
    }

    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(mobile)) {
      Get.snackbar(
        "Mobile Number Error",
        "Please enter a valid 10-digit mobile number",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );

      return false;
    }

    return true;
  }

  void addPassenger() {
    if (passengers.length >= 6) {
      Get.snackbar(
        "Maximum Passengers",
        "You can add maximum 6 passengers",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    passengers.add(
      PassengerFormData(),
    );
  }

  void removePassenger(int index) {
    // At least one passenger must remain
    if (passengers.length <= 1) {
      Get.snackbar(
        "Passenger Required",
        "At least one passenger is required",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    final passenger = passengers.removeAt(index);
    passenger.dispose();
  }

  void updateGender(
      int index,
      String value,
      ) {
    passengers[index].gender.value = value;
  }

  void updateBerth(
      int index,
      String value,
      ) {
    passengers[index].berth.value = value;
  }

  @override
  void onClose() {
    for (final passenger in passengers) {
      passenger.dispose();
    }

    super.onClose();
  }
}