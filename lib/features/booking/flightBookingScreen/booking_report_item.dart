import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/network/flight_api.dart';
import '../../../core/network/hotel_api.dart';
import '../../../core/widgets/utils/comman_widget.dart';
import '../../../core/storage/shared_pref.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../../flights/data/models/ResponseModel/booking_report_model.dart';
import '../../flights/data/models/ResponseModel/pnr_details_model.dart';
import '../../flights/presentation/widgets/booking_detail.dart';
import '../../hotels/data/models/RequestModel/hotel_booking_detail_request.dart';
import '../../hotels/data/models/ResponseModel/hotel_booking_detail_response.dart';
import '../hotelBookingScreen/hotel_booking_detail.dart';

// Helper function to create booking response
NewBookingResponse createBookingResponse(Map<String, dynamic> data) {
  return NewBookingResponse.fromJson(data);
}

// Helper function to create hotel booking detail response
HotelBookingDetailResponse createHotelBookingDetailResponse(Map<String, dynamic> data) {
  return HotelBookingDetailResponse.fromJson(data);
}

Widget bookReportItem(BookingData bookingData, {bool isBus = false, bool isHotel = false}) {
  return Builder(
    builder: (BuildContext context) {
      return GestureDetector(
        onTap: () async {
          // Show loading dialog
          showDialog(
            context: context,
            barrierDismissible: false,
            barrierColor: Colors.black.withOpacity(0.5),
            builder: (BuildContext loadingContext) => PopScope(
              canPop: false,
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        color: isHotel
                            ? Colors.purple.shade700
                            : (isBus ? Colors.orange.shade700 : Colors.blue.shade700),
                      ),
                      SizedBox(height: 16),
                      CommonTextWidget.PoppinsMedium(
                        text: 'Loading booking details...',
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );

          try {
            Map<String, dynamic> apiResponse;
            
            // Get API response data based on booking type
            if (isHotel) {
              // Call hotel API for hotel bookings
              final hotelRequest = HotelBookingDetailRequest(
                agentId: SharedPref.HOTEL_AGENT_ID,
                refNum: bookingData.refNum,
              );
              apiResponse = await HotelApi.getBookingDetails(hotelRequest);
              //apiResponse = await readJsonHotelBookingDetailFromAssets();
            } else {
              // Call flight API for flight/bus bookings
              apiResponse = await FlightApi.getBookingDetails(bookingData.refNum);
            }

            // Close loading dialog
            if (Navigator.of(context, rootNavigator: true).canPop()) {
              Navigator.of(context, rootNavigator: true).pop();
            }

            if (apiResponse.isNotEmpty) {
              
              // Navigate to appropriate booking detail screen based on type
              if (isHotel) {
                // Use HotelBookingDetail for hotel bookings
                var hotelBookingResponse = createHotelBookingDetailResponse(apiResponse);
                Get.to(() => HotelBookingDetail(
                    bookingResponse: hotelBookingResponse,
                    refNum: bookingData.refNum
                ));
              } else {
                // Use BookingDetail for flight/bus bookings
                var bookingResponse = createBookingResponse(apiResponse);
                Get.to(() => BookingDetail(
                    bookingResponse: bookingResponse, isBus: isBus));
              }
            } else {
              showErrorToast("Failed to fetch booking details");
            }
          } catch (e) {
            // Close loading dialog on error
            if (Navigator.of(context, rootNavigator: true).canPop()) {
              Navigator.of(context, rootNavigator: true).pop();
            }
            
            print('Error fetching booking details: $e');
            showErrorToast("Error: ${e.toString()}");
          }
        },

        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Padding(
            padding: EdgeInsets.all(9.6), // Reduced from 12.0 (20% less)
            child: Container(
              width: Get.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    isHotel ? Colors.purple.shade50 : (isBus ? Colors.orange.shade50 : Colors.blue.shade50),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: isHotel
                        ? Colors.purple.withOpacity(0.1)
                        : (isBus
                            ? Colors.orange.withOpacity(0.1)
                            : Colors.blue.withOpacity(0.1)),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: isHotel
                      ? Colors.purple.shade200
                      : (isBus ? Colors.orange.shade200 : Colors.blue.shade200),
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  // Header section with gradient background
                  Container(
                    width: double.infinity,
                    padding:
                        EdgeInsets.all(12.8), // Reduced from 16.0 (20% less)
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isHotel
                            ? [
                                Colors.purple.shade600,
                                Colors.purple.shade800,
                              ]
                            : (isBus
                                ? [
                                    Colors.orange.shade600,
                                    Colors.orange.shade800,
                                  ]
                                : [
                                    Colors.blue.shade600,
                                    Colors.blue.shade800,
                                  ]),
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.0),
                        topRight: Radius.circular(16.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isHotel
                              ? Icons.hotel
                              : (isBus ? Icons.directions_bus : Icons.flight_takeoff),
                          color: Colors.white,
                          size: 20, // Reduced from 24 (20% less)
                        ),
                        SizedBox(width: 10), // Reduced from 12 (20% less)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isHotel
                                    ? "Hotel Booking"
                                    : (isBus ? "Bus Booking" : "Flight Booking"),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16, // Reduced from 18 (20% less)
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (bookingData.bookingStatus != "Failed")
                                Text(
                                  isHotel 
                                      ? "Confirmation: ${bookingData.confirmationNo!.isNotEmpty ? bookingData.confirmationNo : "No"}"
                                      : "PNR: ${bookingData.pnr}",
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 12, // Reduced from 14 (20% less)
                                  ),
                                ),
                            ],
                          ),
                        ),
                        // Status badge
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          // Reduced from 12,6 (20% less)
                          decoration: BoxDecoration(
                            color: bookingData.bookingStatus == "Failed" ||
                                    bookingData.bookingStatus == "Cancel"
                                ? Colors.red.shade400
                                : Colors.green.shade400,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            bookingData.bookingStatus,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11, // Reduced from 12 (20% less)
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Click indicator
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white.withOpacity(0.7),
                          size: 14,
                        ),
                      ],
                    ),
                  ),

                  // Content section
                  Padding(
                    padding:
                        EdgeInsets.all(12.8), // Reduced from 16.0 (20% less)
                    child: Column(
                      children: [
                        // Route information
                        Container(
                          padding: EdgeInsets.all(12.8),
                          // Reduced from 16 (20% less)
                          decoration: BoxDecoration(
                            color: isHotel
                                ? Colors.purple.shade50
                                : (isBus
                                    ? Colors.orange.shade50
                                    : Colors.blue.shade50),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: isHotel
                                    ? Colors.purple.shade200
                                    : (isBus
                                        ? Colors.orange.shade200
                                        : Colors.blue.shade200)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Icon(
                                        isHotel
                                            ? Icons.hotel
                                            : (isBus
                                                ? Icons.directions_bus
                                                : Icons.flight_takeoff),
                                        color: isHotel
                                            ? Colors.purple.shade700
                                            : (isBus
                                                ? Colors.orange.shade700
                                                : Colors.blue.shade700),
                                        size: 16),
                                    // Reduced from 20 (20% less)
                                    SizedBox(height: 6),
                                    // Reduced from 8 (20% less)
                                    Text(
                                      isHotel ? bookingData.checkIn! : bookingData.origin,
                                      style: TextStyle(
                                        fontSize: 14,
                                        // Reduced from 16 (20% less)
                                        fontWeight: FontWeight.bold,
                                        color: isHotel
                                            ? Colors.purple.shade800
                                            : (isBus
                                                ? Colors.orange.shade800
                                                : Colors.blue.shade800),
                                      ),
                                    ),
                                    Text(
                                      isHotel ? "Check In":"From",
                                      style: TextStyle(
                                        fontSize: 11,
                                        // Reduced from 12 (20% less)
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Icon(Icons.arrow_forward,
                                        color: Colors.grey.shade500),
                                    Container(
                                      width: 48, // Reduced from 60 (20% less)
                                      height: 2,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: isHotel
                                              ? [
                                                  Colors.purple.shade300,
                                                  Colors.purple.shade600
                                                ]
                                              : (isBus
                                                  ? [
                                                      Colors.orange.shade300,
                                                      Colors.orange.shade600
                                                    ]
                                                  : [
                                                      Colors.blue.shade300,
                                                      Colors.blue.shade600
                                                    ]),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Icon(
                                        isHotel
                                            ? Icons.hotel
                                            : (isBus
                                                ? Icons.directions_bus
                                                : Icons.flight_land),
                                        color: Colors.green.shade700,
                                        size: 16),
                                    // Reduced from 20 (20% less)
                                    SizedBox(height: 6),
                                    // Reduced from 8 (20% less)
                                    Text(
                                      isHotel ? bookingData.checkOut! : bookingData.destination,
                                      style: TextStyle(
                                        fontSize: 14,
                                        // Reduced from 16 (20% less)
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green.shade800,
                                      ),
                                    ),
                                    Text(
                                      isHotel ? "Check Out":"To",
                                      style: TextStyle(
                                        fontSize: 11,
                                        // Reduced from 12 (20% less)
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 13),
                        // Reduced from 16 (20% less)

                        // Details grid
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            children: isHotel ? [
                              // Hotel specific details
                              _buildDetailRow(
                                  Icons.calendar_today,
                                  "Booking Date",
                                  bookingData.bookingDate,
                                  Colors.orange),
                              if (bookingData.hotelName != null && bookingData.hotelName!.isNotEmpty)
                                _buildDetailRow(
                                    Icons.hotel,
                                    "Hotel Name",
                                    bookingData.hotelName!,
                                    Colors.purple),
                              if (bookingData.roomType != null && bookingData.roomType!.isNotEmpty)
                                _buildDetailRow(
                                    Icons.bed,
                                    "Room Type",
                                    bookingData.roomType!,
                                    Colors.blue),
                              if (bookingData.address != null && bookingData.address!.isNotEmpty)
                                _buildDetailRow(
                                    Icons.location_on,
                                    "Address",
                                    bookingData.address!,
                                    Colors.red),
                              _buildDetailRow(
                                  Icons.currency_rupee,
                                  "Amount",
                                  "₹${bookingData.debitAmount.isNotEmpty ? bookingData.debitAmount.replaceAll('\$', '') : bookingData.invoiceAmount.replaceAll('\$', '')}",
                                  Colors.green),
                              if (bookingData.confirmationNo != null && bookingData.confirmationNo!.isNotEmpty)
                                _buildDetailRow(
                                    Icons.confirmation_number,
                                    "Confirmation No",
                                    bookingData.confirmationNo!,
                                    Colors.teal),
                              _buildDetailRow(
                                  Icons.receipt,
                                  "Booking ID",
                                  bookingData.bookingId,
                                  Colors.indigo),
                            ] : [
                              // Flight/Bus details
                              _buildDetailRow(
                                  Icons.calendar_today,
                                  "Booking Date",
                                  bookingData.bookingDate,
                                  Colors.orange),
                              _buildDetailRow(Icons.schedule, "Depsarture",
                                  bookingData.departureDate, Colors.blue),
                              _buildDetailRow(Icons.receipt, "Reference",
                                  bookingData.refNum, Colors.purple),
                              _buildDetailRow(
                                  Icons.currency_rupee,
                                  "Amount",
                                  "₹${bookingData.invoiceAmount.replaceAll('\$', '')}",
                                  Colors.green),
                              _buildDetailRow(Icons.business, "Agency",
                                  SharedPref.agentId, Colors.indigo),
                            ],
                          ),
                        ),

                        SizedBox(height: 13),
                        // Reduced from 16 (20% less)

                        // Remark section
                        if (bookingData.remark.isNotEmpty)
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(10),
                            // Reduced from 12 (20% less)
                            decoration: BoxDecoration(
                              color: bookingData.remark.contains("Success")
                                  ? Colors.green.shade50
                                  : Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: bookingData.remark.contains("Success")
                                    ? Colors.green.shade200
                                    : Colors.red.shade200,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  bookingData.remark.contains("Success")
                                      ? Icons.check_circle
                                      : Icons.error,
                                  color: bookingData.remark.contains("Success")
                                      ? Colors.green.shade600
                                      : Colors.red.shade600,
                                  size: 16, // Reduced from 20 (20% less)
                                ),
                                SizedBox(width: 6), // Reduced from 8 (20% less)
                                Expanded(
                                  child: Text(
                                    "Remark: ${bookingData.remark}",
                                    style: TextStyle(
                                      color:
                                          bookingData.remark.contains("Success")
                                              ? Colors.green.shade700
                                              : Colors.red.shade700,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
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
    },
  );
}

Widget _buildDetailRow(
    IconData icon, String label, String value, Color iconColor) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
    // Reduced from 16,12 (20% less)
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Colors.grey.shade100, width: 1),
      ),
    ),
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(6), // Reduced from 8 (20% less)
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon,
              color: iconColor, size: 14), // Reduced from 18 (20% less)
        ),
        SizedBox(width: 10), // Reduced from 12 (20% less)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10, // Reduced from 12 (20% less)
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12, // Reduced from 14 (20% less)
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget buildProgressDot(int index) {
  return TweenAnimationBuilder<double>(
    duration: Duration(milliseconds: 600),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Container(
        width: 8,
        height: 8,
        margin: EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: Colors.blue.shade600.withOpacity(value),
          shape: BoxShape.circle,
        ),
      );
    },
  );
}
