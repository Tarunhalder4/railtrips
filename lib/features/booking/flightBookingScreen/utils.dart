import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/network/flight_api.dart';
import '../../flights/data/models/RequestModel/cancellation_charges_request.dart';
import '../../flights/data/models/ResponseModel/booking_report_model.dart';
import '../../flights/data/models/ResponseModel/pnr_details_model.dart';

Widget buildProgressDot(int index) {
  return TweenAnimationBuilder<double>(
    duration: Duration(milliseconds: 600),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: Colors.blue.shade600.withOpacity(0.3 + (0.7 * value)),
          shape: BoxShape.circle,
        ),
      );
    },
  );
}

// Build section header
Widget buildSectionHeader(String title, IconData icon, {bool isBus = false}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: isBus ? Colors.orange.shade600 : Colors.blue.shade600,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Row(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}

Widget buildPaymentDetailsRow(BookingData bookingData, {bool isBus = false}) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Base Fare',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('₹${bookingData.baseFare.replaceAll('\$', '')}'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Taxes',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('₹${bookingData.tax.replaceAll('\$', '')}'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isBus ? 'Service Charges' : 'Other Charges',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('₹0'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Payable',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text(
                    '₹${bookingData.invoiceAmount.replaceAll('\$', '')}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// Build passenger details row
Widget buildPassengerDetailsRow(BookingData bookingData, {bool isBus = false}) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Passenger Name',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('Mr mohd mohtsim'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Type',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('Adult'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isBus ? 'Seat Number' : 'Ticket Number',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text(bookingData.pnr),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isBus ? 'Boarding Point' : 'Frequent Flyer',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700),
                  ),
                  Text('-'),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildDynamicContent(
    String cancellationType,
    BookingData bookingData,
    bool isPassengerSelected,
    bool isSectorSelected,
    Function(bool, bool) onCheckboxChanged,
    {bool isBus = false}) {
  switch (cancellationType) {
    case 'charge':
      return _buildCancellationChargesButton(bookingData, requestType: "1");
    case 'full':
      return Column(
        children: [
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
                  isBus ? 'Cancel Full BUS BOOKING' : 'Cancel Full TICKET',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade800,
                  ),
                ),
                SizedBox(height: 8),
                Text(isBus
                    ? 'This will cancel the entire bus booking for all passengers.'
                    : 'This will cancel the entire booking for all passengers.'),
                SizedBox(height: 8),
                Text('⚠️ This action cannot be undone.'),
              ],
            ),
          ),
          SizedBox(height: 16),
          _buildCancellationChargesButton(bookingData, requestType: "1"),
        ],
      );
    case 'partial':
      return Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isBus
                      ? 'Cancel Partial BUS BOOKING'
                      : 'Cancel Partial TICKET',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
                SizedBox(height: 8),
                Text(isBus
                    ? 'Select specific passengers or routes to cancel:'
                    : 'Select specific passengers or sectors to cancel:'),
                SizedBox(height: 8),
                CheckboxListTile(
                  title: Text('Mr mohd mohtsim'),
                  value: isPassengerSelected,
                  onChanged: (value) {
                    onCheckboxChanged(value!, isSectorSelected);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  title: Text(
                      '${bookingData.origin} to ${bookingData.destination}'),
                  value: isSectorSelected,
                  onChanged: (value) {
                    onCheckboxChanged(isPassengerSelected, value!);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          _buildCancellationChargesButton(bookingData, requestType: "2"),
        ],
      );
    default:
      return SizedBox.shrink();
  }
}

// Build cancellation charges button (replaces automatic API call)
Widget _buildCancellationChargesButton(BookingData bookingData,
    {String? requestType}) {
  return Builder(
    builder: (context) {
      return CancellationChargesButton(
        bookingData: bookingData,
        requestType: requestType,
        onChargesLoaded: (chargesData) {
          _showCancellationChargesDialog(context, chargesData, requestType);
        },
      );
    },
  );
}

