import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Controller/FlightController/user_profile_widget_controller.dart';

class UserProfileEditPageMobile extends StatelessWidget {
  final UserProfileWidgetController controller = Get.put(UserProfileWidgetController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Profile Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: ListView(
            children: [
              _buildTextField(controller.nameController, "Name"),
              _buildDateField(context, controller.birthdayController, "Birthday"),

              // Gender Dropdown (Reactive)
              Obx(() => _buildDropdownField(
                  "Gender", controller.genders, controller.selectedGender.value,
                      (value) {
                    controller.selectedGender.value = value;
                  })),

              // Marital Status Dropdown (Reactive)
              Obx(() => _buildDropdownField("Marital Status",
                  controller.maritalStatuses, controller.selectedMaritalStatus.value,
                      (value) {
                    controller.selectedMaritalStatus.value = value;
                  })),

              _buildTextField(controller.addressController, "Your Address"),
              _buildTextField(controller.pincodeController, "Pincode",
                  isNumber: true),
              _buildTextField(controller.stateController, "State"),
              _buildTextField(controller.mobileController, "Mobile",
                  isNumber: true),
              _buildTextField(controller.emailController, "Email", isEmail: true),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () => controller.submitForm(context),
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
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
