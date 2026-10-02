import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/FlightScreens/payment_success_screen.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../Constants/flight_constants.dart';
import '../NetWork/ApiCalling/razorpay_api.dart';
import '../Model/RequestModel/book_lcc_request.dart';

class RazorpayIntegration extends StatefulWidget {
  final double price;
  final BookLCCRequest? bookLccRequest;
  final BookNonLCCRequest? bookNonLccRequest;
  final bool lcc;
  final BookLCCRequest? returnBookLccRequest;
  final BookNonLCCRequest? returnBookNonLccRequest;
  final bool? returnLcc; // Optional return flight LCC status

  RazorpayIntegration({
    required this.price,
    this.bookLccRequest,
    this.bookNonLccRequest,
    required this.lcc,
    this.returnBookLccRequest,
    this.returnBookNonLccRequest,
    this.returnLcc, // Optional
  });

  @override
  _RazorpayIntegrationState createState() =>
      _RazorpayIntegrationState(price: price);
}

class _RazorpayIntegrationState extends State<RazorpayIntegration> {
  late Razorpay _razorpay;

  double price = 0.0;
  bool isLoading = false;
  _RazorpayIntegrationState({required this.price});

  @override
  void initState() {
    super.initState();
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

  void _handlePaymentSuccess() {
    print("tarun booking ho rha hai");
    // Handle successful payment
    Get.to(() => PaymentSuccessScreen(
          isSuccess: true,
          price: price,
          bookLccRequest: widget.bookLccRequest,
          bookNonLccRequest: widget.bookNonLccRequest,
          lcc: widget.lcc,
          returnBookLccRequest: widget.returnBookLccRequest,
          returnBookNonLccRequest: widget.returnBookNonLccRequest,
          returnLcc: widget.returnLcc,
        ));
   // print("Payment Success: ${response.paymentId}");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Handle payment error
    Get.to(() => PaymentSuccessScreen(
          isSuccess: false,
          price: price,
          bookLccRequest: widget.bookLccRequest,
          bookNonLccRequest: widget.bookNonLccRequest,
          lcc: widget.lcc,
          returnBookLccRequest: widget.returnBookLccRequest,
          returnBookNonLccRequest: widget.returnBookNonLccRequest,
          returnLcc: widget.returnLcc,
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
    //       "lcc": widget.lcc.toString(),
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
    //     'key': SharedPref.RAZORPAY_KEYS,
    //     'amount': amountInPaise,
    //     'currency': orderResponse.data!.currency,
    //     'name': 'GoToTrip Flight Booking',
    //     'order_id': orderResponse.data!.orderId,
    //     'description': 'Flight ticket booking',
    //     'timeout': 120,
    //     'prefill': {'contact': '8700592711', 'email': 'tarunhalder9@gmail.com'}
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

    _handlePaymentSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Payment'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 5), // Takes 2 portions of the space
            Text("${FlightConstant.price_symbol}${price.toStringAsFixed(2)}"),
            Spacer(flex: 1), // Takes 1 portion of the space
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: isLoading ? null : () {
                  openCheckout();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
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
            Spacer(flex: 5), // Takes 2 portions of the space
          ],
        ),
      ),
    );
  }
}
