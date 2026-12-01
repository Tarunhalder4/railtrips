import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/utils/comman_widget.dart';
import '../../../booking/flightBookingScreen/cancel_booking_dialog.dart';
import '../../data/models/ResponseModel/pnr_details_model.dart';

class BookingDetail extends StatelessWidget {
  final NewBookingResponse? bookingResponse;
  final bool isBus;
  final bool isHotel;

  const BookingDetail(
      {super.key, required this.bookingResponse, this.isBus = false, this.isHotel = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isBus ? 'Bus Booking Details' : 'Flight Booking Details',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: isBus ? Colors.orange.shade700 : Colors.blue.shade700,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              isBus ? Colors.orange.shade50 : Colors.blue.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Flight Route Card
              _buildRouteCard(),
              SizedBox(height: 12), // Reduced from 16 to 12

              // Passenger Details Card
              _buildPassengerDetailsCard(),
              SizedBox(height: 12),

              // Booking Information Card
              _buildBookingInfoCard(),
              SizedBox(height: 12), // Reduced from 16 to 12

              // Financial Details Card
              _buildFinancialCard(),
              SizedBox(height: 12), // Reduced from 16 to 12

              // Additional Details Card
              _buildAdditionalDetailsCard(),
              SizedBox(height: 12),

              // Action Buttons Card
              bookingResponse?.bookingStatus == "Confirm"
                  ? _buildActionButtonsCard()
                  : SizedBox.shrink(),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRouteCard() {
    return Container(
      width: double.infinity, // Restored to full width
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding:
            EdgeInsets.all(12), // Reduced padding from 16 to 12 for less height
        child: Column(
          children: [
            Text(
              isBus ? 'Bus Route' : 'Flight Route',
              style: TextStyle(
                fontSize: 14, // Reduced from 16 to 14
                fontWeight: FontWeight.bold,
                color: isBus ? Colors.orange.shade800 : Colors.blue.shade800,
              ),
            ),
            SizedBox(height: 12), // Reduced from 16 to 12
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Icon(
                        isBus ? Icons.directions_bus : Icons.flight_takeoff,
                        color: isBus
                            ? Colors.orange.shade700
                            : Colors.blue.shade700,
                        size: 20, // Reduced from 24 to 20
                      ),
                      SizedBox(height: 6), // Reduced from 8 to 6
                      Text(
                        bookingResponse?.origin ?? '',
                        style: TextStyle(
                          fontSize: 16, // Reduced from 18 to 16
                          fontWeight: FontWeight.bold,
                          color: isBus
                              ? Colors.orange.shade800
                              : Colors.blue.shade800,
                        ),
                      ),
                      Text(
                        'From',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.arrow_forward, color: Colors.grey.shade500),
                      Container(
                        width: 80,
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isBus
                                ? [
                                    Colors.orange.shade300,
                                    Colors.orange.shade600
                                  ]
                                : [Colors.blue.shade300, Colors.blue.shade600],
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
                        isBus ? Icons.directions_bus : Icons.flight_land,
                        color: Colors.green.shade700,
                        size: 20, // Reduced from 24 to 20
                      ),
                      SizedBox(height: 6), // Reduced from 8 to 6
                      Text(
                        bookingResponse?.destination ?? '',
                        style: TextStyle(
                          fontSize: 16, // Reduced from 18 to 16
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade800,
                        ),
                      ),
                      Text(
                        'To',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingInfoCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Booking Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isBus ? Colors.orange.shade800 : Colors.blue.shade800,
              ),
            ),
            SizedBox(height: 16),
            _buildInfoRow(Icons.calendar_today, 'Booking Date',
                bookingResponse?.bookingDate ?? '', Colors.orange),
            _buildInfoRow(Icons.schedule, 'Departure Date',
                bookingResponse?.departureDate ?? '', Colors.blue),
            _buildInfoRow(Icons.receipt, 'Reference Number',
                bookingResponse?.refNum ?? '', Colors.purple),
            if (bookingResponse?.bookingStatus != "Failed")
              _buildInfoRow(Icons.confirmation_number, 'PNR',
                  bookingResponse?.pnr ?? '', Colors.indigo),
            _buildInfoRow(Icons.person, 'Traveler Code',
                bookingResponse?.travelerCode ?? '', Colors.teal),
          ],
        ),
      ),
    );
  }

