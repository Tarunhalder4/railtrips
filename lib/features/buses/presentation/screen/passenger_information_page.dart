 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/utils/common_text_widget.dart';
import '../../data/models/seat_model.dart';
import '../../data/models/boarding_dropping_point_model.dart';
 import 'package:makeyourtripapp/app/theme/colors.dart';
 import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
 import 'package:makeyourtripapp/features/payments/main_payment_screen.dart';
 import 'package:makeyourtripapp/features/payments/booking_type_enum.dart';
 import '../../../flights/presentation/controller/user_profile_data_controller.dart';
 import 'package:makeyourtripapp/features/auth/email_phone_verify.dart';
 import '../../data/models/bus_booking_request.dart' as BookingRequest;
 import 'package:makeyourtripapp/core/storage/shared_pref.dart';
 import 'package:makeyourtripapp/core/widgets/utils/saved_passenger_dialog.dart';
 import 'package:makeyourtripapp/features/profile/data/passenger_model.dart';
 import 'package:makeyourtripapp/features/buses/presentation/screen/Seat/bus_seat_layout_response.dart' as SeatLayout;

class PassengerInformationPage extends StatefulWidget {
  final List<SelectedSeat> selectedSeats;
  final String busType;
  final String travelName;
  final String routeId;
  final BoardingPoint boardingPoint;
  final DroppingPoint droppingPoint;
  final String traceId;
  final String resultIndex;
  final String origin;
  final String destination;
  final String journeyDate;

  const PassengerInformationPage({
    Key? key,
    required this.selectedSeats,
    required this.busType,
    required this.travelName,
    required this.routeId,
    required this.boardingPoint,
    required this.droppingPoint,
    required this.traceId,
    required this.resultIndex,
    required this.origin,
    required this.destination,
    required this.journeyDate,
  }) : super(key: key);

  @override
  PassengerInformationPageState createState() =>
      PassengerInformationPageState();
}

class PassengerInformationPageState extends State<PassengerInformationPage> {
  final TextEditingController phoneController =
      TextEditingController(text: '9098111122');
  final TextEditingController emailController =
      TextEditingController(text: 'sumansarma@gmail.com');
  final RxString selectedState = 'Madhya Pradesh'.obs;

  // Controllers for each passenger
  late List<PassengerFormData> passengerForms;

