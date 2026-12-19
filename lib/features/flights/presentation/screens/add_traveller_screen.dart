import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/utils/function.dart';
import '../../data/models/RequestModel/book_lcc_request.dart';
import '../../../../core/widgets/utils/common_button_widget.dart';
import '../../../../core/widgets/utils/saved_passenger_dialog.dart';
import '../../../profile/data/passenger_model.dart';
import '../../data/models/ResponseModel/fare_quote_response.dart' as FareQuote;
import '../controller/required_information_controller.dart';
import 'FlightDetail/helper_widget_function.dart';
import 'one_two_way_search_page.dart';

class AddTravellerFlightScreen extends StatefulWidget {
  final Passenger? user;
  final String travellerType;
  final FareQuote.Results? fareQuoteResults;

  AddTravellerFlightScreen(this.user, {Key? key, required this.travellerType, this.fareQuoteResults}) : super(key: key);

  @override
  _AddTravellerScreenState createState() => _AddTravellerScreenState();
}

class _AddTravellerScreenState extends State<AddTravellerFlightScreen> {
  String? selectedGender = "1";
  final TextEditingController _fastNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _dateOfBirthController = TextEditingController();
  RxBool isGSTChecked = false.obs;

  final RxString _firstNameError = "".obs; // Declare as reactive
  final RxString _lastNameError = "".obs;
  final RxString _emailError = "".obs;
  final RxString _mobileNumberError = "".obs;

  @override
  void initState() {
    super.initState();
    // If you want to prefill the fields with user data
    _fastNameController.text = widget.user?.firstName ?? "";
    _lastNameController.text = widget.user?.lastName ?? "";
    _emailController.text = widget.user?.email ?? "";
    _mobileNumberController.text = widget.user?.contactNo ?? "";
  }

  String getTravellerActionText() {
    final isUpdate = widget.user != null;
    switch (widget.travellerType) {
      case "adult":
        return isUpdate ? 'Update adult' : 'Add adult';
      case "child":
        return isUpdate ? 'Update child' : 'Add child';
      case "infant":
        return isUpdate ? 'Update infant' : 'Add infant';
      default:
        return '';
    }
  }

