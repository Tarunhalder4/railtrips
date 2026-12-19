import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:makeyourtripapp/core/widgets/utils/saved_passenger_dialog.dart';
import 'package:makeyourtripapp/features/profile/data/passenger_model.dart';
import 'package:makeyourtripapp/features/railways/presentation/add_passenger_Screen/passenger_controller.dart';

class PassengerCard extends StatelessWidget {
  final int index;
  final PassengerFormData passenger;
  final PassengerController controller;

  const PassengerCard({
    super.key,
    required this.index,
    required this.passenger,
    required this.controller,
  });

  String genderTitle(String value) {
    switch (value) {
      case "male":
        return "Male";
      case "female":
        return "Female";
      case "transgender":
        return "Transgender";
      default:
        return value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            spreadRadius: 1,
            color: Colors.black.withOpacity(0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Expanded(
                child: Text(
                  "Passenger ${index + 1}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              SavedPassengerPickerButton(
                onSelected: (PassengerModel saved) {
                  passenger.nameController.text = saved.displayName;
                  if (saved.age.trim().isNotEmpty) {
                    passenger.ageController.text = saved.age.trim();
                  }
                  if (index == 0 && saved.mobileNumber.trim().isNotEmpty) {
                    controller.mobileController.text =
                        saved.mobileNumber.trim();
                  }
                  final genderLower = (saved.gender ?? '').trim().toLowerCase();
                  if (genderLower.contains('female')) {
                    controller.updateGender(index, 'female');
                  } else if (genderLower.contains('transgender')) {
                    controller.updateGender(index, 'transgender');
                  } else if (genderLower.contains('male')) {
                    controller.updateGender(index, 'male');
                  }
                },
              ),

              // Remove
              if(controller.passengers.length > 1 && index > 0)
                IconButton(
                  onPressed: () {
                    controller.removePassenger(index);
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // Full Name
          TextFormField(
            controller: passenger.nameController,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: "Full Name",
              hintText: "Enter full name",
              prefixIcon: const Icon(
                Icons.person_outline,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Age + Gender + Berth
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Age
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: passenger.ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Age",
                    hintText: "Age",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Gender
              Expanded(
                flex: 3,
                child: Obx(
                      () => DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: passenger.gender.value,
                    decoration: InputDecoration(
                      labelText: "Gender",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: controller.genders.map(
                          (gender) {
                        return DropdownMenuItem<String>(
                          value: gender,
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            genderTitle(gender),
                          ),
                        );
                      },
                    ).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        controller.updateGender(
                          index,
                          value,
                        );
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Berth
              Expanded(
                flex: 4,
                child: Obx(
                      () => DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: passenger.berth.value,
                    decoration: InputDecoration(
                      labelText: "Berth",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: controller.berthPreferences.map(
                          (berth) {
                        return DropdownMenuItem<String>(
                          value: berth,
                          child: Text(
                            maxLines: 1,
                            berth,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      },
                    ).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        controller.updateBerth(
                          index,
                          value,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PassengerFormData {
  final TextEditingController nameController;
  final TextEditingController ageController;

  final RxString gender;
  final RxString berth;

  PassengerFormData({
    String genderValue = "male",
    String berthValue = "No Preference",
  })  : nameController = TextEditingController(),
        ageController = TextEditingController(),
        gender = genderValue.obs,
        berth = berthValue.obs;

  void dispose() {
    nameController.dispose();
    ageController.dispose();
  }
}
