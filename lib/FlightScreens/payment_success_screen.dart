import 'package:flutter/material.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/flight_api.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/pg_master_api.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/phone_pay_api.dart';
import '../Constants/flight_constants.dart';
import '../../Utils/comman_widget/comman_widget.dart';
import '../Model/RequestModel/book_lcc_request.dart';
import '../Model/ResponseModel/pnr_details_model.dart';
import '../Screens/Utills/UtillsFunction/utills.dart';

class PaymentSuccessScreen extends StatefulWidget {
  final bool isSuccess;
  final double price;
  final BookLCCRequest? bookLccRequest;
  final BookNonLCCRequest? bookNonLccRequest;
  final bool lcc;
  final BookLCCRequest? returnBookLccRequest;
  final BookNonLCCRequest? returnBookNonLccRequest;
  final bool? returnLcc; // Optional return flight LCC status
  final String? paymentId; // Optional paymentId to include in booking request
  final String? agentId; // Optional agentId for refund
  final String? pgCode; // Optional pgCode for refund

  PaymentSuccessScreen({
    required this.isSuccess,
    required this.price,
    this.bookLccRequest,
    this.bookNonLccRequest,
    required this.lcc,
    this.returnBookLccRequest,
    this.returnBookNonLccRequest,
    this.returnLcc, // Optional
    this.paymentId, // Optional
    this.agentId,
    this.pgCode,
  });

  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen> {
  bool _isBookingInProgress = true;
  bool _isBookingSuccess = false;

  @override
  void initState() {
    super.initState();
    _bookFlight();
  }

  Future<void> _bookFlight() async {
    try {
      setState(() {
        _isBookingInProgress = true;
        _isBookingSuccess = false;
      });

      // Book departure flight first
      Map<String, dynamic> bookingResponseInJson;

      if (widget.lcc) {
        if (widget.bookLccRequest == null) {
          throw Exception("LCC booking request missing");
        }
        bookingResponseInJson = await FlightApi.bookLCC(
            widget.bookLccRequest!, paymentId: widget.paymentId);
      } else {
        if (widget.bookNonLccRequest == null) {
          throw Exception("Non-LCC booking request missing");
        }
        bookingResponseInJson = await FlightApi.bookNonLCC(
            widget.bookNonLccRequest!, paymentId: widget.paymentId);
      }

      // Parse the response
      if (bookingResponseInJson.containsKey('Response')) {
        var response = bookingResponseInJson['Response'];

        // Check for errors in the response
        if (response['Error'] != null && response['Error']['ErrorCode'] != 0) {
          // Handle API error
          String errorMsg =
              response['Error']['ErrorMessage'] ?? "Unknown error occurred";

          // Check if session is expired
          if (errorMsg.toLowerCase().contains('session') &&
              errorMsg.toLowerCase().contains('expired')) {
            setState(() {
              _isBookingInProgress = false;
              _isBookingSuccess = false;
            });
          await _attemptRefund();
          _showErrorDialog("Your session has expired. Please try again.");
            return;
          }

          setState(() {
            _isBookingInProgress = false;
            _isBookingSuccess = false;
          });
          await _attemptRefund();
          _showErrorDialog(errorMsg);
          return;
        }

        // Check response status
        if (response['ResponseStatus'] == 1 && response['Response'] != null) {
          var bookingData = response['Response'];

          // Extract booking details
          String pnr = bookingData['PNR'] ?? "";
          String bookingId = bookingData['BookingId']?.toString() ?? "";

          // If return flight exists, book it too
          final hasReturnRequest =
              widget.returnLcc != null &&
                  ((widget.returnLcc! && widget.returnBookLccRequest != null) ||
                      (!widget.returnLcc! &&
                          widget.returnBookNonLccRequest != null));
          if (hasReturnRequest) {
            try {
              Map<String, dynamic> returnBookingResponse;
              // Prefix 'r' so return booking paymentId differs from outbound
              final returnPaymentId = (widget.paymentId != null &&
                      widget.paymentId!.isNotEmpty)
                  ? 'r${widget.paymentId}'
                  : widget.paymentId;

              if (widget.returnLcc!) {
                returnBookingResponse =
                    await FlightApi.bookLCC(widget.returnBookLccRequest!,
                        paymentId: returnPaymentId);
              } else {
                returnBookingResponse =
                    await FlightApi.bookNonLCC(
                        widget.returnBookNonLccRequest!,
                        paymentId: returnPaymentId);
              }

              // Check return flight booking response
              if (returnBookingResponse.containsKey('Response')) {
                var returnResponse = returnBookingResponse['Response'];

                if (returnResponse['ResponseStatus'] == 1 &&
                    returnResponse['Response'] != null) {
                  var returnBookingData = returnResponse['Response'];
                  String returnPnr = returnBookingData['PNR'] ?? "";
                  String returnBookingId =
                      returnBookingData['BookingId']?.toString() ?? "";

                  setState(() {
                    _isBookingInProgress = false;
                    _isBookingSuccess = true;
                  });

                  _showSuccessDialog(
                      "$pnr, $returnPnr", "$bookingId, $returnBookingId");
                } else {
                  // Return flight booking failed, but departure succeeded
                  setState(() {
                    _isBookingInProgress = false;
                    _isBookingSuccess = true;
                  });
                  _showSuccessDialog(pnr, bookingId);
                }
              }
            } catch (e) {
              // Return flight booking failed, but departure succeeded
              print("Return flight booking error: $e");
              setState(() {
                _isBookingInProgress = false;
                _isBookingSuccess = true;
              });
              _showSuccessDialog(pnr, bookingId);
            }
          } else {
            // Only departure flight
            setState(() {
              _isBookingInProgress = false;
              _isBookingSuccess = true;
            });

            _showSuccessDialog(pnr, bookingId);
          }
        } else {
          // Handle unsuccessful response
          setState(() {
            _isBookingInProgress = false;
            _isBookingSuccess = false;
          });
          await _attemptRefund();
          _showErrorDialog("Booking failed. Please try again.");
        }
      } else {
        // Handle unexpected response format
        setState(() {
          _isBookingInProgress = false;
          _isBookingSuccess = false;
        });
        await _attemptRefund();
        _showErrorDialog("Invalid response received from server.");
      }
    } catch (e) {
      print("Booking error: $e");
      setState(() {
        _isBookingInProgress = false;
        _isBookingSuccess = false;
      });
      await _attemptRefund();
      _showErrorDialog(e.toString());
    }
  }

  Future<void> _attemptRefund() async {
    if ((widget.paymentId ?? '').isEmpty ||
        (widget.agentId ?? '').isEmpty ||
        (widget.pgCode ?? '').isEmpty) {
      return;
    }
    try {
      print("tarun payment success call ho rha hai");
      final isPhonePe =
          widget.pgCode!.toLowerCase().contains('phonepe');
      if (isPhonePe) {
        final authResponse = await PhonePayApi.fetchAccessToken();
        final authResult = authResponse['result'] as Map<String, dynamic>?;
        final authToken = authResult?['access_token']?.toString() ?? "";
        if (authToken.isNotEmpty) {
          final refundId = "R${DateTime.now().millisecondsSinceEpoch}";
          final amount = widget.price.round();
          await PhonePayApi.refundInitiate(
            authToken: authToken,
            orderId: widget.paymentId!,
            refundId: refundId,
            amount: amount,
          );
          return;
        }
        print("refundPayment error: PhonePe auth token missing");
        return;
      }

      await PgMasterApi.refundPayment(
        agentId: widget.agentId!,
        orderId: widget.paymentId!,
        pgCode: widget.pgCode!,
      );
    } catch (e) {
      print("refundPayment error: $e");
    }
  }

  void _showSuccessDialog(String pnr, String bookingId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 30),
              SizedBox(width: 10),
              Text(
                "Booking Successful!",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your flight has been successfully booked!",
                style: TextStyle(fontSize: 16),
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
                    Text(
                      "Booking Details:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade800,
                      ),
                    ),
                    SizedBox(height: 8),
                    if (pnr.isNotEmpty) ...[
                      if (pnr.contains(',')) ...[
                        // Multiple PNRs for round trip
                        Text("Departure PNR: ${pnr.split(',')[0].trim()}",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        Text("Return PNR: ${pnr.split(',')[1].trim()}",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ] else ...[
                        // Single PNR for one way
                        Text("PNR: $pnr",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ]
                    ],
                    if (bookingId.isNotEmpty) ...[
                      if (bookingId.contains(',')) ...[
                        // Multiple Booking IDs for round trip
                        Text(
                            "Departure Booking ID: ${bookingId.split(',')[0].trim()}",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        Text(
                            "Return Booking ID: ${bookingId.split(',')[1].trim()}",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ] else ...[
                        // Single Booking ID for one way
                        Text("Booking ID: $bookingId",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ]
                    ]
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog first
                // Then navigate back after dialog is closed
                Future.delayed(Duration(milliseconds: 200), () {
                  _navigateBackToHome();
                });
              },
              child: Text(
                "OK",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _navigateBackToHome() {
    // Sequential navigation to prevent lock issues
    _popScreen();
  }

  void _popScreen() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
      Navigator.pop(context);
      if(!FlightConstant.one_way){
        Navigator.pop(context);
      }
      // Wait a bit then pop the next screen
      Future.delayed(Duration(milliseconds: 100), () {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
          // Wait a bit then pop the final screen
          Future.delayed(Duration(milliseconds: 100), () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          });
        }
      });
    }
  }

  void _showErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(Icons.error, color: Colors.red, size: 30),
              SizedBox(width: 10),
              Text(
                "Booking Failed",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sorry, your booking could not be completed.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Error Details:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade800,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      errorMessage,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog first
                // Then navigate back after dialog is closed
                Future.delayed(Duration(milliseconds: 200), () {
                  _navigateBackToHome();
                });
              },
              child: Text(
                "OK",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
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
                Text(
                  "Processing your booking...",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "Please wait while we confirm your flight booking.",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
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
                Text(
                  _isBookingSuccess ? "Payment Successful!" : "Payment Failed!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  _isBookingSuccess
                      ? "Hooray! You have completed your payment."
                      : "Opps! You have not completed your payment.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),
                Text(
                  "AMOUNT PAID",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "${FlightConstant.price_symbol}${widget.price}",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  child: const Text('DONE'),
                  onPressed: () {
                    _navigateBackToHome();
                  },
                ),
                SizedBox(height: 10),
                ElevatedButton(
                    onPressed: () async {
                      var response = PNRDetailsResponseAutogenerated.fromJson(
                          await readJsonPnrDetailsFromAssets());
                      if (response.response?.flightItinerary != null) {
                        var data = response.response?.flightItinerary;
                        downloadTicket(data!);
                      }
                    },
                    child: Text("Download Ticket"))
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// void main() {
//   runApp(MaterialApp(
//     home: PaymentSuccessScreen(),
//   ));
// }