  Widget _buildFinancialCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Financial Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isBus ? Colors.orange.shade800 : Colors.blue.shade800,
              ),
            ),
            SizedBox(height: 16),
            _buildInfoRow(
                Icons.attach_money,
                'Base Fare',
                '₹${bookingResponse?.baseFare?.replaceAll('\$', '') ?? '0'}',
                Colors.green),
            _buildInfoRow(
                Icons.receipt_long,
                'Tax',
                '₹${bookingResponse?.tax?.replaceAll('\$', '') ?? '0'}',
                Colors.orange),
            _buildInfoRow(
                Icons.account_balance,
                'Portal Charge',
                '₹${bookingResponse?.portalCharge?.replaceAll('\$', '') ?? '0'}',
                Colors.red),
            _buildInfoRow(
                Icons.percent,
                'Commission',
                '₹${bookingResponse?.commission?.replaceAll('\$', '') ?? '0'}',
                Colors.purple),
            _buildInfoRow(
                Icons.account_balance_wallet,
                'TDS',
                '₹${bookingResponse?.tds?.replaceAll('\$', '') ?? '0'}',
                Colors.indigo),
            _buildInfoRow(
                Icons.luggage,
                'Baggage Price',
                '₹${bookingResponse?.baggagePrice?.replaceAll('\$', '') ?? '0'}',
                Colors.teal),
            _buildInfoRow(
                Icons.restaurant,
                'Meal Price',
                '₹${bookingResponse?.mealPrice?.replaceAll('\$', '') ?? '0'}',
                Colors.amber),
            _buildInfoRow(
                Icons.trending_up,
                'Markup',
                '₹${bookingResponse?.markup?.replaceAll('\$', '') ?? '0'}',
                Colors.cyan),
            _buildInfoRow(
                Icons.account_balance,
                'Debit Amount',
                '₹${bookingResponse?.debitAmount?.replaceAll('\$', '') ?? '0'}',
                Colors.deepOrange),
            _buildInfoRow(
                Icons.payment,
                'Invoice Amount',
                '₹${bookingResponse?.invoiceAmount?.replaceAll('\$', '') ?? '0'}',
                Colors.green.shade700),
          ],
        ),
      ),
    );
  }

  Widget _buildPassengerDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Passenger Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isBus ? Colors.orange.shade800 : Colors.blue.shade800,
              ),
            ),
            SizedBox(height: 16),
            if (bookingResponse?.passengers != null &&
                bookingResponse!.passengers!.isNotEmpty)
              ...bookingResponse!.passengers!
                  .map((passenger) => _buildPassengerRow(passenger))
                  .toList()
            else
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline,
                        color: Colors.grey.shade600, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'No passenger information available',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPassengerRow(dynamic passenger) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isBus ? Colors.orange.shade100 : Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.person,
                  color: isBus ? Colors.orange.shade700 : Colors.blue.shade700,
                  size: 20,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${passenger.title ?? ''} ${passenger.firstName ?? ''} ${passenger.middleName ?? ''} ${passenger.lastName ?? ''}'
                          .trim(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Passenger Type: ${passenger.paxType ?? 'Adult'}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildPassengerInfoItem(
                  'Seat Number',
                  passenger.seatNo ?? 'Not Assigned',
                  Icons.event_seat,
                ),
              ),
              // Expanded(
              //   child: _buildPassengerInfoItem(
              //     'Ticket Number',
              //     passenger.ticketNo ?? 'N/A',
              //     Icons.confirmation_number,
              //   ),
              // ),
            ],
          ),
          if (passenger.idProof != null && passenger.idProof!.isNotEmpty) ...[
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildPassengerInfoItem(
                    'ID Proof',
                    passenger.idProof ?? '',
                    Icons.credit_card,
                  ),
                ),
                Expanded(
                  child: _buildPassengerInfoItem(
                    'ID Valid Date',
                    passenger.idValidDate ?? 'N/A',
                    Icons.badge,
                  ),
                ),
              ],
            ),
          ],
          if (passenger.dob != null && passenger.dob!.isNotEmpty) ...[
            SizedBox(height: 8),
            _buildPassengerInfoItem(
              'Date of Birth',
              passenger.dob ?? '',
              Icons.cake,
            ),
          ],
          if (passenger.gender != null && passenger.gender!.isNotEmpty) ...[
            SizedBox(height: 8),
            _buildPassengerInfoItem(
              'Gender',
              passenger.gender ?? '',
              Icons.person,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPassengerInfoItem(String label, String value, IconData icon) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: Colors.grey.shade600),
              SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade800,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdditionalDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Additional Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isBus ? Colors.orange.shade800 : Colors.blue.shade800,
              ),
            ),
            SizedBox(height: 16),
            if (bookingResponse?.remark?.isNotEmpty == true)
              _buildInfoRow(
                  Icons.info, 'Remark', bookingResponse!.remark!, Colors.blue),
            if (bookingResponse?.reissueCancellationRules?.isNotEmpty == true)
              _buildInfoRow(
                  Icons.rule,
                  'Rules',
                  bookingResponse!.reissueCancellationRules!,
                  Colors.grey.shade700),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon, String label, String value, Color iconColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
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

  Widget _buildActionButtonsCard() {
    return Builder(
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Actions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color:
                        isBus ? Colors.orange.shade800 : Colors.blue.shade800,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    // Download Button
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          // Show progress while downloading
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => Center(
                              child: SizedBox(
                                width: 40,
                                height: 40,
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          );

                          try {
                            if (bookingResponse != null) {
                              // var fackData = readJsonFromAssetsBookingDetail();
                              // var bookingResponse = NewBookingResponse.fromJson(await fackData);
                              // downloadTicketNew(bookingResponse!, false);
                              await downloadTicketNew(bookingResponse!, isBus);
                            } else {
                              Get.snackbar(
                                'Error',
                                'Booking details not available for download',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red.shade400,
                                colorText: Colors.white,
                              );
                            }
                          } catch (e) {
                            print("Error downloading ticket: $e");
                            Get.snackbar(
                              'Error',
                              'Error downloading ticket: ${e.toString()}',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red.shade400,
                              colorText: Colors.white,
                            );
                          } finally {
                            // Hide progress dialog
                            Navigator.of(context, rootNavigator: true).pop();
                          }
                        },
                        icon: Icon(Icons.download, size: 20),
                        label: Text(
                          'Download Ticket',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    // Cancel Button
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (bookingResponse != null) {
                            showCancelBookingDialog(
                                context, bookingResponse!, isBus);
                          } else {
                            Get.snackbar(
                              'Error',
                              'Booking details not available for cancellation',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red.shade400,
                              colorText: Colors.white,
                            );
                          }
                        },
                        icon: Icon(Icons.cancel, size: 20),
                        label: Text(
                          'Cancel Booking',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
