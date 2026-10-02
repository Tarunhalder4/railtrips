import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/flight_constants.dart';
import 'package:makeyourtripapp/drawer_screen_responsive.dart';
import 'Controller/FlightController/user_profile_data_controller.dart';
import 'Controller/FlightController/user_profile_widget_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_container.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(600, 800), // Set your base design size
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: UserProfileEditPageWeb(),
        );
      },
    );
  }
}

class UserProfileEditPageWeb extends StatelessWidget {
  final UserProfileWidgetController controller =
      Get.put(UserProfileWidgetController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("User Profile Form",
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor:
              Theme.of(context).appBarTheme.backgroundColor ?? Colors.white,
          elevation: 10,
        ),
        body: LayoutBuilder(builder: (context, constraint) {
          bool isTab = constraint.maxWidth < FlightConstant.tabWidth;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: CustomContainer(
                    height: double.infinity,
                    width: 200,
                    child: SingleChildScrollView(
                        child: DrawerScreenResponsive(isTab: isTab)),
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  flex: 5,
                  child: CustomContainer(
                    height: double.infinity,
                    width: double.infinity,
                    child: Form(
                      key: controller.formKey,
                      child: ListView(
                        children: [
                          _buildTextField(controller.nameController, "Name"),
                          _buildDateField(context,
                              controller.birthdayController, "Birthday"),

                          // Gender Dropdown (Reactive)
                          Obx(() => _buildDropdownField(
                                  "Gender",
                                  controller.genders,
                                  controller.selectedGender.value, (value) {
                                controller.selectedGender.value = value;
                              })),

                          // Marital Status Dropdown (Reactive)
                          Obx(() => _buildDropdownField(
                                  "Marital Status",
                                  controller.maritalStatuses,
                                  controller.selectedMaritalStatus.value,
                                  (value) {
                                controller.selectedMaritalStatus.value = value;
                              })),

                          _buildTextField(
                              controller.addressController, "Your Address"),
                          _buildTextField(
                              controller.pincodeController, "Pincode",
                              isNumber: true),
                          _buildTextField(controller.stateController, "State"),
                          _buildTextField(controller.mobileController, "Mobile",
                              isNumber: true),
                          _buildTextField(controller.emailController, "Email",
                              isEmail: true),
                          SizedBox(height: 20),

                          ElevatedButton(
                            onPressed: () => controller.submitForm(context),
                            child: Text("Submit"),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                  redCA0), // Corrected
                              foregroundColor: MaterialStateProperty.all(Colors
                                  .white), // Corrected, // Sets text color
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }));
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool isNumber = false, bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber
            ? TextInputType.number
            : isEmail
                ? TextInputType.emailAddress
                : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }
          if (isEmail && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return "Enter a valid email";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDateField(
      BuildContext context, TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          suffixIcon: Icon(Icons.calendar_today),
        ),
        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );
          if (pickedDate != null) {
            controller.text = "${pickedDate.toLocal()}".split(' ')[0];
          }
        },
      ),
    );
  }

  Widget _buildDropdownField(String label, List<String> items,
      String? selectedValue, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        value: selectedValue,
        onChanged: onChanged,
        items: items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }
          return null;
        },
      ),
    );
  }
}
