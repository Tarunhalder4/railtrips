import 'package:flutter/material.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import 'package:makeyourtripapp/features/profile/data/passenger_model.dart';

class PassengerDetailsBottomSheet extends StatefulWidget {
  final PassengerModel? passenger;

  const PassengerDetailsBottomSheet({
    super.key,
    this.passenger,
  });

  @override
  State<PassengerDetailsBottomSheet> createState() => _PassengerDetailsBottomSheetState();
}

class _PassengerDetailsBottomSheetState extends State<PassengerDetailsBottomSheet> {
  // State variables
  String? _selectedGender = 'Male';
  String? _selectedNationality = 'India - IN';
  DateTime? _selectedDate;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passportController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool get isUpdate => widget.passenger != null;

  @override
  void initState() {
    super.initState();

    final passenger = widget.passenger;

    if (passenger != null) {
      _nameController.text = passenger.fullName ?? '';
      _lastNameController.text = passenger.lastName;
      _ageController.text = passenger.age.toString() ?? '';
      _mobileController.text = passenger.mobileNumber;
      _passportController.text = passenger.passportNumber ?? '';
      _dobController.text = passenger.dateOfBirth ?? '';

      _selectedGender = passenger.gender ?? 'Male';
      _selectedNationality = passenger.nationality ?? 'India - IN';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _ageController.dispose();
    _mobileController.dispose();
    _passportController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final passenger = widget.passenger;
    // Padding to handle keyboard overlap
    return SafeArea(
        child: Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: SingleChildScrollView(
          child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Header ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Passenger Details',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // --- Gender Selection ---
                  Row(
                    children: [
                      _buildRadioButton('Male'),
                      const SizedBox(width: 20),
                      _buildRadioButton('Female'),
                      const SizedBox(width: 20),
                      _buildRadioButton('Transgender'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- First Name ---
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'First Name',
                      helperText: 'Name should be the same as on Government ID proof',
                      helperStyle: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter passenger first name";
                      }
                      if (value.trim().length < 2) {
                        return "First name must be at least 2 characters";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Last Name ---
                  TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Last Name',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter passenger last name";
                      }
                      if (value.trim().length < 2) {
                        return "Last name must be at least 2 characters";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Age ---
                  TextFormField(
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Age',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter age";
                      }

                      final age = int.tryParse(value);

                      if (age == null || age < 1 || age > 120) {
                        return "Please enter valid age";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Mobile Number ---
                  TextFormField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: const InputDecoration(
                      labelText: 'Mobile Number',
                      counterText: '',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter mobile number";
                      }
                      if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                        return "Please enter valid 10-digit mobile number";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Nationality Dropdown ---
                  DropdownButtonFormField<String>(
                    value: _selectedNationality,
                    decoration: const InputDecoration(
                      labelText: 'Nationality',
                    ),
                    items: ['Anguilla - AI', 'India - IN', 'United States - US'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedNationality = newValue;
                      });
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Date of Birth ---
                  TextFormField(
                    controller: _dobController,
                    readOnly: true,
                    // Prevents manual typing
                    decoration: const InputDecoration(
                      labelText: 'Date Of Birth',
                      suffixIcon: Icon(Icons.calendar_today, size: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select date of birth";
                      }
                      return null;
                    },
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate ?? DateTime(2000),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) {
                        setState(() {
                          _selectedDate = picked;
                          // Formatting date as DD/MM/YYYY
                          _dobController.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 30),

                  // --- Passport Number ---
                  TextFormField(
                    controller: _passportController,
                    decoration: const InputDecoration(
                      labelText: 'Passport Number(Optional)',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return null; // Optional field
                      }

                      if (!RegExp(r'^[A-Za-z0-9]{6,12}$').hasMatch(value.trim())) {
                        return "Please enter valid passport number";
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  // --- Action Buttons ---
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Theme.of(context).primaryColor,
                            side: BorderSide(color: Theme.of(context).primaryColor),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('CANCEL', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {

                              if (passenger != null) {
                                SharedPref.updatePassengerData(
                                  PassengerModel(
                                    id: passenger.id,
                                    nationality: _selectedNationality ?? "India",
                                    fullName: _nameController.text.trim(),
                                    lastName: _lastNameController.text.trim(),
                                    age: _ageController.text,
                                    mobileNumber: _mobileController.text.trim(),
                                    dateOfBirth: _dobController.text,
                                    gender: _selectedGender,
                                  ),
                                );
                              } else {
                                SharedPref.savePassengerData(
                                  PassengerModel(
                                    id: DateTime.now().microsecond,
                                    nationality: _selectedNationality ?? "India",
                                    fullName: _nameController.text.trim(),
                                    lastName: _lastNameController.text.trim(),
                                    age: _ageController.text,
                                    mobileNumber: _mobileController.text.trim(),
                                    dateOfBirth: _dobController.text,
                                    gender: _selectedGender,
                                  ),
                                );
                              }
                              // Add your save logic here
                              if (context.mounted) {
                                Navigator.pop(context, true);
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            passenger != null ? 'UPDATE' : 'ADD',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ))),
    ));
  }

  // Helper widget to build the radio buttons consistently
  Widget _buildRadioButton(String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: title,
          groupValue: _selectedGender,
          activeColor: Theme.of(context).primaryColor, // Green color for selection
          onChanged: (String? value) {
            setState(() {
              _selectedGender = value;
            });
          },
        ),
        Text(
          title,
          style: TextStyle(
            color: _selectedGender == title ? Theme.of(context).primaryColor : Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