  void _applySavedPassenger(PassengerModel saved) {
    final nameParts = resolvePassengerName(saved);
    final genderLower = (saved.gender ?? '').trim().toLowerCase();

    setState(() {
      _fastNameController.text = nameParts.firstName;
      _lastNameController.text = nameParts.lastName;
      selectedGender = genderLower.contains('female') ? '2' : '1';
      _dateOfBirthController.text = saved.dateOfBirth;
      if (saved.mobileNumber.trim().isNotEmpty) {
        _mobileNumberController.text = saved.mobileNumber.trim();
      }
    });

    _firstNameError.value = "";
    _lastNameError.value = "";
    if (saved.mobileNumber.trim().isNotEmpty) {
      _mobileNumberError.value = "";
    }

    final parsedDob = parsePassengerDob(saved.dateOfBirth);
    if (parsedDob != null) {
      CommonButtonWidget.selectedDate.value = parsedDob;
    }

    if (saved.passportNumber.trim().isNotEmpty &&
        Get.isRegistered<RequiredInformationController>()) {
      final requiredController = Get.find<RequiredInformationController>();
      requiredController.passportNumberController.text =
          saved.passportNumber.trim();
      requiredController.passportNumber.value = saved.passportNumber.trim();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool showRequiredFieldsForm = widget.fareQuoteResults != null && (widget.travellerType == "adult" || widget.user?.paxType == "1");

    return Scaffold(
      appBar: AppBar(
        title: Text(getTravellerActionText()),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Important Message
                Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.amber),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Important: Enter name as mentioned on your passport or Government-approved IDs.',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),

                SavedPassengerPickerButton(
                  label: 'Select Saved Passenger',
                  accentColor: Colors.blueAccent,
                  expanded: true,
                  onSelected: _applySavedPassenger,
                ),
                SizedBox(height: 16),

                Text(
                  'GENDER',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedGender = '1';
                          });
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: selectedGender == '1' ? Colors.blueAccent : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: selectedGender == '1' ? Colors.blue.shade50 : Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              'MALE',
                              style: TextStyle(
                                color: selectedGender == '1' ? Colors.blueAccent : Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedGender = '2';
                          });
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: selectedGender == '2' ? Colors.blueAccent : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: selectedGender == '2' ? Colors.blue.shade50 : Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              'FEMALE',
                              style: TextStyle(
                                color: selectedGender == '2' ? Colors.blueAccent : Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                Obx(
                      () =>
                  // Name Fields
                  TextField(
                    controller: _fastNameController,
                    decoration: InputDecoration(
                      labelText: 'First & Middle Name',
                      border: OutlineInputBorder(),
                      errorText: _firstNameError.value.isNotEmpty ? _firstNameError.value : null,
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Obx(
                      () =>
                      TextField(
                        controller: _lastNameController,
                        decoration: InputDecoration(
                          labelText: 'Last Name',
                          border: OutlineInputBorder(),
                          errorText: _lastNameError.value.isNotEmpty ? _lastNameError.value : null,
                        ),
                      ),
                ),

                SizedBox(height: 16),

                // Contact Information
                Text(
                  'Contact Information (Optional)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),

                ////////////  Email
                if (widget.travellerType == "adult")
                  Obx(
                        () =>
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'Email ',
                            border: OutlineInputBorder(),
                            errorText: _emailError.value.isNotEmpty ? _emailError.value : null,
                          ),
                        ),
                  ),
                if (widget.travellerType == "adult") SizedBox(height: 16),

                /////////////// Phone number
                if (widget.travellerType == "adult")
                  Obx(
                        () =>
                        TextField(
                          controller: _mobileNumberController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Text('+91'),
                            ),
                            labelText: 'Mobile No',
                            border: OutlineInputBorder(),
                            errorText: _mobileNumberError.value.isNotEmpty ? _mobileNumberError.value : null,
                          ),
                        ),
                  ),
                if (widget.travellerType == "adult") SizedBox(height: 8),

                /////////////// date of birth
                if (widget.travellerType == "infant" || widget.travellerType == "child")
                  InkWell(
                      onTap: () {
                        CommonButtonWidget.pickDate(context);
                      },
                      child: Obx(
                            () =>
                            DateRow(
                              icon: Icons.calendar_today,
                              title: "Date of birth",
                              date: "${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}",
                              //  extraText: "",
                            ),
                      )),

                if (widget.travellerType == "infant" || widget.travellerType == "child") SizedBox(height: 8),

                if (widget.fareQuoteResults!.isGstMandatory)
                  Obx(() =>
                      CheckboxListTile(
                        title: Text("Fill GST Information"),
                        value: isGSTChecked.value,
                        onChanged: (bool? value) {
                          isGSTChecked.value = value ?? false;
                        },
                      )),

                if (showRequiredFieldsForm) _buildDynamicRequiredFieldsForm(context, widget.fareQuoteResults!),

                // Confirm Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!validation()) {
                        return;
                      }

                      final bool showRequiredFieldsForm = widget.fareQuoteResults != null && (widget.travellerType == "adult" || widget.user?.paxType == "1");

                      if (showRequiredFieldsForm && Get.isRegistered<RequiredInformationController>()) {
                        final requiredInfoController = Get.find<RequiredInformationController>();
                        requiredInfoController.setRequiredFields(
                          passportRequired: requiredInfoController.isPassportRequired.value,
                          panRequired: requiredInfoController.isPanRequired.value,
                          gstRequired: requiredInfoController.isGstRequired.value,
                        );

                        if (!requiredInfoController.validateFieldsDirectly()) {
                          return;
                        }
                      }

                      // Create a Passenger object
                      final passenger = Passenger(
                        paxType: widget.travellerType == "adult"
                            ? "1"
                            : widget.travellerType == "child"
                            ? "2"
                            : "3",
                        // infant
                        title: "MR",
                        // Default title
                        firstName: _fastNameController.text,
                        lastName: _lastNameController.text,
                        dateOfBirth: _dateOfBirthController.text,
                        gender: selectedGender == "1" ? "1" : "2",
                        fare: widget.user?.fare ??
                            Fare(
                              baseFare: 0,
                              tax: 0,
                              yqTax: 0,
                              additionalTxnFeeOfrd: 0,
                              additionalTxnFeePub: 0,
                              airTransFee: 0,
                              transactionFee: 0,
                            ),
                        isChecked: true,
                        contactNo: _mobileNumberController.text,
                        email: _emailController.text,
                        addressLine1: widget.user?.addressLine1 ?? "",
                        countryCode: widget.user?.countryCode ?? "IN",
                        nationality: widget.user?.nationality ?? "India",
                        cellCountryCode: widget.user?.cellCountryCode ?? "+91",
                        isLeadPax: widget.user?.isLeadPax ?? false,
                        // Copy other fields from existing user if available
                        baggage: widget.user?.baggage,
                        seatDynamic: widget.user?.seatDynamic,
                        passportNumber: widget.user?.passportNumber,
                        passportExpiryDate: widget.user?.passportExpiryDate,
                        passportIssuingCountry: widget.user?.passportIssuingCountry,
                        panNumber: widget.user?.panNumber,
                        gstNumber: widget.user?.gstNumber,
                        gstCompanyName: widget.user?.gstCompanyName,
                        gstCompanyAddress: widget.user?.gstCompanyAddress,
                        gstCompanyCity: widget.user?.gstCompanyCity,
                        gstCompanyState: widget.user?.gstCompanyState,
                        mealPreference: widget.user?.mealPreference,
                        seatPreference: widget.user?.seatPreference,
                        specialRequest: widget.user?.specialRequest,
                        frequentFlyerNumber: widget.user?.frequentFlyerNumber,
                        frequentFlyerAirline: widget.user?.frequentFlyerAirline,
                      );
                      // Pass the Passenger object back to the first page
                      Get.back(result: passenger);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.all(16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'CONFIRM',
                      style: TextStyle(fontSize: 16, color: Colors.white),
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

  bool validation() {
    String firstName = _fastNameController.text.trim();
    String lastName = _lastNameController.text.trim();
    String email = _emailController.text.trim();
    String mobileNumber = _mobileNumberController.text.trim();

    _firstNameError.value = "";
    _lastNameError.value = "";
    _emailError.value = "";
    _mobileNumberError.value = "";

    // Check if any field is empty
    if (firstName.isEmpty) {
      _firstNameError.value = "First name is required.";
      return false;
    }

    if (lastName.isEmpty) {
      _lastNameError.value = "Last name is required.";
      return false;
    }

    if (!emailValidationWithOptional(email, _emailError)) {
      return false;
    }

    if (!mobileValidationWithOptional(mobileNumber, _mobileNumberError)) {
      return false;
    }

    return true;
  }

  // Dynamic form based on required fields
  Widget _buildDynamicRequiredFieldsForm(BuildContext context, FareQuote.Results results) {
    final requiredFields = results.requiredFieldValidators;
    final controller = Get.put(RequiredInformationController());

    controller.setRequiredFields(
      passportRequired: results.isPassportRequiredAtBook || requiredFields.isPassportRequired,
      panRequired: results.isPanRequiredAtBook || requiredFields.isPanRequired,
      gstRequired: results.isGstMandatory,
    );

    List<Widget> formWidgets = [];

    if (results.isPanRequiredAtBook || requiredFields.isPanRequired) {
      formWidgets.add(buildPanNumberField(
        panNumberController: controller.panNumberController,
        onPanNumberChanged: (value) => controller.panNumber.value = value,
      ));
    }

    if (results.isPassportRequiredAtBook || requiredFields.isPassportRequired) {
      formWidgets.add(buildPassportDetailsField(
        passportNumberController: controller.passportNumberController,
        passportExpiryDateController: controller.passportExpiryDateController,
        passportIssuingCountryController: controller.passportIssuingCountryController,
        onPassportNumberChanged: (value) => controller.passportNumber.value = value,
        onPassportExpiryDateChanged: (value) => controller.passportExpiryDate.value = value,
        onPassportIssuingCountryChanged: (value) => controller.passportIssuingCountry.value = value,
      ));
    }

    formWidgets.add(
      Obx(() {
        final isChecked = isGSTChecked.value;
        if (results.isGstMandatory && isChecked) {
          return buildGstDetailsField(
            gstNumberController: controller.gstNumberController,
            gstCompanyNameController: controller.gstCompanyNameController,
            gstCompanyAddressController: controller.gstCompanyAddressController,
            gstCompanyEmailController: controller.gstCompanyEmailController,
            gstCompanyContractNumberController: controller.gstCompanyContactNumberController,

            onGstNumberChanged: (value) => controller.gstNumber.value = value,
            onGstCompanyNameChanged: (value) => controller.gstCompanyName.value = value,
            onGstCompanyAddressChanged: (value) => controller.gstCompanyAddress.value = value,
            onGstCompanyEmailChanged: (value) => controller.gstCompanyEmail.value = value,
            onGstCompanyContractNumberChanged: (value) => controller.gstCompanyContactNumber.value = value,
          );
        }

        return const SizedBox.shrink();
      }
      ),
    );

    if (requiredFields.isDateOfBirthRequired) {
      formWidgets.add(buildDateOfBirthField());
    }

    if (requiredFields.isGenderRequired) {
      formWidgets.add(buildGenderField());
    }

    if (formWidgets.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...formWidgets,
            ],
          ),
        ),
      ),
    );
  }
}
