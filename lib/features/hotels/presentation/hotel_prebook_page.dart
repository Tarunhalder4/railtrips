import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/app/theme/font_family.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
import 'package:makeyourtripapp/core/network/hotel_api.dart';
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/features/payments/main_payment_screen.dart';
import 'package:makeyourtripapp/features/payments/booking_type_enum.dart';
import 'package:makeyourtripapp/features/auth/email_phone_verify.dart';
import '../../../core/storage/shared_pref.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../../../core/widgets/utils/saved_passenger_dialog.dart';
import '../../flights/presentation/controller/user_profile_data_controller.dart';
import '../data/models/RequestModel/hotel_book_request.dart';
import '../data/models/ResponseModel/pre_book.dart' as pre_book_response;

class HotelPreBookController extends GetxController {
  final RxBool isLoading = false.obs;
  final Rx<pre_book_response.PreBook?> preBookResponse = Rx<pre_book_response.PreBook?>(null);
  final RxString errorMessage = ''.obs;
  final String bookingCode;

  HotelPreBookController({required this.bookingCode});

  @override
  void onInit() {
    super.onInit();
    fetchPreBook();
  }

  Future<void> fetchPreBook() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await HotelApi.preBook(bookingCode);
      preBookResponse.value = response;
    } catch (e) {
      String errorMsg = '';
      if (e is FetchDataException) {
        errorMsg = e.toString().replaceAll('FetchDataException: ', '');
      } else if (e is BadRequestException) {
        errorMsg = e.toString().replaceAll('BadRequestException: ', '');
      } else if (e is UnauthorisedException) {
        errorMsg = e.toString().replaceAll('UnauthorisedException: ', '');
      } else {
        errorMsg = e.toString();
      }
      errorMessage.value = errorMsg;
      print('Error fetching preBook: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void retry() {
    fetchPreBook();
  }
}

class HotelPreBookPage extends StatefulWidget {
  final String bookingCode;
  final String hotelName;
  final int adults;
  final int children;
  final String checkIn;
  final String checkOut;

  const HotelPreBookPage({
    Key? key,
    required this.bookingCode,
    required this.hotelName,
    this.adults = 2,
    this.children = 0,
    required this.checkIn,
    required this.checkOut,
  }) : super(key: key);

  @override
  _HotelPreBookPageState createState() => _HotelPreBookPageState();
}

// Passenger Form Data Class
class PassengerFormData {
  final TextEditingController titleController;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController ageController;
  final TextEditingController passportNoController;
  final TextEditingController passportIssueDateController;
  final TextEditingController passportExpDateController;
  final TextEditingController panController;
  final int paxType; // 1 for adult, 2 for child
  final bool isLeadPassenger;

  PassengerFormData({
    required this.paxType,
    this.isLeadPassenger = false,
  })  : titleController = TextEditingController(text: paxType == 1 ? 'Mr' : 'Master'),
        firstNameController = TextEditingController(),
        lastNameController = TextEditingController(),
        ageController = TextEditingController(),
        passportNoController = TextEditingController(),
        passportIssueDateController = TextEditingController(),
        passportExpDateController = TextEditingController(),
        panController = TextEditingController();

  void dispose() {
    titleController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    ageController.dispose();
    passportNoController.dispose();
    passportIssueDateController.dispose();
    passportExpDateController.dispose();
    panController.dispose();
  }
}

class _HotelPreBookPageState extends State<HotelPreBookPage> {
  // Common Form Controllers (for lead passenger contact info)
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  
  // GST Fields (only for lead passenger)
  final TextEditingController gstNumberController = TextEditingController();
  final TextEditingController gstCompanyNameController = TextEditingController();
  final TextEditingController gstCompanyAddressController = TextEditingController();
  final TextEditingController gstCompanyContactNumberController = TextEditingController();
  final TextEditingController gstCompanyEmailController = TextEditingController();

  // Passenger Lists
  late List<PassengerFormData> adultPassengers;
  late List<PassengerFormData> childPassengers;

  pre_book_response.PreBook? preBookData;
 // pre_book_response.Room? selectedRoom;
  String? selectedHotelCode;
  String? selectedCurrency;

