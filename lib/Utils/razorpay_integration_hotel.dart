import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/HotelScreen/payment_success_screen_hotel.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/hotel_api.dart';
import 'package:makeyourtripapp/Model/HotelModel/RequestModel/hotel_book_request.dart';
import 'package:makeyourtripapp/Model/HotelModel/ResponseModel/hotel_book_response.dart';
import 'package:makeyourtripapp/NetWork/app_exception.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../NetWork/ApiCalling/razorpay_api.dart';

class RazorpayIntegrationHotel extends StatefulWidget {
  final double price;
  final String bookingCode;
  final HotelBookRequest hotelBookRequest;

  RazorpayIntegrationHotel({
    required this.price,
    required this.bookingCode,
    required this.hotelBookRequest,
  });

  @override
  _RazorpayIntegrationHotelState createState() => _RazorpayIntegrationHotelState();
}

class _RazorpayIntegrationHotelState extends State<RazorpayIntegrationHotel> {
  late Razorpay _razorpay;
  BuildContext? _loadingDialogContext;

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

  Future<void> _handlePaymentSuccess() async {
    //print("Payment Success: ${response.paymentId}");
    print("tarun booking ho rha hai...");
    // Show loading dialog
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext loadingDialogContext) {
        _loadingDialogContext = loadingDialogContext;
        return Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: redCA0),
                SizedBox(height: 16),
                Text(
                  'Processing your booking...',
                  style: TextStyle(fontSize: 14, color: black2E2),
                ),
              ],
            ),
          ),
        );
      },
    );

    try {
      // Call book API after payment success
      final bookingResponse = await HotelApi.book(widget.hotelBookRequest);
      
      // Close loading dialog
      if (_loadingDialogContext != null && Navigator.of(_loadingDialogContext!).canPop()) {
        Navigator.of(_loadingDialogContext!).pop();
        _loadingDialogContext = null;
      }
      
      // Show booking response dialog
      _showBookingResponseDialog(bookingResponse);
      
    } catch (e) {
      // Close loading dialog
      if (_loadingDialogContext != null && Navigator.of(_loadingDialogContext!).canPop()) {
        Navigator.of(_loadingDialogContext!).pop();
        _loadingDialogContext = null;
      }
      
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
      
      // Show error dialog
      showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text('Booking Error'),
            content: Text(errorMsg),
            actions: [
              TextButton(
                onPressed: () {
                  // Close the dialog using the dialog context
                  Navigator.of(dialogContext).pop();
                  Get.back();
                  Get.back();
                  Get.back();
                  Get.back();
                  Get.back();
                },
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  void _showBookingResponseDialog(HotelBookResponse response) {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                response.status.code == '200' ? Icons.check_circle : Icons.error,
                color: response.status.code == '200' ? green00A : redCA0,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  response.status.code == '200' ? 'Booking Successful' : 'Booking Failed',
                  style: TextStyle(
                    color: response.status.code == '200' ? green00A : redCA0,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Status: ${response.status.description}'),
                SizedBox(height: 8),
                if (response.booking.bookingId.isNotEmpty)
                  Text('Booking ID: ${response.booking.bookingId}'),
                if (response.booking.confirmationNo.isNotEmpty)
                  Text('Confirmation No: ${response.booking.confirmationNo}'),
                if (response.booking.bookingRefNo.isNotEmpty)
                  Text('Booking Ref No: ${response.booking.bookingRefNo}'),
                if (response.booking.bookingStatus.isNotEmpty)
                  Text('Booking Status: ${response.booking.bookingStatus}'),
                if (response.refNum.isNotEmpty)
                  Text('Ref Number: ${response.refNum}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Close the dialog using the dialog context
                Navigator.of(dialogContext).pop();
                Get.back();
                Get.back();
                Get.back();
                Get.back();
                Get.back();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Get.to(() => PaymentSuccessScreenHotel(
          isSuccess: false,
          price: price,
          bookingCode: widget.bookingCode,
        ));
    print("Payment Error: ${response.code} - ${response.message}");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Handle external wallet selection
    print("External Wallet: ${response.walletName}");
  }

  Future<void> openCheckout() async {
    print("tarun  clao chl rha hai");
    if (isLoading) return;
    
    setState(() {
      isLoading = true;
    });

    try {
      // // Create Razorpay order
      // final amountInPaise = (price * 100).toInt();
      // final receipt = "receipt#1";
      //
      // final orderResponse = await RazorpayApi.createOrder(
      //   amount: amountInPaise,
      //   currency: "INR",
      //   receipt: receipt,
      //   notes: {
      //     "bookingCode": widget.bookingCode,
      //   },
      // );
      //
      // if (orderResponse.data?.orderId == null) {
      //   Get.snackbar(
      //     'Error',
      //     'Failed to create order',
      //     snackPosition: SnackPosition.BOTTOM,
      //     backgroundColor: Colors.red.shade400,
      //     colorText: Colors.white,
      //   );
      //   setState(() {
      //     isLoading = false;
      //   });
      //   return;
      // }
      //
      // var options = {
      //   'key': SharedPref.RAZORPAY_KEYS,
      //   'amount': amountInPaise,
      //   'currency': orderResponse.data!.currency,
      //   'name': 'GoToTrip Hotel Booking',
      //   'order_id': orderResponse.data!.orderId,
      //   'description': 'Hotel room booking',
      //   'timeout': 120,
      //   'prefill': {'contact': '8700592711', 'email': 'tarunhalder9@gmail.com'}
      // };
      //
      // try {
      //   _razorpay.open(options);
      // } catch (e) {
      //   print("tarun Error: $e");
      // }

      _handlePaymentSuccess();

    } catch (e) {
      print("tarun Error creating order: $e");
      Get.snackbar(
        'Error',
        'Failed to create payment order: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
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
            Spacer(flex: 5),
            Text(
              "₹${price.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: black2E2,
              ),
            ),
            Spacer(flex: 1),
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
            Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}

