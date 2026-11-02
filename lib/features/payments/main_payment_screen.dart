import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/network/train_api.dart';
import 'package:makeyourtripapp/features/payments/payment_webview_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/network/pg_master_api.dart';
import '../../core/network/phone_pay_api.dart';
import '../../core/utils/app_exception.dart';
import '../../core/storage/shared_pref.dart';
import '../../core/widgets/utils/common_text_widget.dart';
import '../buses/data/models/book_ticket_response.dart';
import '../buses/data/models/bus_booking_request.dart';
import '../buses/data/models/bus_hold_seat_responce.dart';
import '../flights/data/models/RequestModel/book_lcc_request.dart';
import '../flights/data/models/ResponseModel/pg_list_response.dart';
import '../flights/presentation/controller/user_profile_data_controller.dart';
import '../hotels/data/models/RequestModel/hotel_book_request.dart';
import '../railways/data/train_booking_request.dart';
import 'booking_type_enum.dart';
import '../../core/network/bus_api.dart';
import '../../core/network/hotel_api.dart';
import '../flights/presentation/screens/payment_success_screen.dart';
import '../hotels/presentation/payment_success_screen_hotel.dart';
import 'phonepe_sdk_test_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MainPaymentScreen(
      bookingRequest: null,
      bookingType: BookingType.flight,
      totalAmount: 10,
    ),
    // home: UpiPaymentPage(),
  ));
}

class MainPaymentScreen extends StatefulWidget {
  final dynamic bookingRequest;
  final BookingType bookingType;
  final double totalAmount;
  final BookLCCRequest? returnBookLccRequest;
  final BookNonLCCRequest? returnBookNonLccRequest;
  final bool? returnLcc;

  const MainPaymentScreen({
    Key? key,
    required this.bookingRequest,
    required this.bookingType,
    required this.totalAmount,
    this.returnBookLccRequest,
    this.returnBookNonLccRequest,
    this.returnLcc,
  }) : super(key: key);

  @override
  State<MainPaymentScreen> createState() => _MainPaymentScreenState();
}

class _MainPaymentScreenState extends State<MainPaymentScreen> {
  PgListResponse? pgListResponse;
  bool isLoading = false;
  bool isCheckingOrderStatus = false; // Loading state for checking order status
  bool isBookingInProgress = false; // Loading state for booking process
  String? creatingOrderForPgCode; // Track which PG is being processed
  Timer? _statusPollingTimer; // Timer for polling order status
  BuildContext? _navigatorContext; // Store context for navigation

  @override
  void initState() {
    super.initState();
    _loadPgList();
  }

  Future<void> _loadPgList() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await PgMasterApi.getPgList();
      setState(() {
        pgListResponse = response;
      });
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load payment gateway list: ${e.toString()}',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _createOrder(PgItem pgItem, double totalAmount) async {
    if (creatingOrderForPgCode != null) return;

    // Capture context before async operations
    _navigatorContext = context;
    if (!mounted) return;

    setState(() {
      creatingOrderForPgCode = pgItem.keyName;
    });

