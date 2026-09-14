import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/BusScreens/bus_payment_success_screen.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../Constants/colors.dart';
import '../Model/BusModel/seat_model.dart';
import '../Model/BusModel/boarding_dropping_point_model.dart';
import '../NetWork/ApiCalling/razorpay_api.dart';
import '../BusScreens/Seat/bus_seat_layout_response.dart' as SeatLayoutModel;

class BusRazorpayIntegration extends StatefulWidget {
  final double price;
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
  final String contactPhone;
  final String contactEmail;

  BusRazorpayIntegration({
    required this.price,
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
    required this.contactPhone,
    required this.contactEmail,
  });

  @override
  BusRazorpayIntegrationState createState() => BusRazorpayIntegrationState();
}

class BusRazorpayIntegrationState extends State<BusRazorpayIntegration> {
  late Razorpay _razorpay;

  double price = 0.0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    price = widget.price;
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear(); // Clean up the Razorpay instance
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Convert SelectedSeat to SeatDetail and create passenger info map
    List<SeatLayoutModel.SeatDetail> seatDetails = [];
    Map<int, Map<String, dynamic>> passengerInfoMap = {};
    
    for (var selectedSeat in widget.selectedSeats) {
      if (selectedSeat.seatDetail != null && 
          selectedSeat.seatDetail is SeatLayoutModel.SeatDetail) {
        final seatDetail = selectedSeat.seatDetail as SeatLayoutModel.SeatDetail;
        seatDetails.add(seatDetail);
        passengerInfoMap[seatDetail.seatIndex] = {
          'passengerName': selectedSeat.passengerName,
          'firstName': selectedSeat.firstName,
          'lastName': selectedSeat.lastName,
          'gender': selectedSeat.gender,
          'age': selectedSeat.age,
        };
      }
    }
    
    // Handle successful payment
    Get.to(() => BusPaymentSuccessScreen(
          isSuccess: true,
          price: price,
          selectedSeats: seatDetails,
          passengerInfoMap: passengerInfoMap,
          busType: widget.busType,
          travelName: widget.travelName,
          routeId: widget.routeId,
          boardingPoint: widget.boardingPoint,
          droppingPoint: widget.droppingPoint,
          traceId: widget.traceId,
          resultIndex: widget.resultIndex,
          origin: widget.origin,
          destination: widget.destination,
          journeyDate: widget.journeyDate,
          contactPhone: widget.contactPhone,
          contactEmail: widget.contactEmail,
        ));
    print("Payment Success: ${response.paymentId}");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Convert SelectedSeat to SeatDetail and create passenger info map
    List<SeatLayoutModel.SeatDetail> seatDetails = [];
    Map<int, Map<String, dynamic>> passengerInfoMap = {};
    
    for (var selectedSeat in widget.selectedSeats) {
      if (selectedSeat.seatDetail != null && 
          selectedSeat.seatDetail is SeatLayoutModel.SeatDetail) {
        final seatDetail = selectedSeat.seatDetail as SeatLayoutModel.SeatDetail;
        seatDetails.add(seatDetail);
        passengerInfoMap[seatDetail.seatIndex] = {
          'passengerName': selectedSeat.passengerName,
          'firstName': selectedSeat.firstName,
          'lastName': selectedSeat.lastName,
          'gender': selectedSeat.gender,
          'age': selectedSeat.age,
        };
      }
    }

