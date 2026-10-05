import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_booking_request.dart';

class AddPassengerBottomSheet extends StatefulWidget {
  const AddPassengerBottomSheet({
    super.key,
  });

  @override
  State<AddPassengerBottomSheet> createState() => _AddPassengerBottomSheetState();
}

class _AddPassengerBottomSheetState extends State<AddPassengerBottomSheet> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final RxString selectedGender = "male".obs;
  String? selectedBerth;

  final List<String> berthPreferences = [
    "No Preference",
    "Lower",
    "Middle",
    "Upper",
    "Side Lower",
    "Side Upper",
  ];

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  void addPassenger() {
    final name = nameController.text.trim();
    final age = int.tryParse(ageController.text.trim());

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter full name"),
        ),
      );
      return;
    }

    if (age == null || age < 1 || age > 120) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid age"),
        ),
      );
      return;
    }

    final passenger = PassengerRequest(
      name: name,
      age: age,
      gender: selectedGender.value,
      berth: selectedBerth ?? "No Preference",
    );

    Navigator.pop(context, passenger);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Add New Passenger",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  "Enter passenger details",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 24),

                // Full Name
                const Text(
                  "Full Name",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Form(
                  key:formKey,
                    child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: "Enter full name",
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter full name";
                        }

                        if (value.trim().length < 3) {
                          return "Name must be at least 3 characters";
                        }

                        return null;
                      },
                    ),
                  ],
                )),


                const SizedBox(height: 18),

                // Age
                const Text(
                  "Age",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter age",
                    prefixIcon: const Icon(Icons.cake_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Gender
                const Text(
                  "Gender",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: const Text("Male"),
                          value: "male",
                          groupValue: selectedGender.value,
                          onChanged: (value) {
                            if (value != null) {
                              selectedGender.value = value;
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: const Text("Female"),
                          value: "female",
                          groupValue: selectedGender.value,
                          onChanged: (value) {
                            if (value != null) {
                              selectedGender.value = value;
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: const Text("Trans."),
                          value: "transgender",
                          groupValue: selectedGender.value,
                          onChanged: (value) {
                            if (value != null) {
                              selectedGender.value = value;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Berth Preference
                const Text(
                  "Berth Preference",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  value: selectedBerth,
                  decoration: InputDecoration(
                    hintText: "Select berth preference",
                    prefixIcon: const Icon(
                      Icons.airline_seat_recline_normal,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: berthPreferences.map((berth) {
                    return DropdownMenuItem<String>(
                      value: berth,
                      child: Text(berth),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedBerth = value;
                    });
                  },
                ),

                const SizedBox(height: 28),

                // Add Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: addPassenger,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      "Add Passenger",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
