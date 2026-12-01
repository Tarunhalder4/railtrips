import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/function.dart';
import '../../../../../core/widgets/utils/common_text_widget.dart';

Widget buildPanNumberField({
  TextEditingController? panNumberController,
  Function(String)? onPanNumberChanged,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: "PAN Number *",
          color: Colors.black,
          fontSize: 14,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: panNumberController,
          decoration: InputDecoration(
            hintText: "Enter PAN Number (e.g., AAAAA0000A)",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.credit_card),
          ),
          onChanged: onPanNumberChanged,
          textCapitalization: TextCapitalization.characters,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'PAN Number is required';
            }
            if (value.length != 10) {
              return 'PAN Number must be 10 characters';
            }
            // PAN format validation: 5 letters + 4 digits + 1 letter
            final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
            if (!panRegex.hasMatch(value.toUpperCase())) {
              return 'Please enter valid PAN format (5 letters + 4 digits + 1 letter)';
            }
            return null;
          },
        ),
      ],
    ),
  );
}

// Passport Details Field
Widget buildPassportDetailsField({
  TextEditingController? passportNumberController,
  TextEditingController? passportExpiryDateController,
  TextEditingController? passportIssuingCountryController,
  Function(String)? onPassportNumberChanged,
  Function(String)? onPassportExpiryDateChanged,
  Function(String)? onPassportIssuingCountryChanged,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: "Passport Details *",
          color: Colors.black,
          fontSize: 14,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: passportNumberController,
          decoration: InputDecoration(
            hintText: "Passport Number",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.credit_card),
          ),
          onChanged: onPassportNumberChanged,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Passport Number is required';
            }
            if (value.length < 6 || value.length > 12) {
              return 'Passport Number must be 6-12 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: passportExpiryDateController,
          decoration: InputDecoration(
            hintText: "Passport Expiry Date (DD/MM/YYYY)",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.calendar_today),
          ),
          readOnly: true,
          onChanged: onPassportExpiryDateChanged,
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: Get.context!,
              initialDate: DateTime.now().add(const Duration(days: 365)),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 3650)),
            );
            if (picked != null) {
              final formattedDate = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
              passportExpiryDateController?.text = formattedDate;
              onPassportExpiryDateChanged?.call(formattedDate);
            }
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Passport Expiry Date is required';
            }
            // Basic date format validation
            final dateRegex = RegExp(r'^\d{2}/\d{2}/\d{4}$');
            if (!dateRegex.hasMatch(value)) {
              return 'Please enter date in DD/MM/YYYY format';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: passportIssuingCountryController,
          decoration: InputDecoration(
            hintText: "Passport Issuing Country",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.flag),
          ),
          onChanged: onPassportIssuingCountryChanged,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Passport Issuing Country is required';
            }
            if (value.length < 2) {
              return 'Country name must be at least 2 characters';
            }
            return null;
          },
        ),
      ],
    ),
  );
}

// GST Details Field
Widget buildGstDetailsField({
  TextEditingController? gstNumberController,
  TextEditingController? gstCompanyNameController,
  TextEditingController? gstCompanyAddressController,
  TextEditingController? gstCompanyEmailController,
  TextEditingController? gstCompanyContractNumberController,
  Function(String)? onGstNumberChanged,
  Function(String)? onGstCompanyNameChanged,
  Function(String)? onGstCompanyAddressChanged,
  Function(String)? onGstCompanyEmailChanged,
  Function(String)? onGstCompanyContractNumberChanged,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: "GST Details *",
          color: Colors.black,
          fontSize: 14,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: gstNumberController,
          decoration: InputDecoration(
            hintText: "GST Number",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.receipt),
          ),
          onChanged: onGstNumberChanged,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'GST Number is required';
            }
            // GST number format validation (15 characters: 2 state code + 10 PAN + 1 entity + 1 Z + 1 check digit)
            final gstRegex = RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
            if (!gstRegex.hasMatch(value.toUpperCase())) {
              return 'Please enter valid GST number format';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: gstCompanyNameController,
          decoration: InputDecoration(
            hintText: "Company Name",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.business),
          ),
          onChanged: onGstCompanyNameChanged,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Company Name is required';
            }
            if (value.length < 2) {
              return 'Company Name must be at least 2 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: gstCompanyAddressController,
          decoration: InputDecoration(
            hintText: "Company Address",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.location_on),
          ),
          onChanged: onGstCompanyAddressChanged,
          maxLines: 2,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Company Address is required';
            }
            if (value.length < 10) {
              return 'Company Address must be at least 10 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: gstCompanyEmailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.email),
                ),
                onChanged: onGstCompanyEmailChanged,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }

                  if (isValidCompanyEmail(value)) {
                    return 'Please entry valid Email';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextFormField(
                controller: gstCompanyContractNumberController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Contract No.",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.phone),
                ),
                onChanged: onGstCompanyContractNumberChanged,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Contact Number is required';
                  }

                  if (isValidContactNumber(value)) {
                    return 'Please enter valid contract number';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// Date of Birth Field
Widget buildDateOfBirthField() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: "Date of Birth *",
          color: Colors.black,
          fontSize: 14,
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: "Select Date of Birth",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: const Icon(Icons.calendar_today),
          ),
          readOnly: true,
          onTap: () {
            // Show date picker
          },
        ),
      ],
    ),
  );
}

// Gender Field
Widget buildGenderField() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: "Gender *",
          color: Colors.black,
          fontSize: 14,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: const Text("Male"),
                value: "Male",
                groupValue: "Male", // You'll need to manage this state
                onChanged: (value) {
                  // Handle gender selection
                },
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                title: const Text("Female"),
                value: "Female",
                groupValue: "Male", // You'll need to manage this state
                onChanged: (value) {
                  // Handle gender selection
                },
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