  @override
  void initState() {
    super.initState();
    // Initialize form data for each seat
    passengerForms = widget.selectedSeats.map((seat) {
      return PassengerFormData(
        seatNumber: seat.seatNumber,
        seatType: seat.seatType,
        price: seat.price,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: black2E2),
          onPressed: () => Get.back(),
        ),
        title: Column(
          children: [
            CommonTextWidget.PoppinsBold(
              text: 'Passenger Information',
              color: black2E2,
              fontSize: 18,
            ),
            CommonTextWidget.PoppinsRegular(
              text:
                  '${widget.boardingPoint.name} → ${widget.droppingPoint.name}',
              color: grey717,
              fontSize: 14,
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Travel Details Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Bus operator name
                  CommonTextWidget.PoppinsRegular(
                    text: '${widget.travelName} (${widget.busType})',
                    fontSize: 14,
                    color: grey717,
                  ),
                  const SizedBox(height: 16),

                  // Departure and Arrival details
                  Row(
                    children: [
                      // Departure
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonTextWidget.PoppinsBold(
                              text:
                                  '${widget.journeyDate} · ${widget.boardingPoint.time}',
                              fontSize: 16,
                              color: black2E2,
                            ),
                            const SizedBox(height: 4),
                            CommonTextWidget.PoppinsRegular(
                              text: widget.boardingPoint.location,
                              fontSize: 12,
                              color: grey717,
                            ),
                          ],
                        ),
                      ),

                      // Arrow
                      Icon(Icons.arrow_forward, color: grey717, size: 20),

                      // Arrival
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CommonTextWidget.PoppinsBold(
                              text: widget.droppingPoint.time,
                              fontSize: 16,
                              color: black2E2,
                            ),
                            const SizedBox(height: 4),
                            CommonTextWidget.PoppinsRegular(
                              text: widget.droppingPoint.location,
                              fontSize: 12,
                              color: grey717,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Seat and View details row
                  Row(
                    children: [
                      // Seat info
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteF2F,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.accessible, color: grey717, size: 16),
                            const SizedBox(width: 4),
                            CommonTextWidget.PoppinsMedium(
                              text:
                                  '${widget.selectedSeats.length} Seat${widget.selectedSeats.length > 1 ? 's' : ''}',
                              fontSize: 12,
                              color: grey717,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Contact Details Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsBold(
                    text: 'Contact Details',
                    fontSize: 16,
                    color: black2E2,
                  ),

                  const SizedBox(height: 4),

                  CommonTextWidget.PoppinsRegular(
                    text: 'Ticket details will be sent to',
                    fontSize: 12,
                    color: grey717,
                  ),

                  const SizedBox(height: 16),

                  // Phone field
                  _buildInputField(
                    controller: phoneController,
                    hint: 'Phone Number',
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: 16),

                  // Email field
                  _buildInputField(
                    controller: emailController,
                    hint: 'Email Address',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 16),

                  // WhatsApp communication
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.chat,
                            color: const Color(0xFF25D366), size: 16),
                        const SizedBox(width: 8),
                        CommonTextWidget.PoppinsMedium(
                          text: 'WhatsApp communication enabled',
                          fontSize: 12,
                          color: const Color(0xFF25D366),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Passenger Details Cards - One for each seat
            ...List.generate(passengerForms.length, (index) {
              return _buildPassengerCard(index);
            }),

            const SizedBox(height: 100), // Space for bottom button
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: CommonButtonWidget.button(
            text: 'Continue to Payment',
            buttonColor: redCA0,
            onTap: _continueToPayment,
          ),
        ),
      ),
    );
  }

  Widget _buildPassengerCard(int index) {
    final passenger = passengerForms[index];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: 'Passenger ${index + 1}',
                      fontSize: 16,
                      color: black2E2,
                    ),
                    const SizedBox(height: 4),
                    CommonTextWidget.PoppinsRegular(
                      text: 'Seat ${passenger.seatNumber}, ${passenger.seatType}',
                      fontSize: 12,
                      color: grey717,
                    ),
                  ],
                ),
              ),
              SavedPassengerPickerButton(
                accentColor: redCA0,
                onSelected: (PassengerModel saved) {
                  final nameParts = resolvePassengerName(saved);
                  final genderLower = (saved.gender ?? '').trim().toLowerCase();
                  passenger.firstNameController.text = nameParts.firstName;
                  passenger.lastNameController.text = nameParts.lastName;
                  if (saved.age.trim().isNotEmpty) {
                    passenger.ageController.text = saved.age.trim();
                  }
                  if (index == 0 && saved.mobileNumber.trim().isNotEmpty) {
                    phoneController.text = saved.mobileNumber.trim();
                  }
                  if (genderLower.contains('female')) {
                    passenger.selectedGender.value = 'Female';
                  } else if (genderLower.contains('male')) {
                    passenger.selectedGender.value = 'Male';
                  }
                },
              ),
            ],
          ),

          const SizedBox(height: 16),

          // First Name field
          _buildInputField(
            controller: passenger.firstNameController,
            hint: 'First Name',
            icon: Icons.person,
          ),

          const SizedBox(height: 16),

          // Last Name field
          _buildInputField(
            controller: passenger.lastNameController,
            hint: 'Last Name',
            icon: Icons.person_outline,
          ),

          const SizedBox(height: 16),

          // Age field
          _buildInputField(
            controller: passenger.ageController,
            hint: 'Age',
            icon: Icons.cake,
            keyboardType: TextInputType.number,
          ),

          const SizedBox(height: 16),

          // Gender selection
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextWidget.PoppinsMedium(
                text: 'Gender',
                fontSize: 14,
                color: black2E2,
              ),
              const SizedBox(height: 8),
              Obx(() => Row(
                    children: [
                      _buildGenderOption(passenger, 'Male', Icons.male),
                      const SizedBox(width: 16),
                      _buildGenderOption(passenger, 'Female', Icons.female),
                    ],
                  )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: grey717,
          fontSize: 14,
          fontFamily: 'Poppins',
        ),
        prefixIcon: Icon(icon, color: grey717, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: greyE9E),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: greyE9E),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: redCA0),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildGenderOption(
      PassengerFormData passenger, String gender, IconData icon) {
    final isSelected = passenger.selectedGender.value == gender;
    return GestureDetector(
      onTap: () => passenger.selectedGender.value = gender,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? redCA0 : greyE9E,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? redCA0 : grey717,
              size: 16,
            ),
            const SizedBox(width: 8),
            Icon(icon, color: isSelected ? redCA0 : grey717, size: 16),
            const SizedBox(width: 4),
            CommonTextWidget.PoppinsMedium(
              text: gender,
              fontSize: 14,
              color: isSelected ? redCA0 : grey717,
            ),
          ],
        ),
      ),
    );
  }

  void _continueToPayment() {
    // Validate form
    bool isValid = true;
    String errorMessage = '';

    // Helper method to get Price from seatDetail
    BookingRequest.Price _getPriceFromSeatDetail(SelectedSeat seat) {
      // If seatDetail exists and has price information, use it
      if (seat.seatDetail != null) {
        try {
          // Try to access price from seatDetail
          // seatDetail is of type SeatDetail from bus_seat_layout_response.dart
          dynamic seatDetail = seat.seatDetail;
          if (seatDetail is SeatLayout.SeatDetail && seatDetail.price != null) {
            // Convert Price from SeatDetail to Price for BusBookingRequest
            final sourcePrice = seatDetail.price;
            
            // Debug: Print the actual prices being used
            print("=== Price Debug for Seat ${seat.seatNumber} ===");
            print("PublishedPrice: ${sourcePrice.publishedPrice}");
            print("PublishedPriceRoundedOff: ${sourcePrice.publishedPriceRoundedOff}");
            print("OfferedPrice: ${sourcePrice.offeredPrice}");
            print("BasePrice: ${sourcePrice.basePrice}");
            
            // Note: bus_seat_layout_response Price doesn't have serviceTax, so use 0.0
            final bookingPrice = BookingRequest.Price(
              currencyCode: sourcePrice.currencyCode,
              basePrice: sourcePrice.basePrice,
              tax: sourcePrice.tax,
              otherCharges: sourcePrice.otherCharges,
              discount: sourcePrice.discount,
              publishedPrice: sourcePrice.publishedPrice, // This is the key field - use actual publishedPrice
              publishedPriceRoundedOff: sourcePrice.publishedPriceRoundedOff,
              offeredPrice: sourcePrice.offeredPrice,
              offeredPriceRoundedOff: sourcePrice.offeredPriceRoundedOff,
              agentCommission: sourcePrice.agentCommission,
              tds: sourcePrice.tds,
              agentMarkUp: sourcePrice.agentMarkUp,
              serviceTax: 0.0, // Not available in source Price, default to 0.0
              gst: BookingRequest.Gst(
                cgstAmount: sourcePrice.gst.cgstAmount,
                cgstRate: sourcePrice.gst.cgstRate,
                cessAmount: sourcePrice.gst.cessAmount,
                cessRate: sourcePrice.gst.cessRate,
                igstAmount: sourcePrice.gst.igstAmount,
                igstRate: sourcePrice.gst.igstRate,
                sgstAmount: sourcePrice.gst.sgstAmount,
                sgstRate: sourcePrice.gst.sgstRate,
                taxableAmount: sourcePrice.gst.taxableAmount,
              ),
            );
            
            print("Created BookingRequest.Price with publishedPrice: ${bookingPrice.publishedPrice}");
            print("=========================================");
            
            return bookingPrice;
          }
        } catch (e) {
          print("Error extracting price from seatDetail: $e");
          print("Stack trace: ${StackTrace.current}");
        }
      }
      
      // Fallback: create Price object from seat.price (should not happen in normal flow)
      return BookingRequest.Price(
        currencyCode: "INR",
        basePrice: seat.price,
        tax: 0.0,
        otherCharges: 0.0,
        discount: 0.0,
        publishedPrice: seat.price,
        publishedPriceRoundedOff: seat.price,
        offeredPrice: seat.price,
        offeredPriceRoundedOff: seat.price,
        agentCommission: 0.0,
        tds: 0.0,
        agentMarkUp: 0.0,
        serviceTax: 0.0,
        gst: BookingRequest.Gst(
          cgstAmount: 0.0,
          cgstRate: 0.0,
          cessAmount: 0.0,
          cessRate: 0.0,
          igstAmount: 0.0,
          igstRate: 0.0,
          sgstAmount: 0.0,
          sgstRate: 0.0,
          taxableAmount: 0.0,
        ),
      );
    }

    // Validate contact details
    if (phoneController.text.isEmpty || emailController.text.isEmpty) {
      isValid = false;
      errorMessage = 'Please fill contact details';
    }

    // Validate passenger details
    for (int i = 0; i < passengerForms.length; i++) {
      final passenger = passengerForms[i];
      if (passenger.firstNameController.text.isEmpty ||
          passenger.lastNameController.text.isEmpty ||
          passenger.ageController.text.isEmpty ||
          passenger.selectedGender.value.isEmpty) {
        isValid = false;
        errorMessage = 'Please fill all passenger ${i + 1} details';
        break;
      }
    }

    if (!isValid) {
      Get.snackbar(
        'Error',
        errorMessage,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
      return;
    }

    // Update selectedSeats with passenger information
    List<SelectedSeat> updatedSeats = [];
    for (int i = 0; i < widget.selectedSeats.length; i++) {
      final seat = widget.selectedSeats[i];
      final passenger = passengerForms[i];

      // Get first and last name separately
      String firstName = passenger.firstNameController.text.trim();
      String lastName = passenger.lastNameController.text.trim();
      String fullName = '$firstName $lastName';

      updatedSeats.add(SelectedSeat(
        seatNumber: seat.seatNumber,
        seatType: seat.seatType,
        price: seat.price,
        passengerName: fullName,
        firstName: firstName,
        lastName: lastName,
        gender: passenger.selectedGender.value,
        age: int.tryParse(passenger.ageController.text) ?? 0,
        seatDetail: seat.seatDetail, // Preserve the SeatDetail object
      ));
    }

    // Calculate total price
    double totalPrice = updatedSeats.fold(0.0, (sum, seat) => sum + seat.price);

    // Create BusBookingRequest for payment screen
    // Note: We'll create a basic structure - full booking will be done after payment
    final busBookingRequest = BookingRequest.BusBookingRequest(
      agentId: SharedPref.agentId,
      refNum: "",
      traceId: widget.traceId,
      resultIndex: widget.resultIndex,
      boardingPointId: widget.boardingPoint.id,
      droppingPointId: widget.droppingPoint.id,
      origin: widget.origin,
      destination: widget.destination,
      journeyDate: widget.journeyDate,
      responseType: "3",
      passenger: updatedSeats.map((seat) {
        // Get seatIndex from seatDetail if available, otherwise use seatNumber
        String seatIndexValue = seat.seatNumber;
        if (seat.seatDetail != null && seat.seatDetail is SeatLayout.SeatDetail) {
          final seatDetail = seat.seatDetail as SeatLayout.SeatDetail;
          seatIndexValue = seatDetail.seatIndex.toString();
          print("Using seatIndex from seatDetail: $seatIndexValue (seatName: ${seatDetail.seatName})");
        }
        
        final price = _getPriceFromSeatDetail(seat);
        
        return BookingRequest.Passenger(
          title: seat.gender == "Male" || seat.gender == "1" ? "Mr" : "Mrs",
          firstName: seat.firstName,
          lastName: seat.lastName,
          age: seat.age,
          gender: seat.gender == "Male" || seat.gender == "1" ? 1 : 2,
          address: "",
          phoneno: phoneController.text,
          email: emailController.text,
          idType: "1",
          idNumber: "1234",
          leadPassenger: updatedSeats.indexOf(seat) == 0,
          passengerId: updatedSeats.indexOf(seat) + 1,
          seat: BookingRequest.Seat(
            seatIndex: seatIndexValue,
            price: price,
          ),
        );
      }).toList(),
    );

    // Check if user is logged in before navigating to payment
    final userProfileController = Get.find<UserProfileDataController>();
    if (userProfileController.userId.isNotEmpty) {
      // Navigate to Main Payment Screen
      Get.to(() => MainPaymentScreen(
            bookingRequest: busBookingRequest,
            bookingType: BookingType.bus,
            totalAmount: totalPrice,
          ));
    } else {
      // Navigate to login screen if user is not logged in
      Get.to(() => EmailPhoneVerifyScreen());
    }

    // Alternative: Use Razorpay (commented out)
    // Get.to(() => BusRazorpayIntegration(
    //       price: totalPrice,
    //       selectedSeats: updatedSeats,
    //       busType: widget.busType,
    //       travelName: widget.travelName,
    //       routeId: widget.routeId,
    //       boardingPoint: widget.boardingPoint,
    //       droppingPoint: widget.droppingPoint,
    //       traceId: widget.traceId,
    //       resultIndex: widget.resultIndex,
    //       origin: widget.origin,
    //       destination: widget.destination,
    //       journeyDate: widget.journeyDate,
    //       contactPhone: phoneController.text,
    //       contactEmail: emailController.text,
    //     ));
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    for (var passenger in passengerForms) {
      passenger.firstNameController.dispose();
      passenger.lastNameController.dispose();
      passenger.ageController.dispose();
    }
    super.dispose();
  }
}

// Helper class to store passenger form data
class PassengerFormData {
  final String seatNumber;
  final String seatType;
  final double price;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController ageController;
  final RxString selectedGender;

  PassengerFormData({
    required this.seatNumber,
    required this.seatType,
    required this.price,
  })  : firstNameController = TextEditingController(),
        lastNameController = TextEditingController(),
        ageController = TextEditingController(),
        selectedGender = ''.obs;
}
