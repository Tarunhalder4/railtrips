import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Model/RequestModel/book_lcc_request.dart';

class RequiredInformationController extends GetxController {
  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text Controllers for Passport Details
  final TextEditingController passportNumberController =
      TextEditingController();
  final TextEditingController passportExpiryDateController =
      TextEditingController();
  final TextEditingController passportIssuingCountryController =
      TextEditingController();

  // Text Controllers for PAN Details
  final TextEditingController panNumberController = TextEditingController();

  // Text Controllers for GST Details
  final TextEditingController gstNumberController = TextEditingController();
  final TextEditingController gstCompanyNameController =
      TextEditingController();
  final TextEditingController gstCompanyAddressController =
      TextEditingController();
  final TextEditingController gstCompanyCityController =
      TextEditingController();
  final TextEditingController gstCompanyStateController =
      TextEditingController();
  final TextEditingController gstCompanyPincodeController =
      TextEditingController();

  // Observable variables for form state
  final RxString passportNumber = ''.obs;
  final RxString passportExpiryDate = ''.obs;
  final RxString passportIssuingCountry = ''.obs;
  final RxString panNumber = ''.obs;
  final RxString gstNumber = ''.obs;
  final RxString gstCompanyName = ''.obs;
  final RxString gstCompanyAddress = ''.obs;
  final RxString gstCompanyCity = ''.obs;
  final RxString gstCompanyState = ''.obs;
  final RxString gstCompanyPincode = ''.obs;

  // Validation flags
  final RxBool isPassportValid = false.obs;
  final RxBool isPanValid = false.obs;
  final RxBool isGstValid = false.obs;

