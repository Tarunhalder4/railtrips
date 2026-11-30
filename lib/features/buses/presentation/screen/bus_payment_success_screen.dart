import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/network/bus_api.dart';
import 'package:makeyourtripapp/core/utils/utills.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/widgets/utils/common_text_widget.dart';
import '../../data/models/book_ticket_response.dart';
import '../../data/models/bus_booking_request.dart';
import '../../data/models/bus_hold_seat_responce.dart';
import '../../../../core/widgets/utils/common_button_widget.dart';
import '../../data/models/boarding_dropping_point_model.dart';
import 'Seat/bus_seat_layout_response.dart' as SeatLayoutModel;
import '../../../../core/widgets/navigationBar/navigation_screen.dart';
import '../../../../core/storage/shared_pref.dart';

// Helper class to combine SeatDetail with passenger information
class SeatWithPassenger {
  final SeatLayoutModel.SeatDetail seatDetail;
  final String passengerName;
  final String firstName;
  final String lastName;
  final String gender;
  final int age;

  SeatWithPassenger({
    required this.seatDetail,
    required this.passengerName,
    this.firstName = '',
    this.lastName = '',
    required this.gender,
    required this.age,
  });
}

class BusPaymentSuccessScreen extends StatefulWidget {
  final bool isSuccess;
  final double price;
  final List<SeatLayoutModel.SeatDetail> selectedSeats;
  final Map<int, Map<String, dynamic>>? passengerInfoMap; // Map of seatIndex to passenger info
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
  final String contactPhone;
  final String contactEmail;

  BusPaymentSuccessScreen({
    required this.isSuccess,
    required this.price,
    required this.selectedSeats,
    this.passengerInfoMap,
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
    required this.contactPhone,
    required this.contactEmail,
  });

  @override
  State<BusPaymentSuccessScreen> createState() =>
      _BusPaymentSuccessScreenState();
}

class _BusPaymentSuccessScreenState extends State<BusPaymentSuccessScreen> {
  bool _isBookingInProgress = true;
  bool _isBookingSuccess = false;
  String _bookingId = '';
  String _pnr = '';
  String _errorMessage = '';
  BookTicketResponse? _bookingResponse; // Store full API response

  @override
  void initState() {
    super.initState();
    if (widget.isSuccess) {
      _bookBusTicket();
    } else {
      setState(() {
        _isBookingInProgress = false;
        _isBookingSuccess = false;
      });
    }
  }