// Show cancellation charges in a dialog
void _showCancellationChargesDialog(BuildContext context,
    Map<String, dynamic> chargesData, String? requestType) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Row(
        children: [
          Icon(Icons.calculate, color: Colors.blue.shade600),
          SizedBox(width: 8),
          Text('Cancellation Charges'),
        ],
      ),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.8, // 80% of screen width
        constraints: BoxConstraints(
          maxWidth: 500, // Maximum width
          maxHeight:
              MediaQuery.of(context).size.height * 0.6, // 60% of screen height
        ),
        child: SingleChildScrollView(
          child: _buildCancellationChargesDisplay(chargesData, requestType),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Close'),
        ),
      ],
    ),
  );
}

// Build cancellation charges display (modified to accept data directly)
Widget _buildCancellationChargesDisplay(
    Map<String, dynamic> chargesData, String? requestType) {
  try {
    // Debug: Print the received data
    print("=== CANCELLATION CHARGES DATA ===");
    print("tarun Raw chargesData: $chargesData");
    print("tarun RequestType: $requestType");

    // Parse the JSON data to get RefundAmount and CancellationCharge
    dynamic data;
    // Try different possible data structures
    if (chargesData.containsKey('data')) {
      data = chargesData['data'];
      print("tarun Using 'data' key: $data");
    } else if (chargesData.containsKey('Response')) {
      var response = chargesData['Response'];
      data = response;
      print("tarun Raw chargesData:  $data");
    }

    // Extract RefundAmount and CancellationCharge
    double refundAmount = 0.0;
    double cancellationCharge = 0.0;

    if (data is Map<String, dynamic>) {
      refundAmount =
          (data['RefundAmount'] ?? data['refundAmount'] ?? 0).toDouble();
      cancellationCharge =
          (data['CancellationCharge'] ?? data['cancellationCharge'] ?? 0)
              .toDouble();
      print(
          "RefundAmount: $refundAmount, CancellationCharge: $cancellationCharge");
    }

    print("=== END CANCELLATION CHARGES DATA ===");

    // Show beautiful refund and cancellation charge display
    return _buildBeautifulChargesDisplay(refundAmount, cancellationCharge);
  } catch (e) {
    print("tarun exception  $e");

    return Container(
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
            'Data Parse Error',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text('Failed to parse cancellation charges data: $e'),
        ],
      ),
    );
  }
}

// Build beautiful charges display showing only RefundAmount and CancellationCharge
Widget _buildBeautifulChargesDisplay(
    double refundAmount, double cancellationCharge) {
  return Container(
    padding: EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.blue.shade50,
          Colors.blue.shade100,
        ],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.blue.shade200, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.blue.shade100,
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      children: [
        // Header
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.account_balance_wallet,
                color: Colors.white,
                size: 24,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cancellation Summary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                  Text(
                    'Refund & Charges Details',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 20),

        // Refund Amount Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.monetization_on,
                    color: Colors.green.shade600,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Refund Amount',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                '₹${refundAmount.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
              Text(
                'Amount to be refunded',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.green.shade600,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 12),

        // Cancellation Charge Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.red.shade200),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.remove_circle_outline,
                    color: Colors.red.shade600,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Cancellation Charge',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.red.shade700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                '₹${cancellationCharge.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade700,
                ),
              ),
              Text(
                'Deduction from refund',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red.shade600,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16),
      ],
    ),
  );
}

// GetX Controller for cancellation charges button
class CancellationChargesController extends GetxController {
  final RxBool isLoading = false.obs;

  Future<Map<String, dynamic>?> getCancellationCharges(
      BookingData bookingData, String? requestType) async {
    try {
      isLoading.value = true;

      // Create cancellation charges request
      final request = CancellationChargesRequest(
        refNum: bookingData.refNum.isNotEmpty ? bookingData.refNum : "F201006",
        requestType: requestType ?? "1", // Default to FullCancellation
        responseType: "2",
      );

      // Call the live API
      final result = await FlightApi.cancellationCharges(request);
      isLoading.value = false;
      return result;
    } catch (e) {
      isLoading.value = false;
      showErrorDialog(Get.context!, e.toString());
      return null;
    }
  }
}

// GetX Widget for cancellation charges button
class CancellationChargesButton extends StatelessWidget {
  final BookingData bookingData;
  final String? requestType;
  final Function(Map<String, dynamic>) onChargesLoaded;

