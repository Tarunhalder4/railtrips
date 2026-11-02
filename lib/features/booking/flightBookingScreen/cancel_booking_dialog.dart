import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/network/flight_api.dart';
import '../../../core/storage/shared_pref.dart';
import '../../flights/data/models/RequestModel/cancel_ticket_request.dart';
import '../../flights/data/models/ResponseModel/pnr_details_model.dart';
import 'utils.dart';
import 'booking_report_controller.dart';

// Show cancel dialog with API response data for both bus and flight bookings
void showCancelBookingDialog(
    BuildContext context, NewBookingResponse bookingResponse, bool isBus) {
  String selectedCancellationType = 'full'; // Default selection
  bool isPassengerSelected = true; // Default checkbox state
  bool isSectorSelected = true; // Default checkbox state
  final TextEditingController _remarksController = TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            insetPadding: EdgeInsets.all(8), // 8dp padding from screen edges
            child: Container(
              width: MediaQuery.of(context).size.width -
                  16, // Full width minus padding
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height -
                    16, // Full height minus padding
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade600,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            isBus
                                ? 'Cancel Bus Booking'
                                : 'Cancel Flight Booking',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        // Close button (cross icon)
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // PNR Header
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isBus
                                  ? Colors.orange.shade50
                                  : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: isBus
                                      ? Colors.orange.shade200
                                      : Colors.blue.shade200),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.confirmation_number,
                                    color: isBus
                                        ? Colors.orange.shade700
                                        : Colors.blue.shade700),
                                SizedBox(width: 8),
                                Text(
                                  'PNR: ${bookingResponse.pnr}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isBus
                                        ? Colors.orange.shade800
                                        : Colors.blue.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),

                          // Flight/Bus Details Section
                          buildSectionHeader(
                              isBus ? 'Bus Details' : 'Flight Details',
                              isBus ? Icons.directions_bus : Icons.flight,
                              isBus: isBus),
                          _buildFlightDetailsRow(bookingResponse, isBus),
                          SizedBox(height: 16),

                          // Passenger Details Section
                          buildSectionHeader('Passenger Details', Icons.person,
                              isBus: isBus),
                          buildPassengerDetailsRowNewBooking(bookingResponse,
                              isBus: isBus),
                          SizedBox(height: 16),

                          // Payment Details Section
                          buildSectionHeader('Payment Details', Icons.payment,
                              isBus: isBus),
                          buildPaymentDetailsRowNewBooking(bookingResponse,
                              isBus: isBus),
                          SizedBox(height: 16),

                          // Cancellation Options Section
                          buildSectionHeader(
                              'Cancellation Options', Icons.cancel,
                              isBus: isBus),

                          // Radio Buttons for Cancellation Type
                          Column(
                            children: [
                              RadioListTile<String>(
                                title: Text('Full Cancellation'),
                                value: 'full',
                                groupValue: selectedCancellationType,
                                onChanged: (value) {
                                  setState(() {
                                    selectedCancellationType = value!;
                                  });
                                },
                                activeColor: isBus
                                    ? Colors.orange.shade600
                                    : Colors.blue.shade600,
                              ),
                              // Only show Partial Cancellation for flights, not for bus
                              if (!isBus) ...[
                                RadioListTile<String>(
                                  title: Text('Partial Cancellation'),
                                  value: 'partial',
                                  groupValue: selectedCancellationType,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedCancellationType = value!;
                                    });
                                  },
                                  activeColor: Colors.blue.shade600,
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 16),

                          // Dynamic Content based on selection
                          buildDynamicContentNewBooking(
                              selectedCancellationType,
                              bookingResponse,
                              isPassengerSelected,
                              isSectorSelected, (passengerValue, sectorValue) {
                            setState(() {
                              isPassengerSelected = passengerValue;
                              isSectorSelected = sectorValue;
                            });
                          }, isBus: isBus),

                          // Remarks Field - Only visible for Full/Partial Cancellation
                          if (selectedCancellationType != 'charge') ...[
                            SizedBox(height: 16),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.edit_note,
                                          color: isBus
                                              ? Colors.orange.shade600
                                              : Colors.blue.shade600,
                                          size: 20),
                                      SizedBox(width: 8),
                                      Text(
                                        'Remarks:',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey.shade700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  TextField(
                                    controller: _remarksController,
                                    decoration: InputDecoration(
                                      hintText: 'Enter cancellation remarks...',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      contentPadding: EdgeInsets.all(12),
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                    maxLines: 3,
                                    onChanged: (value) {
                                      setState(() {
                                        // Update remarks for validation
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],

                          // Informational text
                          SizedBox(height: 8),
                          if (selectedCancellationType == 'full' ||
                              selectedCancellationType == 'partial')
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: isBus
                                    ? Colors.orange.shade50
                                    : Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                    color: isBus
                                        ? Colors.orange.shade200
                                        : Colors.blue.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.info,
                                      color: isBus
                                          ? Colors.orange.shade600
                                          : Colors.blue.shade600,
                                      size: 16),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Cancellation charges will be displayed above. Please review before proceeding.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isBus
                                            ? Colors.orange.shade700
                                            : Colors.blue.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else if (_remarksController.text.trim().isEmpty)
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border:
                                    Border.all(color: Colors.orange.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.warning,
                                      color: Colors.orange.shade600, size: 16),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Please enter remarks to proceed with cancellation.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.orange.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Actions
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ),
                        SizedBox(width: 12),
                        // Show Proceed button only when not "Get Cancellation Charge" and remarks are filled
                        if (selectedCancellationType != 'charge' &&
                            _remarksController.text.trim().isNotEmpty) ...[
                          ElevatedButton(
                            onPressed: () async {
                              await _processCancellation(
                                context,
                                bookingResponse,
                                selectedCancellationType,
                                _remarksController.text.trim(),
                                isPassengerSelected,
                                isSectorSelected,
                                isBus,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade600,
                              foregroundColor: Colors.white,
                            ),
                            child: Text('Proceed'),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

// Build flight/bus details row using NewBookingResponse data
Widget _buildFlightDetailsRow(NewBookingResponse bookingResponse, bool isBus) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      children: [
        // Header row - all headers at same height
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                isBus ? 'Bus' : 'Flight',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                isBus ? 'Boarding' : 'Departing',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                isBus ? 'Dropping' : 'Arriving',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                'Status',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        // Data row
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bookingResponse.segments?.isNotEmpty == true
                        ? (bookingResponse.segments![0].number?.isNotEmpty ==
                                true
                            ? bookingResponse.segments![0].number!
                            : (bookingResponse
                                        .segments![0].operator?.isNotEmpty ==
                                    true
                                ? bookingResponse.segments![0].operator!
                                : (isBus ? 'Bus Service' : 'Flight Service')))
                        : (isBus ? 'Bus Service' : 'Flight Service'),
                    // style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    bookingResponse.segments?.isNotEmpty == true
                        ? (bookingResponse.segments![0].classType?.isNotEmpty ==
                                true
                            ? (isBus
                                ? 'Type: ${bookingResponse.segments![0].classType}'
                                : 'Craft: ${bookingResponse.segments![0].classType}')
                            : (bookingResponse.segments![0].operatorCode
                                        ?.isNotEmpty ==
                                    true
                                ? (isBus
                                    ? 'Type: ${bookingResponse.segments![0].operatorCode}'
                                    : 'Craft: ${bookingResponse.segments![0].operatorCode}')
                                : (isBus
                                    ? 'Type: Standard'
                                    : 'Craft: Standard')))
                        : (isBus ? 'Type: Standard' : 'Craft: Standard'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bookingResponse.origin ?? ''),
                  Text(bookingResponse.segments?.isNotEmpty == true
                      ? (bookingResponse.segments![0].pickupTime?.isNotEmpty ==
                              true
                          ? bookingResponse.segments![0].pickupTime!
                          : bookingResponse.departureDate ?? '')
                      : bookingResponse.departureDate ?? ''),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bookingResponse.destination ?? ''),
                  Text(bookingResponse.segments?.isNotEmpty == true
                      ? (bookingResponse.segments![0].dropTime?.isNotEmpty ==
                              true
                          ? bookingResponse.segments![0].dropTime!
                          : '')
                      : ''),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bookingResponse.bookingStatus ?? ''),
                  Text(bookingResponse.segments?.isNotEmpty == true
                      ? (isBus
                          ? (bookingResponse.passengers?.isNotEmpty == true
                              ? 'Seat: ${bookingResponse.passengers![0].seatNo ?? 'N/A'}'
                              : 'Seat: N/A')
                          : (bookingResponse.segments![0].baggage?.isNotEmpty ==
                                  true
                              ? 'Baggage: ${bookingResponse.segments![0].baggage}'
                              : 'Baggage: N/A'))
                      : (isBus ? 'Seat: N/A' : 'Baggage: N/A')),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isBus ? Colors.orange.shade50 : Colors.blue.shade50,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            isBus
                ? '*Please verify bus timings prior to departure'
                : '*Please verify flight times with the airlines prior to departure',
            style: TextStyle(
              color: isBus ? Colors.orange.shade700 : Colors.blue.shade700,
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ],
    ),
  );
}

// Process cancellation request
Future<void> _processCancellation(
  BuildContext context,
  NewBookingResponse bookingResponse,
  String selectedCancellationType,
  String remarks,
  bool isPassengerSelected,
  bool isSectorSelected,
  bool isBus,
) async {
  try {
    // Show loading indicator
    Get.dialog(
      Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 40),
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Animated loading icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: isBus ? Colors.orange.shade50 : Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                        isBus ? Colors.orange.shade600 : Colors.blue.shade600),
                    backgroundColor:
                        isBus ? Colors.orange.shade100 : Colors.blue.shade100,
                  ),
                ),
              ),
              SizedBox(height: 24),

              // Main title
              Text(
                'Processing Request',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              SizedBox(height: 12),

              // Subtitle
              Text(
                'Please wait while we process your\ncancellation request...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 20),

              // Progress indicator dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildProgressDot(0),
                  SizedBox(width: 8),
                  buildProgressDot(1),
                  SizedBox(width: 8),
                  buildProgressDot(2),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.5),
    );

    // Determine request type based on cancellation type
    String requestType;
    String cancellationType;

    if (selectedCancellationType == 'full') {
      requestType = "1"; // FullCancellation
      cancellationType = "3";
    } else if (selectedCancellationType == 'partial') {
      requestType = "2"; // PartialCancellation
      cancellationType = "3";
    } else {
      requestType = "1"; // Default to FullCancellation
      cancellationType = "3";
    }

    // Create cancel ticket request
    final cancelRequest = CancelTicketRequest(
      agentId: SharedPref.agentId,
      refNum: bookingResponse.refNum?.isNotEmpty == true
          ? bookingResponse.refNum!
          : "F201006",
      requestType: requestType,
      cancellationType: cancellationType,
      responseType: SharedPref.RESPONSE_TYPE,
      remark: remarks.isNotEmpty ? remarks : "Customer requested cancellation",
    );

    // Call the cancel ticket API
    await FlightApi.cancelTicket(cancelRequest, isBus);
    // Close loading dialog
    Navigator.of(context).pop();

    // Close the cancel dialog
    Navigator.of(context).pop();

    // Refresh the booking report to reflect the cancellation
    try {
      // Small delay to ensure API processing is complete
      await Future.delayed(Duration(milliseconds: 500));

      final bookingController = Get.find<BookingReportController>();
      await bookingController.refreshBookings();
      print("Booking report refreshed successfully");
    } catch (e) {
      print("Error refreshing booking report: $e");
    }

    // Show success message
    Get.snackbar(
      '✅ Success',
      'Your cancellation request has been submitted successfully!\nReference: ${bookingResponse.refNum}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      duration: Duration(seconds: 5),
      margin: EdgeInsets.all(16),
      borderRadius: 12,
      icon: Icon(
        Icons.check_circle,
        color: Colors.white,
        size: 28,
      ),
      shouldIconPulse: true,
      titleText: Text(
        '✅ Success',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      messageText: Text(
        'Your cancellation request has been submitted successfully!\nReference: ${bookingResponse.refNum}\nBooking list has been updated.',
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          height: 1.3,
        ),
      ),
    );

    // Log the response for debugging
    // print("Cancel ticket response: $response");
  } catch (e) {
    // Close loading dialog if it's open
    Navigator.of(context).pop();
    // Close the cancel dialog
    Navigator.of(context).pop();
  }
}