    try {
      // Get user data
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      String mobile = '6260606372'; // Default mobile
      String email = 'test@example.com'; // Default email

      // Try to get from user data first
      if (userData != null) {
        mobile = userData['mobile'] ?? mobile;
        email = userData['email'] ?? email;
      }

      // Try to get from controller if registered
      if (Get.isRegistered<UserProfileDataController>()) {
        final userProfileController = Get.find<UserProfileDataController>();
        if (userProfileController.mobile.value.isNotEmpty) {
          mobile = userProfileController.mobile.value;
        }
        if (userProfileController.email.value.isNotEmpty) {
          email = userProfileController.email.value;
        }
      }

      String agentId =  SharedPref.agentId;
      String pgCode = pgItem.PGCode ?? ""; // Use the key name as pgCode
      double payAmount = totalAmount; // Default amount (must be integer, not double)
      String agency = 'Technical team'; // Default agency
      String returnUrl = 'https://go2trip.in'; // Default return URL

      // Call createOrder API
      final response = await PgMasterApi.createOrder(
        agentId: agentId,
        mobile: mobile,
        payAmount: payAmount,
        pgCode: pgCode,
        email: email,
        agency: agency,
        returnUrl: returnUrl,
      );

      if (response.status == "1" && response.data != null) {
        // Success - open redirect URL if available
        if (response.data!.redirectUrl != null && response.data!.redirectUrl!.isNotEmpty) {
          final uri = Uri.parse(response.data!.redirectUrl!);
          if (await canLaunchUrl(uri)) {
            // await launchUrl(uri, mode: LaunchMode.externalApplication);
            // Use Navigator.push for more reliable navigation
            if (_navigatorContext != null && mounted) {
              await Navigator.of(_navigatorContext!)
                  .push(
                MaterialPageRoute(
                  builder: (context) => PaymentWebViewScreen(
                    paymentUrl: response.data!.redirectUrl!,
                    orderId: response.data!.orderId,
                    agentId: agentId,
                    pgCode: pgCode,
                  ),
                ),
              )
                  .then((_) {
                // When PaymentWebViewScreen closes, check order status
                // Show loading indicator
                if (mounted) {
                  setState(() {
                    isCheckingOrderStatus = true;
                  });
                }
                // Add a small delay to ensure navigation is complete
                Future.delayed(Duration(milliseconds: 500), () {
                  if (mounted) {
                    _checkOrderStatus(
                      agentId: agentId,
                      orderId: response.data!.orderId,
                      pgCode: pgCode,
                    );
                  }
                });
              });
            }

            // Get.snackbar(
            //   'Success',
            //   'Order created successfully. Order ID: ${response.data!.orderId}',
            //   backgroundColor: Colors.green.shade600,
            //   colorText: Colors.white,
            //   snackPosition: SnackPosition.TOP,
            //   duration: Duration(seconds: 3),
            // );
          } else {
            Get.snackbar(
              'Error',
              'Could not launch payment URL',
              backgroundColor: Colors.red.shade600,
              colorText: Colors.white,
              snackPosition: SnackPosition.TOP,
              duration: Duration(seconds: 3),
            );
          }
        } else {
          // No redirect URL, show success message
          Get.snackbar(
            'Success',
            'Order created successfully. Order ID: ${response.data!.orderId}',
            backgroundColor: Colors.green.shade600,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 3),
          );
        }
      } else {
        // if (response.errorMsg == "initiated") {
        //   // Start checking order status after launching payment URL
        //   _checkOrderStatus(
        //     agentId: agentId,
        //     orderId: response.data!.orderId,
        //     pgCode: pgCode,
        //   );
        // }

        // Error from API
        Get.snackbar(
          'Error',
          response.errorMsg.isNotEmpty ? response.errorMsg : 'Failed to create order',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
        );
      }
    } on BadRequestException catch (e) {
      // Handle validation errors (400 status)
      String errorMessage = 'Validation error occurred';
      try {
        // Extract the JSON string from exception message
        // BadRequestException.toString() returns "Invalid request{json_string}"
        String errorString = e.toString();

        // Remove the prefix "Invalid request" to get the JSON string
        if (errorString.startsWith('Invalid request')) {
          errorString = errorString.substring('Invalid request'.length).trim();
        }

        if (errorString.isNotEmpty) {
          // Try to parse as JSON
          final errorJson = jsonDecode(errorString) as Map<String, dynamic>;

          // Extract validation errors
          if (errorJson.containsKey('errors')) {
            final errors = errorJson['errors'] as Map<String, dynamic>;
            List<String> errorMessages = [];

            errors.forEach((key, value) {
              if (value is List) {
                // Extract error messages from list
                for (var error in value) {
                  errorMessages.add(error.toString());
                }
              } else {
                errorMessages.add(value.toString());
              }
            });

            if (errorMessages.isNotEmpty) {
              // Join all error messages with newlines
              errorMessage = errorMessages.join('\n• ');
              errorMessage = '• $errorMessage'; // Add bullet to first item
            } else if (errorJson.containsKey('title')) {
              errorMessage = errorJson['title'].toString();
            }
          } else if (errorJson.containsKey('title')) {
            errorMessage = errorJson['title'].toString();
          } else if (errorJson.containsKey('message')) {
            errorMessage = errorJson['message'].toString();
          }
        }
      } catch (parseError) {
        // If parsing fails, try to extract meaningful message
        String errorString = e.toString();
        if (errorString.startsWith('Invalid request')) {
          errorString = errorString.substring('Invalid request'.length).trim();
        }

        if (errorString.isNotEmpty && errorString.length < 200) {
          errorMessage = errorString;
        } else {
          errorMessage = 'Invalid request. Please check your input.';
        }
      }

      Get.snackbar(
        'Validation Error',
        errorMessage,
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        maxWidth: 400,
      );
    } on UnauthorisedException {
      Get.snackbar(
        'Authentication Error',
        'Please login again to continue',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    } on FetchDataException catch (e) {
      Get.snackbar(
        'Network Error',
        e.toString().replaceFirst('Error During Communication', '').trim(),
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create order: ${e.toString()}',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 5),
      );
    } finally {
      setState(() {
        creatingOrderForPgCode = null;
      });
    }
  }

  // Check order status and handle polling
  Future<void> _checkOrderStatus({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    try {
      final statusResponse = await PgMasterApi.getOrderStatus(
        agentId: agentId,
        orderId: orderId,
        pgCode: pgCode,
      );

      if (statusResponse.status == "1" && statusResponse.payment != null) {
        final paymentStatus = statusResponse.payment!.status.toLowerCase();

        if (paymentStatus == "success" || paymentStatus == "failed") {
          // Stop polling
          _statusPollingTimer?.cancel();
          _statusPollingTimer = null;

          if (paymentStatus == "success") {
            // Book the ticket when payment is successful
            _bookTicket(orderId: orderId, agentId: agentId, pgCode: pgCode);
          } else {
            // Get payment details and show dialog for failed payment
            _getAndShowPaymentDetails(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
            );
          }
        } else if (paymentStatus == "pending") {
          // Continue polling after 3 seconds
          _statusPollingTimer?.cancel();
          _statusPollingTimer = Timer(Duration(seconds: 5), () {
            _checkOrderStatus(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
            );
          });
        }
      } else {
        if (statusResponse.status == "0" && (statusResponse.errorMsg == "preinitiated" || statusResponse.errorMsg == "initiated")) {
          // Continue polling after 3 seconds
          _statusPollingTimer?.cancel();
          _statusPollingTimer = Timer(Duration(seconds: 5), () {
            _checkOrderStatus(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
            );
          });
        } else {
          // Error in status response
          _statusPollingTimer?.cancel();
          _statusPollingTimer = null;

          // Get payment details and show dialog
          _getAndShowPaymentDetails(
            agentId: agentId,
            orderId: orderId,
            pgCode: pgCode,
          );

          Get.snackbar(
            'Error',
            statusResponse.errorMsg.isNotEmpty ? statusResponse.errorMsg : 'Failed to check order status',
            backgroundColor: Colors.red.shade600,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: Duration(seconds: 3),
          );
        }
      }
    } catch (e) {
      _statusPollingTimer?.cancel();
      _statusPollingTimer = null;
      // Hide loading indicator on error
      if (mounted) {
        setState(() {
          isCheckingOrderStatus = false;
        });
      }
      Get.snackbar(
        'Error',
        'Failed to check order status: ${e.toString()}',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    }
  }

  Future<void> _checkPhonePeStatus({
    required String authToken,
    required String orderId,
    required String agentId,
    required String pgCode,
  }) async {
    if (mounted) {
      setState(() {
        isCheckingOrderStatus = true;
      });
    }

    try {
      final orderResponse = await PhonePayApi.getStatus(
        authToken: authToken,
        orderId: orderId,
      );

      final status = orderResponse['status']?.toString() ?? "0";
      final resultData = orderResponse['result'] as Map<String, dynamic>?;
      final state = resultData?['state']?.toString().toLowerCase() ?? "";
      final resolvedOrderId = orderId;
      final errorCode = resultData?['errorCode']?.toString() ?? "";
      final detailedErrorCode = resultData?['detailedErrorCode']?.toString() ?? "";

      if (status == "1" && (state == "completed" || state == "success")) {
        _statusPollingTimer?.cancel();
        _statusPollingTimer = null;
        if (mounted) {
          setState(() {
            isCheckingOrderStatus = false;
          });
        }
        _bookTicket(
          orderId: resolvedOrderId,
          agentId: agentId,
          pgCode: pgCode,
          usePhonePeRefund: true,
          phonePeAuthToken: authToken,
          phonePeAmount: widget.totalAmount.round(),
        );
        return;
      }

      if (status == "1" && state == "pending") {
        _statusPollingTimer?.cancel();
        _statusPollingTimer = Timer(Duration(seconds: 5), () {
          _checkPhonePeStatus(
            authToken: authToken,
            orderId: orderId,
            agentId: agentId,
            pgCode: pgCode,
          );
        });
        if (mounted) {
          setState(() {
            isCheckingOrderStatus = true;
          });
        }
        return;
      }

      if (status == "1" && state == "failed") {
        _statusPollingTimer?.cancel();
        _statusPollingTimer = null;
        if (mounted) {
          setState(() {
            isCheckingOrderStatus = false;
          });
        }
        final message = orderResponse['ErrorMsg']?.toString().isNotEmpty == true ? orderResponse['ErrorMsg'].toString() : [errorCode, detailedErrorCode].where((v) => v.isNotEmpty).join(" | ");
        Get.snackbar(
          'Payment Failed',
          message.isNotEmpty ? message : 'Payment failed',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
        );
        return;
      }

      _statusPollingTimer?.cancel();
      _statusPollingTimer = null;
      if (mounted) {
        setState(() {
          isCheckingOrderStatus = false;
        });
      }
      Get.snackbar(
        'Payment Status',
        'Unexpected status: ${state.isNotEmpty ? state : status}',
        backgroundColor: Colors.orange.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    } catch (e) {
      _statusPollingTimer?.cancel();
      _statusPollingTimer = null;
      if (mounted) {
        setState(() {
          isCheckingOrderStatus = false;
        });
      }
      Get.snackbar(
        'Error',
        'Failed to check PhonePe status: ${e.toString()}',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    }
  }

  // Book ticket after successful payment
  Future<void> _bookTicket({
    required String orderId,
    required String agentId,
    required String pgCode,
    bool usePhonePeRefund = false,
    String phonePeAuthToken = "",
    int? phonePeAmount,
  }) async {
    if (widget.bookingRequest == null) {
      Get.snackbar(
        'Error',
        'Booking request not available',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
      await _refundPayment(
        agentId: agentId,
        orderId: orderId,
        pgCode: pgCode,
        usePhonePeRefund: usePhonePeRefund,
        phonePeAuthToken: phonePeAuthToken,
        phonePeAmount: phonePeAmount,
      );
      return;
    }

    // Hide loading indicator
    if (mounted) {
      setState(() {
        isCheckingOrderStatus = false;
      });
    }

    try {
      if (widget.bookingType == BookingType.flight) {
        // Flight booking - navigate to PaymentSuccessScreen which will handle booking with paymentId
        if (widget.bookingRequest is BookLCCRequest) {
          final bookRequest = widget.bookingRequest as BookLCCRequest;
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => PaymentSuccessScreen(
                isSuccess: true,
                price: widget.totalAmount,
                bookLccRequest: bookRequest,
                lcc: true,
                returnBookLccRequest: widget.returnBookLccRequest,
                returnBookNonLccRequest: widget.returnBookNonLccRequest,
                returnLcc: widget.returnLcc,
                paymentId: orderId,
                agentId: agentId,
                pgCode: pgCode,
              ),
            ),
          );
        } else if (widget.bookingRequest is BookNonLCCRequest) {
          final bookRequest = widget.bookingRequest as BookNonLCCRequest;
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => PaymentSuccessScreen(
                isSuccess: true,
                price: widget.totalAmount,
                bookNonLccRequest: bookRequest,
                lcc: false,
                returnBookLccRequest: widget.returnBookLccRequest,
                returnBookNonLccRequest: widget.returnBookNonLccRequest,
                returnLcc: widget.returnLcc,
                paymentId: orderId,
                agentId: agentId,
                pgCode: pgCode,
              ),
            ),
          );
        } else {
          throw Exception("Unsupported booking request type");
        }
      } else if (widget.bookingType == BookingType.bus) {
        print("tarun dus hold tikect");
        // Bus booking
        final busRequest = widget.bookingRequest as BusBookingRequest;

        // Show progress bar
        if (mounted) {
          setState(() {
            isBookingInProgress = true;
          });
        }

        try {
          // First hold seat
          final holdSeatResponseJson = await BusApi.holdSeat(busBookingRequest: busRequest);

          // Import BusHoldSeatResponse to parse
          final busHoldSeatResponse = BusHoldSeatResponse.fromJson(holdSeatResponseJson);

          if (busHoldSeatResponse.blockResult?.responseStatus == 1) {
            // Update refNum from hold seat response
            busRequest.refNum = busHoldSeatResponse.refNum ?? "";

            // Then book ticket with paymentId
            final bookingResponseJson = await BusApi.bookTicket(
              busBookingRequest: busRequest,
              paymentId: orderId,
            );

            // Parse booking response
            final bookingResponse = BookTicketResponse.fromJson(bookingResponseJson);

            // Check if booking status is "Confirmed"
            if (bookingResponse.bookResult?.busBookingStatus == "Confirmed") {
              // Hide progress bar
              if (mounted) {
                setState(() {
                  isBookingInProgress = false;
                });
              }

              // Navigate to PaymentSuccessScreenHotel
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => PaymentSuccessScreenHotel(
                    isSuccess: true,
                    price: widget.totalAmount,
                    bookingCode: bookingResponse.bookResult?.invoiceNumber ?? "",
                  ),
                ),
              );
            } else {
              // Booking not confirmed
              if (mounted) {
                setState(() {
                  isBookingInProgress = false;
                });
              }

              String errorMsg = bookingResponse.bookResult?.error?.errorMessage ?? 'Bus booking was not confirmed. Please try again.';
              await _refundPayment(
                agentId: agentId,
                orderId: orderId,
                pgCode: pgCode,
                usePhonePeRefund: usePhonePeRefund,
                phonePeAuthToken: phonePeAuthToken,
                phonePeAmount: phonePeAmount,
              );
              Get.snackbar(
                'Error',
                errorMsg,
                backgroundColor: Colors.red.shade600,
                colorText: Colors.white,
                snackPosition: SnackPosition.TOP,
                duration: Duration(seconds: 3),
              );
            }
          } else {
            // Hold seat failed
            if (mounted) {
              setState(() {
                isBookingInProgress = false;
              });
            }

            String errorMsg = busHoldSeatResponse.blockResult?.error?.errorMessage ?? 'Failed to hold seat. Please try again.';
            await _refundPayment(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
              usePhonePeRefund: usePhonePeRefund,
              phonePeAuthToken: phonePeAuthToken,
              phonePeAmount: phonePeAmount,
            );
            Get.snackbar(
              'Error',
              errorMsg,
              backgroundColor: Colors.red.shade600,
              colorText: Colors.white,
              snackPosition: SnackPosition.TOP,
              duration: Duration(seconds: 3),
            );
          }
        } catch (e) {
          if (mounted) {
            setState(() {
              isBookingInProgress = false;
            });
          }
          await _refundPayment(
            agentId: agentId,
            orderId: orderId,
            pgCode: pgCode,
            usePhonePeRefund: usePhonePeRefund,
            phonePeAuthToken: phonePeAuthToken,
            phonePeAmount: phonePeAmount,
          );
          rethrow;
        }
      } else if (widget.bookingType == BookingType.hotel) {
        // Hotel booking
        final hotelRequest = widget.bookingRequest as HotelBookRequest;

        // Show progress bar
        if (mounted) {
          setState(() {
            isBookingInProgress = true;
          });
        }

        try {
          final bookingResponse = await HotelApi.book(hotelRequest, paymentId: orderId);

          // Hide progress bar
          if (mounted) {
            setState(() {
              isBookingInProgress = false;
            });
          }

          if (bookingResponse.status.code == "200") {
            print("tarun hotelbooking ${bookingResponse.booking.bookingStatus}");
            // Navigate to hotel payment success screen
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => PaymentSuccessScreenHotel(
                  isSuccess: true,
                  price: widget.totalAmount,
                  bookingCode: hotelRequest.bookingCode,
                ),
              ),
            );
          } else {
            await _refundPayment(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
              usePhonePeRefund: usePhonePeRefund,
              phonePeAuthToken: phonePeAuthToken,
              phonePeAmount: phonePeAmount,
            );
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => PaymentSuccessScreenHotel(
                  isSuccess: false,
                  price: widget.totalAmount,
                  bookingCode: hotelRequest.bookingCode,
                ),
              ),
            );
          }
        } catch (e) {
          if (mounted) {
            setState(() {
              isBookingInProgress = false;
            });
          }
          await _refundPayment(
            agentId: agentId,
            orderId: orderId,
            pgCode: pgCode,
            usePhonePeRefund: usePhonePeRefund,
            phonePeAuthToken: phonePeAuthToken,
            phonePeAmount: phonePeAmount,
          );
          rethrow;
        }
      } else if (widget.bookingType == BookingType.Train) {
        // tarin booking
        final trainRequest = widget.bookingRequest as TrainBookingRequest;

        // Show progress bar
        if (mounted) {
          setState(() {
            isBookingInProgress = true;
          });
        }

        try {
          final bookingResponse = await TrainApi.bookTrain(trainRequest);

          // Hide progress bar
          if (mounted) {
            setState(() {
              isBookingInProgress = false;
            });
          }

          if (bookingResponse.bookingId.isNotEmpty) {
            //print("tarun hotelbooking ${bookingResponse.booking.bookingStatus}");
            // Navigate to hotel payment success screen

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => PaymentSuccessScreenHotel(
                  isSuccess: true,
                  price: widget.totalAmount,
                  bookingCode: "",
                ),
              ),
            );
          } else {
            await _refundPayment(
              agentId: agentId,
              orderId: orderId,
              pgCode: pgCode,
              usePhonePeRefund: usePhonePeRefund,
              phonePeAuthToken: phonePeAuthToken,
              phonePeAmount: phonePeAmount,
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => PaymentSuccessScreenHotel(
                  isSuccess: false,
                  price: widget.totalAmount,
                  bookingCode: "",
                ),
              ),
            );
          }
        } catch (e) {
          if (mounted) {
            setState(() {
              isBookingInProgress = false;
            });
          }
          await _refundPayment(
            agentId: agentId,
            orderId: orderId,
            pgCode: pgCode,
            usePhonePeRefund: usePhonePeRefund,
            phonePeAuthToken: phonePeAuthToken,
            phonePeAmount: phonePeAmount,
          );
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => PaymentSuccessScreenHotel(
                isSuccess: false,
                price: widget.totalAmount,
                bookingCode: "",
              ),
            ),
          );
          rethrow;
        }
      }
    } catch (e) {
      if (mounted) {
        await _refundPayment(
          agentId: agentId,
          orderId: orderId,
          pgCode: pgCode,
          usePhonePeRefund: usePhonePeRefund,
          phonePeAuthToken: phonePeAuthToken,
          phonePeAmount: phonePeAmount,
        );
        Get.snackbar(
          'Booking Error',
          'Failed to book ticket: ${e.toString()}',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 5),
        );
      }
    }
  }

  Future<void> _refundPayment({
    required String agentId,
    required String orderId,
    required String pgCode,
    bool usePhonePeRefund = false,
    String phonePeAuthToken = "",
    int? phonePeAmount,
  }) async {
    try {
      if (usePhonePeRefund && phonePeAuthToken.isNotEmpty) {
        // Fetch fresh auth token from server wrapper to avoid using order token.
        String authToken = phonePeAuthToken;
        try {
          final authResponse = await PhonePayApi.fetchAccessToken();
          final authResult = authResponse['result'] as Map<String, dynamic>?;
          authToken = authResult?['access_token']?.toString() ?? authToken;
        } catch (_) {}

        if (authToken.isNotEmpty) {
          final refundId = "R${DateTime.now().millisecondsSinceEpoch}";
          final amount = phonePeAmount ?? widget.totalAmount.round();
          await PhonePayApi.refundInitiate(
            authToken: authToken,
            orderId: orderId,
            refundId: refundId,
            amount: amount,
          );
          return;
        }
        return;
      }

      await PgMasterApi.refundPayment(
        agentId: agentId,
        orderId: orderId,
        pgCode: pgCode,
      );
    } catch (e) {
      print("refundPayment error: $e");
    }
  }

  // Get payment details and show in dialog
  Future<void> _getAndShowPaymentDetails({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    try {
      final paymentDetails = await PgMasterApi.getPaymentDetails(
        agentId: agentId,
        orderId: orderId,
        pgCode: pgCode,
      );

      // Show payment details in dialog
      if (mounted) {
        _showPaymentDetailsDialog(paymentDetails);
      }
    } catch (e) {
      if (mounted) {
        Get.snackbar(
          'Error',
          'Failed to get payment details: ${e.toString()}',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 3),
        );
      }
    }
  }

  // Show payment details dialog
  void _showPaymentDetailsDialog(Map<String, dynamic> paymentDetails) {
    if (!mounted) return;

    // Hide loading indicator when showing dialog
    if (mounted) {
      setState(() {
        isCheckingOrderStatus = false;
      });
    }

    // Capture context before async gap to avoid warnings
    final currentContext = context;
    if (!mounted) return;

    // Use Future.delayed to ensure dialog shows after navigation is complete
    Future.delayed(Duration(milliseconds: 500), () {
      if (!mounted) {
        return;
      }
      // Check if context is still valid
      if (!currentContext.mounted) {
        return;
      }

      try {
        showDialog(
          context: currentContext,
          barrierDismissible: true,
          useRootNavigator: true,
          builder: (BuildContext dialogContext) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                padding: EdgeInsets.all(20),
                constraints: BoxConstraints(
                  maxWidth: 500,
                  maxHeight: MediaQuery.of(dialogContext).size.height * 0.8,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Payment Details',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade900,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close),
                            onPressed: () => Navigator.of(dialogContext).pop(),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Payment Details
                      _buildDetailRow('Order ID', paymentDetails['id']?.toString() ?? paymentDetails['orderId']?.toString() ?? 'N/A'),
                      _buildDetailRow('Agent ID', paymentDetails['AgentId']?.toString() ?? 'N/A'),
                      _buildDetailRow('Mobile', paymentDetails['mobile']?.toString() ?? 'N/A'),
                      _buildDetailRow('Amount', paymentDetails['Amount']?.toString() ?? 'N/A'),
                      _buildDetailRow('Surcharge', paymentDetails['surcharge']?.toString() ?? '0'),
                      _buildDetailRow('Status', paymentDetails['TransStatus']?.toString() ?? paymentDetails['status']?.toString() ?? 'N/A'),
                      _buildDetailRow('Payment ID', paymentDetails['payment_id']?.toString() ?? 'N/A'),
                      _buildDetailRow('RRN', paymentDetails['rrn']?.toString() ?? 'N/A'),
                      _buildDetailRow('Bank', paymentDetails['bank']?.toString() ?? 'N/A'),
                      _buildDetailRow('Request Time', paymentDetails['request_time']?.toString() ?? 'N/A'),
                      _buildDetailRow('Response Time', paymentDetails['response_time']?.toString() ?? 'N/A'),
                      _buildDetailRow('Remark', paymentDetails['remark']?.toString() ?? 'N/A'),

                      SizedBox(height: 20),

                      // Close Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade900,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text('Close'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      } catch (e) {
        print("tarun error showing dialog: $e");
      }
    });
  }

  // Helper widget to build detail row
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _statusPollingTimer?.cancel();
    super.dispose();
  }

  Widget _buildPgListItem(PgItem pgItem, int index) {
    // Different colors for different payment gateways
    List<MaterialColor> colors = [
      Colors.blue,
      Colors.purple,
      Colors.orange,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];
    MaterialColor itemColor = colors[index % colors.length];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            itemColor.shade50,
            itemColor.shade100,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: itemColor.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final keyName = pgItem.keyName.toLowerCase();
            if (keyName.contains('phonepe')) {
              Map<String, String> result = await Get.to(() => PhonePeSdkTestScreen(amount: widget.totalAmount.toString()));
              print("tarun OrderId: ${result['orderId']}");
              print("tarun Token: ${result['token']}");

              final agentId = SharedPref.agentId;
              final pgCode = pgItem.keyName;
              _checkPhonePeStatus(
                authToken: result['token'] ?? "",
                orderId: result['orderId'] ?? "",
                agentId: agentId,
                pgCode: pgCode,
              );
              return;
            }
            _createOrder(pgItem, widget.totalAmount);
            //_createOrder(pgItem);
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: itemColor.shade400,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: itemColor.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: creatingOrderForPgCode == pgItem.keyName
                      ? Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                        )
                      : Icon(
                          Icons.payment,
                          color: Colors.white,
                          size: 30,
                        ),
                ),
                SizedBox(width: 16),
                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pgItem.keyName,
                        style: TextStyle(
                          fontSize: 12,
                          color: itemColor.shade700,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        pgItem.paymentGatewayName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: itemColor.shade900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: CommonTextWidget.PoppinsBold(
          text: 'Payment Gateways',
          color: Colors.white,
          fontSize: 20,
        ),
        backgroundColor: Colors.blue.shade900,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadPgList,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Stack(
        children: [
          isLoading
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade900),
                        strokeWidth: 3,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Loading Payment Gateways...',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                )
              : pgListResponse == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No data available',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _loadPgList,
                            icon: Icon(Icons.refresh),
                            label: Text('Retry'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade900,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    )
                  : pgListResponse!.pgList.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.payment_outlined,
                                size: 64,
                                color: Colors.grey.shade400,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'No payment gateways available',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            // List Section
                            Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                itemCount: pgListResponse!.pgList.length,
                                itemBuilder: (context, index) {
                                  return _buildPgListItem(
                                    pgListResponse!.pgList[index],
                                    index,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
          // Loading overlay for checking order status
          if (isCheckingOrderStatus)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade900),
                      strokeWidth: 3,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Checking Payment Status...',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // Loading overlay for booking process
          if (isBookingInProgress)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade900),
                      strokeWidth: 3,
                    ),
                    SizedBox(height: 20),
                    Text(
                      widget.bookingType == BookingType.bus ? 'Booking Bus Ticket...' : 'Booking Hotel...',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