  const CancellationChargesButton({
    required this.bookingData,
    required this.requestType,
    required this.onChargesLoaded,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CancellationChargesController());

    return Column(
      children: [
        // Button to load cancellation charges
        Container(
          width: double.infinity,
          child: Obx(() => ElevatedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        try {
                          // Call the API to get cancellation charges
                          final chargesData = await controller
                              .getCancellationCharges(bookingData, requestType);

                          print("tarun chargesData: $chargesData");
                          // Show the charges in a dialog
                          if (chargesData != null) {
                            onChargesLoaded(chargesData);
                          }
                        } catch (e) {
                          print("Error in button click: $e");
                        }
                      },
                icon: controller.isLoading.value
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Icon(Icons.calculate, color: Colors.white),
                label: Text(
                  controller.isLoading.value
                      ? 'Loading Charges...'
                      : 'View Cancellation Charges',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: controller.isLoading.value
                      ? Colors.blue.shade400
                      : Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              )),
        ),
        SizedBox(height: 8),
        // Info text
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue.shade600, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Click the button above to view detailed cancellation charges for this booking.',
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void showErrorDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
            },
            child: Text("Cancel"),
          ),
        ],
      );
    },
  );
}

// Overloaded functions for NewBookingResponse
Widget buildPaymentDetailsRowNewBooking(NewBookingResponse bookingResponse,
    {bool isBus = false}) {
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
          children: [
            Expanded(
              child: Text(
                'Base Fare',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                'Taxes',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                isBus ? 'Service Charges' : 'Other Charges',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                'Total Payable',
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
              child: Text(
                  '₹${bookingResponse.baseFare?.replaceAll('\$', '') ?? '0'}'),
            ),
            Expanded(
              child:
                  Text('₹${bookingResponse.tax?.replaceAll('\$', '') ?? '0'}'),
            ),
            Expanded(
              child: Text('₹0'),
            ),
            Expanded(
              child: Text(
                '₹${bookingResponse.invoiceAmount?.replaceAll('\$', '') ?? '0'}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.green.shade700,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildPassengerDetailsRowNewBooking(NewBookingResponse bookingResponse,
    {bool isBus = false}) {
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
          children: [
            Expanded(
              child: Text(
                'Passenger Name',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                'Type',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                isBus ? 'Seat Number' : 'Ticket Number',
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.grey.shade700),
              ),
            ),
            Expanded(
              child: Text(
                isBus ? 'Boarding Point' : 'Frequent Flyer',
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
              child: Text(bookingResponse.passengers?.isNotEmpty == true
                  ? '${bookingResponse.passengers![0].title ?? ''} ${bookingResponse.passengers![0].firstName ?? ''} ${bookingResponse.passengers![0].lastName ?? ''}'
                      .trim()
                  : 'N/A'),
            ),
            Expanded(
              child: Text(bookingResponse.passengers?.isNotEmpty == true
                  ? bookingResponse.passengers![0].paxType ?? 'Adult'
                  : 'Adult'),
            ),
            Expanded(
              child: Text(bookingResponse.passengers?.isNotEmpty == true
                  ? (isBus
                      ? (bookingResponse.passengers![0].seatNo ?? 'N/A')
                      : (bookingResponse.passengers![0].ticketNo ??
                          bookingResponse.pnr ??
                          'N/A'))
                  : (bookingResponse.pnr ?? 'N/A')),
            ),
            Expanded(
              child: Text(bookingResponse.segments?.isNotEmpty == true
                  ? (isBus ? (bookingResponse.segments![0].origin ?? '-') : '-')
                  : '-'),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildDynamicContentNewBooking(
    String cancellationType,
    NewBookingResponse bookingResponse,
    bool isPassengerSelected,
    bool isSectorSelected,
    Function(bool, bool) onCheckboxChanged,
    {bool isBus = false}) {
  switch (cancellationType) {
    case 'charge':
      return _buildCancellationChargesButtonNewBooking(bookingResponse,
          requestType: "1");
    case 'full':
      return Column(
        children: [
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
                  isBus ? 'Cancel Full BUS BOOKING' : 'Cancel Full TICKET',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade800,
                  ),
                ),
                SizedBox(height: 8),
                Text(isBus
                    ? 'This will cancel the entire bus booking for all passengers.'
                    : 'This will cancel the entire booking for all passengers.'),
                SizedBox(height: 8),
                Text('⚠️ This action cannot be undone.'),
              ],
            ),
          ),
          SizedBox(height: 16),
          _buildCancellationChargesButtonNewBooking(bookingResponse,
              requestType: "1"),
        ],
      );
    case 'partial':
      return Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isBus
                      ? 'Cancel Partial BUS BOOKING'
                      : 'Cancel Partial TICKET',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
                SizedBox(height: 8),
                Text(isBus
                    ? 'Select specific passengers or routes to cancel:'
                    : 'Select specific passengers or sectors to cancel:'),
                SizedBox(height: 8),
                CheckboxListTile(
                  title: Text('Mr mohd mohtsim'),
                  value: isPassengerSelected,
                  onChanged: (value) {
                    onCheckboxChanged(value!, isSectorSelected);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  title: Text(
                      '${bookingResponse.origin} to ${bookingResponse.destination}'),
                  value: isSectorSelected,
                  onChanged: (value) {
                    onCheckboxChanged(isPassengerSelected, value!);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          _buildCancellationChargesButtonNewBooking(bookingResponse,
              requestType: "2"),
        ],
      );
    default:
      return SizedBox.shrink();
  }
}

Widget _buildCancellationChargesButtonNewBooking(
    NewBookingResponse bookingResponse,
    {String? requestType}) {
  return Builder(
    builder: (context) {
      return CancellationChargesButtonNewBooking(
        bookingResponse: bookingResponse,
        requestType: requestType,
        onChargesLoaded: (chargesData) {
          _showCancellationChargesDialog(context, chargesData, requestType);
        },
      );
    },
  );
}

class CancellationChargesButtonNewBooking extends StatelessWidget {
  final NewBookingResponse bookingResponse;
  final String? requestType;
  final Function(Map<String, dynamic>) onChargesLoaded;

  const CancellationChargesButtonNewBooking({
    required this.bookingResponse,
    required this.requestType,
    required this.onChargesLoaded,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CancellationChargesControllerNewBooking());

    return Column(
      children: [
        // Button to load cancellation charges
        Container(
          width: double.infinity,
          child: Obx(() => ElevatedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        try {
                          // Call the API to get cancellation charges
                          final chargesData =
                              await controller.getCancellationCharges(
                                  bookingResponse, requestType);

                          print("tarun chargesData: $chargesData");
                          // Show the charges in a dialog
                          if (chargesData != null) {
                            onChargesLoaded(chargesData);
                          }
                        } catch (e) {
                          print("Error in button click: $e");
                        }
                      },
                icon: controller.isLoading.value
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Icon(Icons.calculate, color: Colors.white),
                label: Text(
                  controller.isLoading.value
                      ? 'Loading Charges...'
                      : 'View Cancellation Charges',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: controller.isLoading.value
                      ? Colors.blue.shade400
                      : Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              )),
        ),
        SizedBox(height: 8),
        // Info text
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue.shade600, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Click the button above to view detailed cancellation charges for this booking.',
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CancellationChargesControllerNewBooking extends GetxController {
  final RxBool isLoading = false.obs;

  Future<Map<String, dynamic>?> getCancellationCharges(
      NewBookingResponse bookingResponse, String? requestType) async {
    try {
      isLoading.value = true;

      // Create cancellation charges request
      final request = CancellationChargesRequest(
        refNum: bookingResponse.refNum?.isNotEmpty == true
            ? bookingResponse.refNum!
            : "F201006",
        requestType: requestType ?? "1", // Default to FullCancellation
        responseType: "2",
      );

      // Call the live API
      final result = await FlightApi.cancellationCharges(request);
      isLoading.value = false;
      return result;
    } catch (e) {
      isLoading.value = false;
      showErrorDialog(Get.context!, e.toString());
      return null;
    }
  }
}