    Get.to(() => BusPaymentSuccessScreen(
          isSuccess: false,
          price: price,
          selectedSeats: seatDetails,
          passengerInfoMap: passengerInfoMap,
          busType: widget.busType,
          travelName: widget.travelName,
          routeId: widget.routeId,
          boardingPoint: widget.boardingPoint,
          droppingPoint: widget.droppingPoint,
          traceId: widget.traceId,
          resultIndex: widget.resultIndex,
          origin: widget.origin,
          destination: widget.destination,
          journeyDate: widget.journeyDate,
          contactPhone: widget.contactPhone,
          contactEmail: widget.contactEmail,
        ));
    print("Payment Error: ${response.code} - ${response.message}");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Handle external wallet selection
    print("External Wallet: ${response.walletName}");
  }

  Future<void> openCheckout() async {
    // if (isLoading) return;
    //
    // setState(() {
    //   isLoading = true;
    // });
    //
    // try {
    //   // Create Razorpay order
    //   final amountInPaise = (price * 100).toInt();
    //   final receipt = "receipt#1";
    //
    //   final orderResponse = await RazorpayApi.createOrder(
    //     amount: amountInPaise,
    //     currency: "INR",
    //     receipt: receipt,
    //     notes: {
    //       "traceId": widget.traceId,
    //       "routeId": widget.routeId,
    //       "travelName": widget.travelName,
    //     },
    //   );
    //
    //   if (orderResponse.data?.orderId == null) {
    //     Get.snackbar(
    //       'Error',
    //       'Failed to create order',
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.red.shade400,
    //       colorText: Colors.white,
    //     );
    //     setState(() {
    //       isLoading = false;
    //     });
    //     return;
    //   }
    //
    //   var options = {
    //     'key': SharedPref.RAZORPAY_KEYS ,
    //     'amount': amountInPaise,
    //     'currency': orderResponse.data!.currency,
    //     'name': 'GoToTrip Bus Booking',
    //     'order_id': orderResponse.data!.orderId,
    //     'description': 'Bus ticket booking for ${widget.travelName}',
    //     'timeout': 120,
    //     'prefill': {
    //       'contact': widget.contactPhone,
    //       'email': widget.contactEmail
    //     }
    //   };
    //
    //   try {
    //     _razorpay.open(options);
    //   } catch (e) {
    //     print("tarun Error: $e");
    //   }
    //
    // } catch (e) {
    //   print("Error creating order: $e");
    //   Get.snackbar(
    //     'Error',
    //     'Failed to create payment order: ${e.toString()}',
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.red.shade400,
    //     colorText: Colors.white,
    //   );
    // } finally {
    //   setState(() {
    //     isLoading = false;
    //   });
    // }

    ////////// use for by pass payment
    // Convert SelectedSeat to SeatDetail and create passenger info map
    List<SeatLayoutModel.SeatDetail> seatDetails = [];
    Map<int, Map<String, dynamic>> passengerInfoMap = {};
    
    for (var selectedSeat in widget.selectedSeats) {
      if (selectedSeat.seatDetail != null && 
          selectedSeat.seatDetail is SeatLayoutModel.SeatDetail) {
        final seatDetail = selectedSeat.seatDetail as SeatLayoutModel.SeatDetail;
        seatDetails.add(seatDetail);
        passengerInfoMap[seatDetail.seatIndex] = {
          'passengerName': selectedSeat.passengerName,
          'firstName': selectedSeat.firstName,
          'lastName': selectedSeat.lastName,
          'gender': selectedSeat.gender,
          'age': selectedSeat.age,
        };
      }
    }
    
    // Handle successful payment
    Get.to(() => BusPaymentSuccessScreen(
      isSuccess: true,
      price: price,
      selectedSeats: seatDetails,
      passengerInfoMap: passengerInfoMap,
      busType: widget.busType,
      travelName: widget.travelName,
      routeId: widget.routeId,
      boardingPoint: widget.boardingPoint,
      droppingPoint: widget.droppingPoint,
      traceId: widget.traceId,
      resultIndex: widget.resultIndex,
      origin: widget.origin,
      destination: widget.destination,
      journeyDate: widget.journeyDate,
      contactPhone: widget.contactPhone,
      contactEmail: widget.contactEmail,
    ));


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: redCA0,
        centerTitle: true,
        title: Text(
          'Payment',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 5), // Takes 5 portions of the space
            Icon(
              Icons.directions_bus,
              size: 80,
              color: redCA0,
            ),
            SizedBox(height: 20),
            Text(
              "₹$price",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: black2E2,
              ),
            ),
            SizedBox(height: 10),
            Text(
              widget.travelName,
              style: TextStyle(
                fontSize: 16,
                color: grey717,
              ),
            ),
            Text(
              "${widget.boardingPoint.name} → ${widget.droppingPoint.name}",
              style: TextStyle(
                fontSize: 14,
                color: grey717,
              ),
            ),
            Spacer(flex: 1), // Takes 1 portion of the space
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: isLoading ? null : () {
                  openCheckout();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: redCA0,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  disabledBackgroundColor: Colors.grey,
                ),
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Pay Now',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            Spacer(flex: 5), // Takes 5 portions of the space
          ],
        ),
      ),
    );
  }
}