  // Required field flags
  final RxBool isPassportRequired = false.obs;
  final RxBool isPanRequired = false.obs;
  final RxBool isGstRequired = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize listeners for real-time validation
    _initializeListeners();
  }

  // Initialize controller with required fields
  void initializeWithRequiredFields({
    required bool passportRequired,
    required bool panRequired,
    required bool gstRequired,
  }) {
    setRequiredFields(
      passportRequired: passportRequired,
      panRequired: panRequired,
      gstRequired: gstRequired,
    );
  }

  void _initializeListeners() {
    // Passport field listeners
    passportNumberController.addListener(() {
      print(
          "=== DEBUG: Passport field changed: ${passportNumberController.text} ===");
      passportNumber.value = passportNumberController.text;
      _validatePassportFields();
    });

    passportExpiryDateController.addListener(() {
      passportExpiryDate.value = passportExpiryDateController.text;
      _validatePassportFields();
    });

    passportIssuingCountryController.addListener(() {
      passportIssuingCountry.value = passportIssuingCountryController.text;
      _validatePassportFields();
    });

    // PAN field listener
    panNumberController.addListener(() {
      print("=== DEBUG: PAN field changed: ${panNumberController.text} ===");
      panNumber.value = panNumberController.text;
      _validatePanField();
    });

    // GST field listeners
    gstNumberController.addListener(() {
      print("=== DEBUG: GST field changed: ${gstNumberController.text} ===");
      gstNumber.value = gstNumberController.text;
      _validateGstFields();
    });

    gstCompanyNameController.addListener(() {
      gstCompanyName.value = gstCompanyNameController.text;
      _validateGstFields();
    });

    gstCompanyAddressController.addListener(() {
      gstCompanyAddress.value = gstCompanyAddressController.text;
      _validateGstFields();
    });

    gstCompanyCityController.addListener(() {
      gstCompanyCity.value = gstCompanyCityController.text;
      _validateGstFields();
    });

    gstCompanyStateController.addListener(() {
      gstCompanyState.value = gstCompanyStateController.text;
      _validateGstFields();
    });

    gstCompanyPincodeController.addListener(() {
      gstCompanyPincode.value = gstCompanyPincodeController.text;
      _validateGstFields();
    });
  }

  // Set required fields based on booking requirements
  void setRequiredFields({
    required bool passportRequired,
    required bool panRequired,
    required bool gstRequired,
  }) {
    isPassportRequired.value = passportRequired;
    isPanRequired.value = panRequired;
    isGstRequired.value = gstRequired;
  }

  // Validation methods
  void _validatePassportFields() {
    if (!isPassportRequired.value) {
      isPassportValid.value = true;
      return;
    }

    bool isValid = passportNumber.value.isNotEmpty &&
        passportNumber.value.length >= 6 &&
        passportNumber.value.length <= 12 &&
        passportExpiryDate.value.isNotEmpty &&
        _isValidDateFormat(passportExpiryDate.value) &&
        passportIssuingCountry.value.isNotEmpty &&
        passportIssuingCountry.value.length >= 2;

    isPassportValid.value = isValid;
  }

  void _validatePanField() {
    if (!isPanRequired.value) {
      isPanValid.value = true;
      return;
    }

    bool isValid = panNumber.value.isNotEmpty &&
        panNumber.value.length == 10 &&
        _isValidPanFormat(panNumber.value);

    isPanValid.value = isValid;
  }

  void _validateGstFields() {
    if (!isGstRequired.value) {
      isGstValid.value = true;
      return;
    }

    bool isValid = gstNumber.value.isNotEmpty &&
        _isValidGstFormat(gstNumber.value) &&
        gstCompanyName.value.isNotEmpty &&
        gstCompanyName.value.length >= 2 &&
        gstCompanyAddress.value.isNotEmpty &&
        gstCompanyAddress.value.length >= 10 &&
        gstCompanyCity.value.isNotEmpty &&
        gstCompanyCity.value.length >= 2 &&
        gstCompanyState.value.isNotEmpty &&
        gstCompanyState.value.length >= 2 &&
        gstCompanyPincode.value.isNotEmpty &&
        gstCompanyPincode.value.length == 6 &&
        _isValidPincode(gstCompanyPincode.value);

    isGstValid.value = isValid;
  }

  // Format validation methods
  bool _isValidDateFormat(String date) {
    // final dateRegex = RegExp(r'^\d{2}/\d{2}/\d{4}$');
    // return dateRegex.hasMatch(date);
    return true;
  }

  bool _isValidPanFormat(String pan) {
    // final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    // return panRegex.hasMatch(pan.toUpperCase());
    return true;
  }

  bool _isValidGstFormat(String gst) {
    // final gstRegex =
    //     RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    // return gstRegex.hasMatch(gst.toUpperCase());
    return true;
  }

  bool _isValidPincode(String pincode) {
    // final pincodeRegex = RegExp(r'^[0-9]{6}$');
    // return pincodeRegex.hasMatch(pincode);
    return true;
  }

  // Form validation
  bool validateForm() {
    // Check required field validations directly
    if (isPassportRequired.value && !isPassportValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please fill all passport details correctly',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    if (isPanRequired.value && !isPanValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please enter a valid PAN number',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    if (isGstRequired.value && !isGstValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please fill all GST details correctly',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    return true;
  }

  // Alternative validation method that doesn't rely on form key
  bool validateFormFields() {
    // Check required field validations directly
    if (isPassportRequired.value && !isPassportValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please fill all passport details correctly',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    if (isPanRequired.value && !isPanValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please enter a valid PAN number',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    if (isGstRequired.value && !isGstValid.value) {
      Get.snackbar(
        'Validation Error',
        'Please fill all GST details correctly',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return false;
    }

    return true;
  }

  // Direct validation method that checks field values immediately
  bool validateFieldsDirectly() {
    // Check PAN validation
    if (isPanRequired.value) {
      if (panNumber.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'PAN Number is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (panNumber.value.length != 10) {
        Get.snackbar(
          'Validation Error',
          'PAN Number must be 10 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (!_isValidPanFormat(panNumber.value)) {
        Get.snackbar(
          'Validation Error',
          'Please enter valid PAN format (5 letters + 4 digits + 1 letter)',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
    }

    // Check Passport validation
    if (isPassportRequired.value) {
      if (passportNumber.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Passport Number is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (passportNumber.value.length < 6 || passportNumber.value.length > 12) {
        Get.snackbar(
          'Validation Error',
          'Passport Number must be 6-12 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (passportExpiryDate.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Passport Expiry Date is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (!_isValidDateFormat(passportExpiryDate.value)) {
        Get.snackbar(
          'Validation Error',
          'Please enter valid date format (DD/MM/YYYY)',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (passportIssuingCountry.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Passport Issuing Country is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (passportIssuingCountry.value.length < 2) {
        Get.snackbar(
          'Validation Error',
          'Country name must be at least 2 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
    }

    // Check GST validation
    if (isGstRequired.value) {
      if (gstNumber.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'GST Number is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (!_isValidGstFormat(gstNumber.value)) {
        Get.snackbar(
          'Validation Error',
          'Please enter valid GST number format',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyName.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Company Name is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyName.value.length < 2) {
        Get.snackbar(
          'Validation Error',
          'Company Name must be at least 2 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyAddress.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Company Address is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyAddress.value.length < 10) {
        Get.snackbar(
          'Validation Error',
          'Company Address must be at least 10 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyCity.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'City is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyCity.value.length < 2) {
        Get.snackbar(
          'Validation Error',
          'City must be at least 2 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyState.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'State is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyState.value.length < 2) {
        Get.snackbar(
          'Validation Error',
          'State must be at least 2 characters',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyPincode.value.isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Pincode is required',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (gstCompanyPincode.value.length != 6) {
        Get.snackbar(
          'Validation Error',
          'Pincode must be 6 digits',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
      if (!_isValidPincode(gstCompanyPincode.value)) {
        Get.snackbar(
          'Validation Error',
          'Pincode must contain only numbers',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        return false;
      }
    }

    return true;
  }

  // Get form data as Map
  Map<String, String?> getFormData() {
    return {
      'passportNumber':
          passportNumber.value.isNotEmpty ? passportNumber.value : null,
      'passportExpiryDate':
          passportExpiryDate.value.isNotEmpty ? passportExpiryDate.value : null,
      'passportIssuingCountry': passportIssuingCountry.value.isNotEmpty
          ? passportIssuingCountry.value
          : null,
      'panNumber': panNumber.value.isNotEmpty ? panNumber.value : null,
      'gstNumber': gstNumber.value.isNotEmpty ? gstNumber.value : null,
      'gstCompanyName':
          gstCompanyName.value.isNotEmpty ? gstCompanyName.value : null,
      'gstCompanyAddress':
          gstCompanyAddress.value.isNotEmpty ? gstCompanyAddress.value : null,
      'gstCompanyCity':
          gstCompanyCity.value.isNotEmpty ? gstCompanyCity.value : null,
      'gstCompanyState':
          gstCompanyState.value.isNotEmpty ? gstCompanyState.value : null,
      'gstCompanyPincode':
          gstCompanyPincode.value.isNotEmpty ? gstCompanyPincode.value : null,
    };
  }

  // Update passenger with form data
  Passenger updatePassengerWithFormData(Passenger passenger) {
    // Ensure contact information is not empty - use defaults if needed
    String contactNo =
        passenger.contactNo.isNotEmpty ? passenger.contactNo : "8700592711";
    String email =
        passenger.email.isNotEmpty ? passenger.email : "tarunhalder9@gmail.com";
    String dateOfBirth =
        passenger.dateOfBirth.isNotEmpty ? passenger.dateOfBirth : "";

    return Passenger(
      paxType: passenger.paxType,
      title: passenger.title,
      firstName: passenger.firstName,
      lastName: passenger.lastName,
      dateOfBirth: dateOfBirth,
      gender: passenger.gender,
      fare: passenger.fare,
      isChecked: passenger.isChecked,
      baggage: passenger.baggage,
      mealDynamic: passenger.mealDynamic,
      seatDynamic: passenger.seatDynamic,
     // meal: passenger.meal,
      addressLine1: passenger.addressLine1,
      countryCode: passenger.countryCode,
      nationality: passenger.nationality,
      cellCountryCode: passenger.cellCountryCode,
      contactNo: contactNo,
      email: email,
      isLeadPax: passenger.isLeadPax,
      // Use text controllers directly
      passportNumber: passportNumberController.text.isNotEmpty
          ? passportNumberController.text
          : null,
      passportExpiryDate: passportExpiryDateController.text.isNotEmpty
          ? passportExpiryDateController.text
          : null,
      passportIssuingCountry: passportIssuingCountryController.text.isNotEmpty
          ? passportIssuingCountryController.text
          : null,
      passportNo: passportNumberController.text.isNotEmpty
          ? passportNumberController.text
          : null,
      passportIssue: passportIssuingCountryController.text.isNotEmpty
          ? passportIssuingCountryController.text
          : null,
      passportExpiry: passportExpiryDateController.text.isNotEmpty
          ? passportExpiryDateController.text
          : null,
      panNumber:
          panNumberController.text.isNotEmpty ? panNumberController.text : null,
      gstNumber:
          gstNumberController.text.isNotEmpty ? gstNumberController.text : null,
      gstCompanyName: gstCompanyNameController.text.isNotEmpty
          ? gstCompanyNameController.text
          : null,
      gstCompanyAddress: gstCompanyAddressController.text.isNotEmpty
          ? gstCompanyAddressController.text
          : null,
      gstCompanyCity: gstCompanyCityController.text.isNotEmpty
          ? gstCompanyCityController.text
          : null,
      gstCompanyState: gstCompanyStateController.text.isNotEmpty
          ? gstCompanyStateController.text
          : null,
      gstCompanyPincode: gstCompanyPincodeController.text.isNotEmpty
          ? gstCompanyPincodeController.text
          : null,
      mealPreference: passenger.mealPreference,
      seatPreference: passenger.seatPreference,
      specialRequest: passenger.specialRequest,
      frequentFlyerNumber: passenger.frequentFlyerNumber,
      frequentFlyerAirline: passenger.frequentFlyerAirline,
    );
  }

  // Clear all form data
  // void clearForm() {
  //   passportNumberController.clear();
  //   passportExpiryDateController.clear();
  //   passportIssuingCountryController.clear();
  //   panNumberController.clear();
  //   gstNumberController.clear();
  //   gstCompanyNameController.clear();
  //   gstCompanyAddressController.clear();
  //   gstCompanyCityController.clear();
  //   gstCompanyStateController.clear();
  //   gstCompanyPincodeController.clear();
  //
  //   // Reset observable values
  //   passportNumber.value = '';
  //   passportExpiryDate.value = '';
  //   passportIssuingCountry.value = '';
  //   panNumber.value = '';
  //   gstNumber.value = '';
  //   gstCompanyName.value = '';
  //   gstCompanyAddress.value = '';
  //   gstCompanyCity.value = '';
  //   gstCompanyState.value = '';
  //   gstCompanyPincode.value = '';
  //
  //   // Reset validation flags
  //   isPassportValid.value = false;
  //   isPanValid.value = false;
  //   isGstValid.value = false;
  // }

  // Pre-fill form with existing passenger data
  // void prefillForm(Passenger passenger) {
  //   if (passenger.passportNumber != null) {
  //     passportNumberController.text = passenger.passportNumber!;
  //   }
  //   if (passenger.passportExpiryDate != null) {
  //     passportExpiryDateController.text = passenger.passportExpiryDate!;
  //   }
  //   if (passenger.passportIssuingCountry != null) {
  //     passportIssuingCountryController.text = passenger.passportIssuingCountry!;
  //   }
  //   if (passenger.panNumber != null) {
  //     panNumberController.text = passenger.panNumber!;
  //   }
  //   if (passenger.gstNumber != null) {
  //     gstNumberController.text = passenger.gstNumber!;
  //   }
  //   if (passenger.gstCompanyName != null) {
  //     gstCompanyNameController.text = passenger.gstCompanyName!;
  //   }
  //   if (passenger.gstCompanyAddress != null) {
  //     gstCompanyAddressController.text = passenger.gstCompanyAddress!;
  //   }
  //   if (passenger.gstCompanyCity != null) {
  //     gstCompanyCityController.text = passenger.gstCompanyCity!;
  //   }
  //   if (passenger.gstCompanyState != null) {
  //     gstCompanyStateController.text = passenger.gstCompanyState!;
  //   }
  //   if (passenger.gstCompanyPincode != null) {
  //     gstCompanyPincodeController.text = passenger.gstCompanyPincode!;
  //   }
  // }

  @override
  void onClose() {
    // Dispose controllers
    passportNumberController.dispose();
    passportExpiryDateController.dispose();
    passportIssuingCountryController.dispose();
    panNumberController.dispose();
    gstNumberController.dispose();
    gstCompanyNameController.dispose();
    gstCompanyAddressController.dispose();
    gstCompanyCityController.dispose();
    gstCompanyStateController.dispose();
    gstCompanyPincodeController.dispose();
    super.onClose();
  }
}