  @override
  void initState() {
    super.initState();
    // Initialize passenger lists
    adultPassengers = List.generate(
      widget.adults,
      (index) => PassengerFormData(
        paxType: 1,
        isLeadPassenger: index == 0,
      ),
    );
    childPassengers = List.generate(
      widget.children,
      (index) => PassengerFormData(
        paxType: 2,
        isLeadPassenger: false,
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    gstNumberController.dispose();
    gstCompanyNameController.dispose();
    gstCompanyAddressController.dispose();
    gstCompanyContactNumberController.dispose();
    gstCompanyEmailController.dispose();
    // Dispose all passenger form data
    for (var passenger in adultPassengers) {
      passenger.dispose();
    }
    for (var passenger in childPassengers) {
      passenger.dispose();
    }
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller, String label) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null) {
      controller.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  Future<void> _bookRoom(HotelPreBookController controller) async {
    if (preBookData == null) {
      _showDialog('Error', 'Please select a room first');
      return;
    }

    final validationInfo = preBookData!.validationInfo;

    // Validate lead passenger (first adult) required fields
    final leadPassenger = adultPassengers.isNotEmpty ? adultPassengers[0] : null;
    if (leadPassenger == null) {
      _showDialog('Validation Error', 'At least one adult passenger is required');
      return;
    }

    if (leadPassenger.firstNameController.text.isEmpty || 
        leadPassenger.lastNameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty) {
      _showDialog('Validation Error', 'Please fill all required fields for lead passenger');
      return;
    }

    // Validate all adult passengers
    for (int i = 0; i < adultPassengers.length; i++) {
      final passenger = adultPassengers[i];
      if (passenger.firstNameController.text.isEmpty || 
          passenger.lastNameController.text.isEmpty) {
        _showDialog('Validation Error', 'Please fill first name and last name for Adult ${i + 1}');
        return;
      }
      if (validationInfo.passportMandatory && 
          (passenger.passportNoController.text.isEmpty || 
           passenger.passportIssueDateController.text.isEmpty || 
           passenger.passportExpDateController.text.isEmpty)) {
        _showDialog('Validation Error', 'Passport details are mandatory for Adult ${i + 1}');
        return;
      }
      if (validationInfo.panMandatory && passenger.panController.text.isEmpty) {
        _showDialog('Validation Error', 'PAN is mandatory for Adult ${i + 1}');
        return;
      }
    }

    // Validate all child passengers
    for (int i = 0; i < childPassengers.length; i++) {
      final passenger = childPassengers[i];
      if (passenger.firstNameController.text.isEmpty || 
          passenger.lastNameController.text.isEmpty) {
        _showDialog('Validation Error', 'Please fill first name and last name for Child ${i + 1}');
        return;
      }
      if (validationInfo.passportMandatory && 
          (passenger.passportNoController.text.isEmpty || 
           passenger.passportIssueDateController.text.isEmpty || 
           passenger.passportExpDateController.text.isEmpty)) {
        _showDialog('Validation Error', 'Passport details are mandatory for Child ${i + 1}');
        return;
      }
    }

    // Validate GST fields (only for lead passenger)
    if (validationInfo.gstAllowed && gstNumberController.text.isNotEmpty) {
      if (gstCompanyNameController.text.isEmpty ||
          gstCompanyAddressController.text.isEmpty ||
          gstCompanyContactNumberController.text.isEmpty ||
          gstCompanyEmailController.text.isEmpty) {
        _showDialog('Validation Error', 'Please fill all GST company details');
        return;
      }
    }

    // Create list of all passengers
    List<HotelPassenger> allPassengers = [];
    
    // Add all adults
    for (int i = 0; i < adultPassengers.length; i++) {
      final passenger = adultPassengers[i];
      allPassengers.add(HotelPassenger(
        title: passenger.titleController.text,
        firstName: passenger.firstNameController.text,
        middleName: "",
        lastName: passenger.lastNameController.text,
        phoneno: passenger.isLeadPassenger ? phoneController.text : '',
        email: passenger.isLeadPassenger ? emailController.text : '',
        paxType: 1,
        leadPassenger: passenger.isLeadPassenger,
        age: int.tryParse(passenger.ageController.text) ?? 0,
        passportNo: passenger.passportNoController.text,
        passportIssueDate: passenger.passportIssueDateController.text,
        passportExpDate: passenger.passportExpDateController.text,
        pan: passenger.panController.text,
        gstNumber: passenger.isLeadPassenger ? gstNumberController.text : '',
        gstCompanyName: passenger.isLeadPassenger ? gstCompanyNameController.text : '',
        gstCompanyAddress: passenger.isLeadPassenger ? gstCompanyAddressController.text : '',
        gstCompanyContactNumber: passenger.isLeadPassenger ? gstCompanyContactNumberController.text : '',
        gstCompanyEmail: passenger.isLeadPassenger ? gstCompanyEmailController.text : '',
      ));
    }

    // Add all children
    for (var passenger in childPassengers) {
      allPassengers.add(HotelPassenger(
        title: passenger.titleController.text,
        firstName: passenger.firstNameController.text,
        middleName: "",
        lastName: passenger.lastNameController.text,
        phoneno: '',
        email: '',
        paxType: 2,
        leadPassenger: false,
        age: int.tryParse(passenger.ageController.text) ?? 0,
        passportNo: passenger.passportNoController.text,
        passportIssueDate: passenger.passportIssueDateController.text,
        passportExpDate: passenger.passportExpDateController.text,
        pan: '',
        gstNumber: '',
        gstCompanyName: '',
        gstCompanyAddress: '',
        gstCompanyContactNumber: '',
        gstCompanyEmail: '',
      ));
    }

    // Create HotelBookRequest
    final hotelBookRequest = HotelBookRequest(
      agentId: SharedPref.agentId, // You may need to get this from shared preferences
      bookingCode: controller.preBookResponse.value!.hotelResult[0].rooms[0].bookingCode,
      isVoucherBooking: true,
      guestNationality: 'IN',
      baseFare: controller.preBookResponse.value!.hotelResult[0].rooms[0].dayRates[0][0].basePrice,
      tax: controller.preBookResponse.value!.hotelResult[0].rooms[0].netTax,
      netAmount: controller.preBookResponse.value!.hotelResult[0].rooms[0].netAmount,
      hotelName: widget.hotelName,
      roomType: controller.preBookResponse.value!.hotelResult[0].rooms[0].name[0],
      checkInDate: widget.checkIn,
      checkOutDate: widget.checkOut,
      address: '',
      city: '',
      hotelRoomsDetails: [
        HotelRoomDetails(
          hotelPassenger: allPassengers,
        ),
      ],
      isPackageFare: validationInfo.packageFare,
      isPackageDetailsMandatory: validationInfo.packageDetailsMandatory,
      arrivalTransport: ArrivalTransport(
        arrivalTransportType: 0,
        transportInfoId: '',
        time: '',
      ),
    );

    // Navigate to payment screen first
    final totalAmount = controller.preBookResponse.value!.hotelResult[0].rooms[0].netAmount +
        controller.preBookResponse.value!.hotelResult[0].rooms[0].netTax;
    
    // Check if user is logged in before navigating to payment
    final userProfileController = Get.find<UserProfileDataController>();
    if (userProfileController.userId.isNotEmpty) {
      // Navigate to Main Payment Screen
      Get.to(() => MainPaymentScreen(
            bookingRequest: hotelBookRequest,
            bookingType: BookingType.hotel,
            totalAmount: totalAmount,
          ));
    } else {
      // Navigate to login screen if user is not logged in
      Get.to(() => EmailPhoneVerifyScreen());
    }
    
    // Alternative: Use Razorpay (commented out)
    // Get.to(() => RazorpayIntegrationHotel(
    //   price: totalAmount,
    //   bookingCode: controller.preBookResponse.value!.hotelResult[0].rooms[0].bookingCode,
    //   hotelBookRequest: hotelBookRequest,
    // ));
  }

  void _showDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<HotelPreBookController>(
      init: HotelPreBookController(bookingCode: widget.bookingCode),
      builder: (controller) => Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: black2E2),
            onPressed: () => Get.back(),
          ),
          title: CommonTextWidget.PoppinsSemiBold(
            text: 'PreBook',
            fontSize: 18,
            color: black2E2,
          ),
          centerTitle: true,
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: redCA0),
                  SizedBox(height: 16),
                  CommonTextWidget.PoppinsMedium(
                    text: 'Loading preBook details...',
                    fontSize: 14,
                    color: grey717,
                  ),
                ],
              ),
            );
          }

          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: redCA0,
                    ),
                    SizedBox(height: 16),
                    CommonTextWidget.PoppinsSemiBold(
                      text: 'Oops! Something went wrong',
                      fontSize: 18,
                      color: black2E2,
                    ),
                    SizedBox(height: 8),
                    CommonTextWidget.PoppinsRegular(
                      text: controller.errorMessage.value,
                      fontSize: 14,
                      color: grey717,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    CommonButtonWidget.button(
                      onTap: () => controller.retry(),
                      text: 'Retry',
                      buttonColor: redCA0,
                    ),
                  ],
                ),
              ),
            );
          }

          final preBook = controller.preBookResponse.value;
          if (preBook == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.hotel,
                    size: 64,
                    color: grey717,
                  ),
                  SizedBox(height: 16),
                  CommonTextWidget.PoppinsMedium(
                    text: 'No preBook details found',
                    fontSize: 18,
                    color: black2E2,
                  ),
                ],
              ),
            );
          }

          preBookData = preBook;
          final validationInfo = preBook.validationInfo;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Adult Passengers
                  if (adultPassengers.isNotEmpty) ...[
                    CommonTextWidget.PoppinsBold(
                      text: (adultPassengers.length ?? 0) > 1 ? 'Adult Guests' : 'Adult Guest',
                      fontSize: 20,
                      color: black2E2,
                    ),
                    SizedBox(height: 16),
                    ...adultPassengers.asMap().entries.map((entry) {
                      int index = entry.key;
                      PassengerFormData passenger = entry.value;
                      return _buildPassengerForm(
                        passenger: passenger,
                        passengerNumber: index + 1,
                        passengerType: 'Adult',
                        validationInfo: validationInfo,
                        isLeadPassenger: passenger.isLeadPassenger,
                      );
                    }),
                  ],
                  
                  // Child Passengers
                  if (childPassengers.isNotEmpty) ...[
                    SizedBox(height: 24),
                    CommonTextWidget.PoppinsBold(
                      text: (childPassengers.length ?? 0) > 1 ? 'Child Guests' : 'Child Guest',
                      fontSize: 20,
                      color: black2E2,
                    ),
                    SizedBox(height: 16),
                    ...childPassengers.asMap().entries.map((entry) {
                      int index = entry.key;
                      PassengerFormData passenger = entry.value;
                      return _buildPassengerForm(
                        passenger: passenger,
                        passengerNumber: index + 1,
                        passengerType: 'Child',
                        validationInfo: validationInfo,
                        isLeadPassenger: false,
                      );
                    }),
                  ],

                  // Lead Passenger Contact Information
                  CommonTextWidget.PoppinsBold(
                    text: 'Guest Contact Information',
                    fontSize: 20,
                    color: black2E2,
                  ),
                  SizedBox(height: 16),

                  // Phone
                  _buildTextField(
                    controller: phoneController,
                    label: 'Phone Number *',
                    hint: 'Enter phone number',
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                  ),
                  SizedBox(height: 12),

                  // Email
                  _buildTextField(
                    controller: emailController,
                    label: 'Email *',
                    hint: 'Enter email',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 12),

                  // GST Fields (only for lead passenger)
                  if (validationInfo.gstAllowed && adultPassengers.isNotEmpty && adultPassengers[0].isLeadPassenger) ...[
                    SizedBox(height: 24),
                    CommonTextWidget.PoppinsBold(
                      text: 'GST Information',
                      fontSize: 18,
                      color: black2E2,
                    ),
                    SizedBox(height: 12),
                    _buildTextField(
                      controller: gstNumberController,
                      label: 'GST Number',
                      hint: 'Enter GST number',
                      icon: Icons.business,
                    ),
                    SizedBox(height: 12),
                    _buildTextField(
                      controller: gstCompanyNameController,
                      label: 'Company Name',
                      hint: 'Enter company name',
                      icon: Icons.business_center,
                    ),
                    SizedBox(height: 12),
                    _buildTextField(
                      controller: gstCompanyAddressController,
                      label: 'Company Address',
                      hint: 'Enter company address',
                      icon: Icons.location_on,
                      maxLines: 3,
                    ),
                    SizedBox(height: 12),
                    _buildTextField(
                      controller: gstCompanyContactNumberController,
                      label: 'Company Contact Number',
                      hint: 'Enter contact number',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 12),
                    _buildTextField(
                      controller: gstCompanyEmailController,
                      label: 'Company Email',
                      hint: 'Enter company email',
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ],
                  
                  SizedBox(height: 24),
                  
                  // Book Room Button
                  CommonButtonWidget.button(
                    onTap: () => _bookRoom(controller),
                    text: 'Book Room',
                    buttonColor: redCA0,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: label,
          fontSize: 14,
          color: black2E2,
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: greyE9E),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: grey717,
                fontSize: 14,
                fontFamily: FontFamily.PoppinsRegular,
              ),
              prefixIcon: icon != null
                  ? Padding(
                padding: EdgeInsets.symmetric(vertical: maxLines > 1 ? 12 : 0),
                child: Icon(
                  icon,
                  color: grey717,
                  size: 20,
                ),
              )
                  : null,
              prefixIconConstraints: BoxConstraints(
                minWidth: icon != null ? 40 : 0,
                minHeight: 20,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: icon != null ? 0 : 0,
                vertical: maxLines > 1 ? 12 : 16,
              ),
              border: InputBorder.none,
              alignLabelWithHint: true,
            ),
            style: TextStyle(
              fontSize: 14,
              fontFamily: FontFamily.PoppinsRegular,
              color: black2E2,
            ),
            textAlignVertical: TextAlignVertical.center,
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsMedium(
          text: label,
          fontSize: 14,
          color: black2E2,
        ),
        SizedBox(height: 8),
        GestureDetector(
          onTap: () => _selectDate(context, controller, label),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyE9E),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today, color: grey717, size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    controller.text.isEmpty ? hint : controller.text,
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: FontFamily.PoppinsRegular,
                      color: controller.text.isEmpty ? grey717 : black2E2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPassengerForm({
    required PassengerFormData passenger,
    required int passengerNumber,
    required String passengerType,
    required pre_book_response.ValidationInfo validationInfo,
    required bool isLeadPassenger,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteF2F,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyE9E),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Passenger Header
          Row(
            children: [
              Expanded(
                child: CommonTextWidget.PoppinsBold(
                  text: '$passengerType $passengerNumber${isLeadPassenger ? ' (Lead Passenger)' : ''}',
                  fontSize: 18,
                  color: black2E2,
                ),
              ),
              const SizedBox(width: 8),
              SavedPassengerPickerButton(
                accentColor: redCA0,
                onSelected: (saved) {
                  final nameParts = resolvePassengerName(saved);
                  final isFemale =
                      (saved.gender ?? '').trim().toLowerCase().contains('female');
                  setState(() {
                    passenger.titleController.text = passenger.paxType == 1
                        ? (isFemale ? 'Mrs' : 'Mr')
                        : (isFemale ? 'Miss' : 'Master');
                    passenger.firstNameController.text = nameParts.firstName;
                    passenger.lastNameController.text = nameParts.lastName;
                    if (saved.age.trim().isNotEmpty) {
                      passenger.ageController.text = saved.age.trim();
                    }
                    if (saved.passportNumber.trim().isNotEmpty) {
                      passenger.passportNoController.text =
                          saved.passportNumber.trim();
                    }
                    if (isLeadPassenger &&
                        saved.mobileNumber.trim().isNotEmpty) {
                      phoneController.text = saved.mobileNumber.trim();
                    }
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 16),
          
          // Title
          _buildTextField(
            controller: passenger.titleController,
            label: 'Title',
            hint: passenger.paxType == 1 ? 'Mr/Mrs/Ms' : 'Master/Miss',
            icon: Icons.person,
          ),
          SizedBox(height: 12),
          
          // First Name
          _buildTextField(
            controller: passenger.firstNameController,
            label: 'First Name *',
            hint: 'Enter first name',
            icon: Icons.person_outline,
          ),
          SizedBox(height: 12),

          // Last Name
          _buildTextField(
            controller: passenger.lastNameController,
            label: 'Last Name *',
            hint: 'Enter last name',
            icon: Icons.person_outline,
          ),
          SizedBox(height: 12),
          
          // Age
          if(passenger.paxType == 2)
            _buildTextField(
              controller: passenger.ageController,
              label: 'Age *',
              hint: 'Enter age',
              icon: Icons.cake,
              keyboardType: TextInputType.number,
            ),
          
          // Passport Fields (Conditional)
          if (validationInfo.passportMandatory) ...[
            SizedBox(height: 16),
            CommonTextWidget.PoppinsSemiBold(
              text: 'Passport Information *',
              fontSize: 16,
              color: black2E2,
            ),
            SizedBox(height: 12),
            _buildTextField(
              controller: passenger.passportNoController,
              label: 'Passport Number *',
              hint: 'Enter passport number',
              icon: Icons.credit_card,
            ),
            SizedBox(height: 12),
            _buildDateField(
              controller: passenger.passportIssueDateController,
              label: 'Passport Issue Date *',
              hint: 'Select issue date',
            ),
            SizedBox(height: 12),
            _buildDateField(
              controller: passenger.passportExpDateController,
              label: 'Passport Expiry Date *',
              hint: 'Select expiry date',
            ),
          ],
          
          // PAN Field (Conditional - only for adults)
          if (validationInfo.panMandatory && passenger.paxType == 1) ...[
            SizedBox(height: 16),
            CommonTextWidget.PoppinsSemiBold(
              text: 'PAN Information *',
              fontSize: 16,
              color: black2E2,
            ),
            SizedBox(height: 12),
            _buildTextField(
              controller: passenger.panController,
              label: 'PAN Number *',
              hint: 'Enter PAN number',
              icon: Icons.badge,
            ),
          ],
        ],
      ),
    );
  }
}