  Future<void> _bookBusTicket() async {
    try {
      setState(() {
        _isBookingInProgress = true;
        _isBookingSuccess = false;
      });

      // Prepare passenger data from selectedSeats with actual passenger information
      List<Passenger> passengers = [];

      for (int i = 0; i < widget.selectedSeats.length; i++) {
        final seatDetail = widget.selectedSeats[i];
        
        // Get passenger info from map or use defaults
        final passengerInfo = widget.passengerInfoMap?[seatDetail.seatIndex] ?? {};
        final passengerName = passengerInfo['passengerName'] ?? 'Passenger ${i + 1}';
        final firstName = passengerInfo['firstName'] ?? passengerName.split(' ').first;
        final lastName = passengerInfo['lastName'] ?? (passengerName.split(' ').length > 1 ? passengerName.split(' ').last : '');
        final gender = passengerInfo['gender'] ?? 'Male';
        final age = passengerInfo['age'] ?? 25;

        // Determine gender (1 for Male, 2 for Female)
        int genderCode = gender.toLowerCase() == 'male' ? 1 : 2;

        // Get actual pricing from SeatDetail
        final apiPrice = seatDetail.price;

        // Convert API Price to BusBookingRequest Price
        Price seatPrice = Price(
          currencyCode: apiPrice.currencyCode,
          basePrice: apiPrice.basePrice,
          tax: apiPrice.tax,
          otherCharges: apiPrice.otherCharges,
          discount: apiPrice.discount,
          publishedPrice: apiPrice.publishedPrice,
          publishedPriceRoundedOff: apiPrice.publishedPriceRoundedOff,
          offeredPrice: apiPrice.offeredPrice,
          offeredPriceRoundedOff: apiPrice.offeredPriceRoundedOff,
          agentCommission: apiPrice.agentCommission,
          tds: apiPrice.tds,
          agentMarkUp: apiPrice.agentMarkUp,
          serviceTax: 0,
          gst: Gst(
            cgstAmount: apiPrice.gst.cgstAmount,
            cgstRate: apiPrice.gst.cgstRate,
            cessAmount: apiPrice.gst.cessAmount,
            cessRate: apiPrice.gst.cessRate,
            igstAmount: apiPrice.gst.igstAmount,
            igstRate: apiPrice.gst.igstRate,
            sgstAmount: apiPrice.gst.sgstAmount,
            sgstRate: apiPrice.gst.sgstRate,
            taxableAmount: apiPrice.gst.taxableAmount,
          ),
        );

        passengers.add(Passenger(
          title: gender.toLowerCase() == 'male' ? "Mr" : "Ms",
          firstName: firstName,
          lastName: lastName,
          age: age,
          gender: genderCode,
          address: "Address",
          phoneno: widget.contactPhone,
          email: widget.contactEmail,
          idType: "",
          idNumber: "",
          leadPassenger: i == 0,
          passengerId: 0,
          seat: Seat(
            seatIndex: seatDetail.seatIndex.toString(),
            price: seatPrice,
          ),
        ));
      }

      // Build complete BusBookingRequest
      BusBookingRequest busBookingRequest = BusBookingRequest(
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
        passenger: passengers,
      );
      // OPTIONAL: Hold seat before booking (recommended for better seat availability)
      Map<String, dynamic> holdSeatResponse =
          await BusApi.holdSeat(busBookingRequest: busBookingRequest);

      BusHoldSeatResponse busHoldSeatResponse =
          BusHoldSeatResponse.fromJson(holdSeatResponse);

      if (busHoldSeatResponse.blockResult?.responseStatus == 1) {
        // Create new booking request with refNum from hold seat response
        busBookingRequest.refNum = busHoldSeatResponse.refNum ?? "";

        // Call bus booking API
        Map<String, dynamic> bookingResponse = await BusApi.bookTicket(
            busBookingRequest: busBookingRequest);

        BookTicketResponse response =
            BookTicketResponse.fromJson(bookingResponse);
        // Parse the response
        
        // Print full API response for debugging
        print("tarun Full Booking API Response: ${bookingResponse.toString()}");
        print("tarun BookResult: ${response.bookResult?.toJson()}");

        if (response.bookResult?.responseStatus == 1) {
          // Booking successful
          setState(() {
            _isBookingInProgress = false;
            _isBookingSuccess = true;
            _bookingResponse = response; // Store full response
            _bookingId = response.bookResult?.invoiceNumber ?? '';
            _pnr = response.bookResult?.ticketNo ?? response.bookResult?.travelOperatorPNR ?? '';
            _errorMessage = '';
          });
          print("tarun Booking Success - PNR: $_pnr, Booking ID: $_bookingId");
          print("tarun Invoice Amount: ${response.bookResult?.invoiceAmount}");
          print("tarun Bus Booking Status: ${response.bookResult?.busBookingStatus}");
          print("tarun Trace ID: ${response.bookResult?.traceId}");
        } else {
          // Booking failed - show error message
          String errorMsg = response.bookResult?.error?.errorMessage ?? 
                           'Booking failed. Please try again.';
          setState(() {
            _isBookingInProgress = false;
            _isBookingSuccess = false;
            _errorMessage = errorMsg;
          });
          print("tarun Booking Failed: $errorMsg");
        }
      } else {
        // Hold seat failed
        String errorMsg = busHoldSeatResponse.blockResult?.error?.errorMessage ?? 
                         'Failed to hold seat. Please try again.';
        setState(() {
          _isBookingInProgress = false;
          _isBookingSuccess = false;
          _errorMessage = errorMsg;
        });
        print("tarun Hold Seat Failed: $errorMsg");
      }
    } catch (e) {
      print("tarun Bus booking error: $e");
      setState(() {
        _isBookingInProgress = false;
        _isBookingSuccess = false;
        _errorMessage = 'An error occurred: ${e.toString()}';
      });
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: CommonTextWidget.PoppinsMedium(
            text: "$label:",
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: CommonTextWidget.PoppinsBold(
            text: value,
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  void _navigateBackToHome() {
    // Navigate to home screen and remove all previous routes
    Get.offAll(() => NavigationScreen());
  }

  void _showBookingDetails() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: CommonTextWidget.PoppinsBold(
            text: "Booking Details",
            fontSize: 18,
            color: black2E2,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextWidget.PoppinsRegular(
                text: "Your bus ticket has been successfully booked!",
                fontSize: 16,
                color: black2E2,
              ),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: "Booking Details:",
                      fontSize: 14,
                      color: Colors.green.shade800,
                    ),
                    SizedBox(height: 8),
                    if (_pnr.isNotEmpty) ...[
                      CommonTextWidget.PoppinsMedium(
                        text: "PNR: $_pnr",
                        fontSize: 12,
                        color: black2E2,
                      ),
                    ],
                    if (_bookingId.isNotEmpty) ...[
                      CommonTextWidget.PoppinsMedium(
                        text: "Booking ID: $_bookingId",
                        fontSize: 12,
                        color: black2E2,
                      ),
                    ],
                    CommonTextWidget.PoppinsMedium(
                      text: "Bus: ${widget.travelName}",
                      fontSize: 12,
                      color: black2E2,
                    ),
                    CommonTextWidget.PoppinsMedium(
                      text:
                          "Route: ${widget.boardingPoint.name} → ${widget.droppingPoint.name}",
                      fontSize: 12,
                      color: black2E2,
                    ),
                    CommonTextWidget.PoppinsMedium(
                      text:
                          "Seats: ${widget.selectedSeats.map((s) => s.seatName).join(', ')}",
                      fontSize: 12,
                      color: black2E2,
                    ),
                    CommonTextWidget.PoppinsMedium(
                      text:
                          "Passengers: ${widget.selectedSeats.map((s) => widget.passengerInfoMap?[s.seatIndex]?['passengerName'] ?? 'Passenger').join(', ')}",
                      fontSize: 12,
                      color: black2E2,
                    ),
                    CommonTextWidget.PoppinsMedium(
                      text: "Journey Date: ${widget.journeyDate}",
                      fontSize: 12,
                      color: black2E2,
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: CommonTextWidget.PoppinsMedium(
                text: "OK",
                fontSize: 14,
                color: redCA0,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isSuccess ? Colors.green : Colors.red,
      appBar: AppBar(
        backgroundColor: widget.isSuccess ? Colors.green : Colors.red,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () {
            _navigateBackToHome();
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isBookingInProgress) ...[
                // Show loading state
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 3,
                ),
                SizedBox(height: 20),
                CommonTextWidget.PoppinsBold(
                  text: "Processing your booking...",
                  fontSize: 18,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                CommonTextWidget.PoppinsRegular(
                  text: "Please wait while we confirm your bus booking.",
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ] else ...[
                // Show success/error state
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: Icon(
                    _isBookingSuccess ? Icons.check_circle : Icons.error,
                    color: _isBookingSuccess ? Colors.green : Colors.red,
                    size: 80,
                  ),
                ),
                SizedBox(height: 20),
                CommonTextWidget.PoppinsBold(
                  text: _isBookingSuccess
                      ? "Ticket Book Successful!"
                      : "Ticket Book Failed!",
                  fontSize: 24,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                CommonTextWidget.PoppinsRegular(
                  text: _isBookingSuccess
                      ? "Hooray! You Ticket have been booked."
                      : (_errorMessage.isNotEmpty 
                          ? _errorMessage 
                          : "Oops! You Ticket have been booked failed."),
                  fontSize: 16,
                  color: Colors.white,
                ),
                // Display API Response Details
                if (_isBookingSuccess && _bookingResponse != null) ...[
                  SizedBox(height: 30),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTextWidget.PoppinsBold(
                          text: "Booking Information",
                          fontSize: 18,
                          color: Colors.white,
                        ),
                        SizedBox(height: 15),
                        if (_pnr.isNotEmpty) ...[
                          _buildInfoRow("PNR Number", _pnr),
                          SizedBox(height: 10),
                        ],
                        if (_bookingId.isNotEmpty) ...[
                          _buildInfoRow("Booking ID", _bookingId),
                          SizedBox(height: 10),
                        ],
                        if (_bookingResponse!.bookResult?.invoiceAmount != null) ...[
                          _buildInfoRow("Invoice Amount", "₹${_bookingResponse!.bookResult!.invoiceAmount}"),
                          SizedBox(height: 10),
                        ],
                        if (_bookingResponse!.bookResult?.busBookingStatus != null) ...[
                          _buildInfoRow("Booking Status", _bookingResponse!.bookResult!.busBookingStatus ?? ''),
                          SizedBox(height: 10),
                        ],
                        if (_bookingResponse!.bookResult?.traceId != null) ...[
                          _buildInfoRow("Trace ID", _bookingResponse!.bookResult!.traceId ?? ''),
                        ],
                      ],
                    ),
                  ),
                ],
                SizedBox(height: 30),
                CommonTextWidget.PoppinsBold(
                  text: "AMOUNT PAID",
                  fontSize: 16,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                CommonTextWidget.PoppinsBold(
                  text: "₹${widget.price}",
                  fontSize: 28,
                  color: Colors.white,
                ),
                SizedBox(height: 30),
                if (_isBookingSuccess) ...[
                  Container(
                    width: screenWidth(context),
                    margin: EdgeInsets.symmetric(horizontal: screenWidth(context)*0.2),
                    child: CommonButtonWidget.button(
                      text: 'View Booking Details',
                      buttonColor: Colors.green.shade400,
                      onTap: _showBookingDetails,
                    ),
                  ),
                  SizedBox(height: 10),
                ],
                Container(
                  width: screenWidth(context),
                  margin: EdgeInsets.symmetric(horizontal: screenWidth(context)*0.2),
                  child: CommonButtonWidget.button(
                    text: 'DONE',
                    buttonColor: Colors.green.shade800,
                    onTap: _navigateBackToHome,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
