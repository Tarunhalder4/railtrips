import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/colors.dart';
import '../../../core/widgets/utils/comman_widget.dart';
import '../../../core/network/hotel_api.dart';
import '../../../core/storage/shared_pref.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../../hotels/data/models/RequestModel/hotel_cancel_booking_request.dart';
import '../../hotels/data/models/ResponseModel/hotel_booking_detail_response.dart';

class HotelBookingDetail extends StatelessWidget {
  final HotelBookingDetailResponse? bookingResponse;
  final String refNum;

  const HotelBookingDetail({
    super.key,
    required this.bookingResponse,
    required this.refNum
  });

  @override
  Widget build(BuildContext context) {
    final result = bookingResponse?.getBookingDetailResult;
    
    return Scaffold(
      appBar: AppBar(
        title: CommonTextWidget.PoppinsSemiBold(
          text: 'Hotel Booking Details',
          fontSize: 18,
          color: white,
        ),
        backgroundColor: Colors.purple.shade700,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              white,
            ],
          ),
        ),
        child: result == null
            ? Center(
                child: CommonTextWidget.PoppinsMedium(
                  text: 'No booking details available',
                  fontSize: 16,
                  color: grey717,
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Hotel Information Card
                    _buildHotelInfoCard(result),
                    SizedBox(height: 12),

                    // Booking Status Card
                    _buildBookingStatusCard(result),
                    SizedBox(height: 12),

                    // Check In/Out Card
                    _buildCheckInOutCard(result),
                    SizedBox(height: 12),

                    // Guest Information Card
                    if (result.rooms != null && result.rooms!.isNotEmpty)
                      _buildGuestInfoCard(result.rooms!),
                    if (result.rooms != null && result.rooms!.isNotEmpty)
                      SizedBox(height: 12),

                    // Room Details Card
                    if (result.rooms != null && result.rooms!.isNotEmpty)
                      _buildRoomDetailsCard(result.rooms!),
                    if (result.rooms != null && result.rooms!.isNotEmpty)
                      SizedBox(height: 12),

                    // Pricing Card
                    _buildPricingCard(result),
                    SizedBox(height: 12),

                    // Booking Information Card
                    _buildBookingInfoCard(result),
                    SizedBox(height: 12),

                    // Rate Conditions Card
                    if (result.rateConditions != null &&
                        result.rateConditions!.isNotEmpty)
                      _buildRateConditionsCard(result.rateConditions!),
                    if (result.rateConditions != null &&
                        result.rateConditions!.isNotEmpty)
                      SizedBox(height: 12),

                    // Action Buttons Card (only show when status is "Confirmed")
                    if (result.hotelBookingStatus != null &&
                        result.hotelBookingStatus!.toLowerCase() == "confirmed")
                      _buildActionButtonsCard(result),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHotelInfoCard(GetBookingDetailResult result) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.hotel, color: Colors.purple.shade700, size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: result.hotelName ?? 'Hotel Name',
                      fontSize: 18,
                      color: black2E2,
                    ),
                    if (result.starRating != null) ...[
                      SizedBox(height: 4),
                      Row(
                        children: List.generate(
                          5,
                          (index) => Icon(
                            index < (result.starRating ?? 0)
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          if (result.addressLine1 != null || result.city != null) ...[
            _buildInfoRow(
              Icons.location_on,
              'Address',
              '${result.addressLine1 ?? ''}${result.addressLine2 != null ? ', ${result.addressLine2}' : ''}${result.city != null ? ', ${result.city}' : ''}',
              Colors.purple,
            ),
            SizedBox(height: 8),
          ],
          if (result.hotelCode != null)
            _buildInfoRow(
              Icons.confirmation_number,
              'Hotel Code',
              result.hotelCode!,
              Colors.purple,
            ),
        ],
      ),
    );
  }

  Widget _buildBookingStatusCard(GetBookingDetailResult result) {
    final status = result.hotelBookingStatus ?? bookingResponse?.bookingStatus ?? 'Unknown';
    final isConfirmed = status.toLowerCase().contains('confirm') ||
        status.toLowerCase().contains('confirmed');

    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isConfirmed ? Icons.check_circle : Icons.error,
                color: isConfirmed ? Colors.green : Colors.red,
                size: 24,
              ),
              SizedBox(width: 12),
              Expanded(
                child: CommonTextWidget.PoppinsBold(
                  text: 'Booking Status',
                  fontSize: 18,
                  color: black2E2,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isConfirmed
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: CommonTextWidget.PoppinsSemiBold(
                  text: status,
                  fontSize: 14,
                  color: isConfirmed ? Colors.green.shade800 : Colors.red.shade800,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          if (result.confirmationNo != null)
            _buildInfoRow(
              Icons.confirmation_number,
              'Confirmation No',
              result.confirmationNo!,
              Colors.purple,
            ),
          if (result.bookingRefNo != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.receipt,
              'Booking Ref No',
              result.bookingRefNo!,
              Colors.purple,
            ),
          ],
          if (result.bookingId != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.tag,
              'Booking ID',
              result.bookingId.toString(),
              Colors.purple,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCheckInOutCard(GetBookingDetailResult result) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Check In / Check Out',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Icon(Icons.login, color: Colors.purple.shade700, size: 24),
                    SizedBox(height: 8),
                    CommonTextWidget.PoppinsSemiBold(
                      text: 'Check In',
                      fontSize: 14,
                      color: grey717,
                    ),
                    SizedBox(height: 4),
                    CommonTextWidget.PoppinsBold(
                      text: result.checkInDate != null
                          ? _formatDate(result.checkInDate!)
                          : 'N/A',
                      fontSize: 16,
                      color: Colors.purple.shade800,
                    ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purple.shade300,
                      Colors.purple.shade600,
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Icon(Icons.logout, color: Colors.green.shade700, size: 24),
                    SizedBox(height: 8),
                    CommonTextWidget.PoppinsSemiBold(
                      text: 'Check Out',
                      fontSize: 14,
                      color: grey717,
                    ),
                    SizedBox(height: 4),
                    CommonTextWidget.PoppinsBold(
                      text: result.checkOutDate != null
                          ? _formatDate(result.checkOutDate!)
                          : 'N/A',
                      fontSize: 16,
                      color: Colors.green.shade800,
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

  Widget _buildGuestInfoCard(List<RoomDetail> rooms) {
    List<HotelPassengerDetail> allPassengers = [];
    for (var room in rooms) {
      if (room.hotelPassenger != null) {
        allPassengers.addAll(room.hotelPassenger!);
      }
    }

    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Guest Information',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          ...allPassengers.asMap().entries.map((entry) {
            final passenger = entry.value;
            final index = entry.key;
            return Container(
              margin: EdgeInsets.only(bottom: index < allPassengers.length - 1 ? 12 : 0),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (passenger.leadPassenger == true) ...[
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade700,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: CommonTextWidget.PoppinsSemiBold(
                        text: 'Lead Guest',
                        fontSize: 12,
                        color: white,
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                  _buildInfoRow(
                    Icons.person,
                    'Name',
                    '${passenger.title ?? ''} ${passenger.firstName ?? ''} ${passenger.lastName ?? ''}'.trim(),
                    Colors.purple,
                  ),
                  if (passenger.email != null && passenger.email!.isNotEmpty) ...[
                    SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.email,
                      'Email',
                      passenger.email!,
                      Colors.purple,
                    ),
                  ],
                  if (passenger.phoneno != null && passenger.phoneno!.isNotEmpty) ...[
                    SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.phone,
                      'Phone',
                      passenger.phoneno!,
                      Colors.purple,
                    ),
                  ],
                  if (passenger.age != null && passenger.age! > 0) ...[
                    SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.cake,
                      'Age',
                      passenger.age.toString(),
                      Colors.purple,
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRoomDetailsCard(List<RoomDetail> rooms) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Room Details',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          ...rooms.asMap().entries.map((entry) {
            final room = entry.value;
            final index = entry.key;
            return Container(
              margin: EdgeInsets.only(bottom: index < rooms.length - 1 ? 16 : 0),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsSemiBold(
                    text: 'Room ${room.roomIndex ?? index + 1}',
                    fontSize: 16,
                    color: Colors.purple.shade800,
                  ),
                  SizedBox(height: 8),
                  if (room.roomTypeName != null)
                    _buildInfoRow(
                      Icons.bed,
                      'Room Type',
                      room.roomTypeName!,
                      Colors.purple,
                    ),
                  if (room.inclusion != null && room.inclusion!.isNotEmpty) ...[
                    SizedBox(height: 8),
                    _buildInfoRow(
                      Icons.check_circle,
                      'Inclusion',
                      room.inclusion!,
                      Colors.purple,
                    ),
                  ],
                  if (room.amenities != null && room.amenities!.isNotEmpty) ...[
                    SizedBox(height: 8),
                    CommonTextWidget.PoppinsMedium(
                      text: 'Amenities',
                      fontSize: 14,
                      color: grey717,
                    ),
                    SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: room.amenities!.take(10).map((amenity) {
                        return Chip(
                          label: Text(
                            amenity,
                            style: TextStyle(fontSize: 11),
                          ),
                          backgroundColor: Colors.purple.shade100,
                          labelStyle: TextStyle(color: Colors.purple.shade800),
                          padding: EdgeInsets.symmetric(horizontal: 4),
                        );
                      }).toList(),
                    ),
                  ],
                  if (room.adultCount != null || room.childCount != null) ...[
                    SizedBox(height: 8),
                    Row(
                      children: [
                        if (room.adultCount != null)
                          Expanded(
                            child: _buildInfoRow(
                              Icons.person,
                              'Adults',
                              room.adultCount.toString(),
                              Colors.purple,
                            ),
                          ),
                        if (room.adultCount != null && room.childCount != null)
                          SizedBox(width: 16),
                        if (room.childCount != null)
                          Expanded(
                            child: _buildInfoRow(
                              Icons.child_care,
                              'Children',
                              room.childCount.toString(),
                              Colors.purple,
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPricingCard(GetBookingDetailResult result) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Pricing Details',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          if (result.netAmount != null)
            _buildInfoRow(
              Icons.currency_rupee,
              'Net Amount',
              '₹${result.netAmount!.toStringAsFixed(2)}',
              Colors.green,
            ),
          if (result.netTax != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.receipt,
              'Tax',
              '₹${result.netTax!.toStringAsFixed(2)}',
              Colors.orange,
            ),
          ],
          if (result.invoiceAmount != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.account_balance_wallet,
              'Invoice Amount',
              '₹${result.invoiceAmount!.toStringAsFixed(2)}',
              Colors.purple,
            ),
          ],
          if (result.rooms != null && result.rooms!.isNotEmpty) ...[
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 8),
            CommonTextWidget.PoppinsSemiBold(
              text: 'Room Wise Pricing',
              fontSize: 16,
              color: black2E2,
            ),
            SizedBox(height: 12),
            ...result.rooms!.asMap().entries.map((entry) {
              final room = entry.value;
              final index = entry.key;
              if (room.priceBreakUp == null) return SizedBox.shrink();
              final priceBreakUp = room.priceBreakUp!;
              return Container(
                margin: EdgeInsets.only(bottom: index < result.rooms!.length - 1 ? 12 : 0),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsSemiBold(
                      text: 'Room ${room.roomIndex ?? index + 1}',
                      fontSize: 14,
                      color: black2E2,
                    ),
                    SizedBox(height: 8),
                    if (priceBreakUp.roomRate != null)
                      _buildPriceRow(
                        'Room Rate',
                        '${priceBreakUp.currencyCode ?? 'INR'} ${priceBreakUp.roomRate!.toStringAsFixed(2)}',
                      ),
                    if (priceBreakUp.roomTax != null) ...[
                      SizedBox(height: 4),
                      _buildPriceRow(
                        'Tax',
                        '${priceBreakUp.currencyCode ?? 'INR'} ${priceBreakUp.roomTax!.toStringAsFixed(2)}',
                      ),
                    ],
                    if (priceBreakUp.agentCommission != null) ...[
                      SizedBox(height: 4),
                      _buildPriceRow(
                        'Commission',
                        '${priceBreakUp.currencyCode ?? 'INR'} ${priceBreakUp.agentCommission!.toStringAsFixed(2)}',
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildBookingInfoCard(GetBookingDetailResult result) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Booking Information',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          if (result.bookingDate != null)
            _buildInfoRow(
              Icons.calendar_today,
              'Booking Date',
              _formatDate(result.bookingDate!),
              Colors.purple,
            ),
          if (result.noOfRooms != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.hotel,
              'Number of Rooms',
              result.noOfRooms.toString(),
              Colors.purple,
            ),
          ],
          if (result.invoiceNo != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.receipt_long,
              'Invoice No',
              result.invoiceNo!,
              Colors.purple,
            ),
          ],
          if (result.invoiceCreatedOn != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.access_time,
              'Invoice Created On',
              _formatDate(result.invoiceCreatedOn!),
              Colors.purple,
            ),
          ],
          if (result.tboReferenceNo != null) ...[
            SizedBox(height: 8),
            _buildInfoRow(
              Icons.tag,
              'TBO Reference No',
              result.tboReferenceNo!,
              Colors.purple,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRateConditionsCard(List<String> rateConditions) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsBold(
            text: 'Rate Conditions',
            fontSize: 18,
            color: black2E2,
          ),
          SizedBox(height: 16),
          ...rateConditions.map((condition) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline,
                      color: Colors.purple.shade700, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: CommonTextWidget.PoppinsRegular(
                      text: condition,
                      fontSize: 13,
                      color: grey717,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: white,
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
        padding: EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, Color iconColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(6),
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
              CommonTextWidget.PoppinsMedium(
                text: label,
                fontSize: 12,
                color: grey717,
              ),
              SizedBox(height: 2),
              CommonTextWidget.PoppinsSemiBold(
                text: value,
                fontSize: 14,
                color: black2E2,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonTextWidget.PoppinsRegular(
          text: label,
          fontSize: 13,
          color: grey717,
        ),
        CommonTextWidget.PoppinsSemiBold(
          text: value,
          fontSize: 14,
          color: black2E2,
        ),
      ],
    );
  }

  String _formatDate(String dateString) {
    try {
      // Handle ISO 8601 format: "2025-11-27T00:00:00"
      if (dateString.contains('T')) {
        final date = DateTime.parse(dateString);
        return "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
      }
      return dateString;
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildActionButtonsCard(GetBookingDetailResult result) {
    return Builder(
      builder: (BuildContext context) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: white,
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
                CommonTextWidget.PoppinsBold(
                  text: 'Actions',
                  fontSize: 18,
                  color: Colors.purple.shade800,
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    // Download Voucher Button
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
                                child: CircularProgressIndicator(
                                  color: Colors.purple.shade700,
                                ),
                              ),
                            ),
                          );

                          try {
                            if (bookingResponse != null) {
                              await downloadHotelVoucher(bookingResponse!);
                            } else {
                              Get.snackbar(
                                'Error',
                                'Hotel booking details not available for download',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red.shade400,
                                colorText: Colors.white,
                              );
                            }
                          } catch (e) {
                            print("Error downloading hotel voucher: $e");
                            Get.snackbar(
                              'Error',
                              'Error downloading voucher: ${e.toString()}',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red.shade400,
                              colorText: Colors.white,
                            );
                          } finally {
                            // Close progress dialog
                            Navigator.of(context, rootNavigator: true).pop();
                          }
                        },
                        icon: Icon(Icons.download, size: 20),
                        label: Text(
                          'Download',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    // Cancel Booking Button
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          String remark = '';
                          
                          // Show confirmation dialog
                          final result = await showDialog<Map<String, dynamic>>(
                            context: context,
                            barrierDismissible: false,
                            builder: (BuildContext dialogContext) {
                              return _CancelBookingDialog(
                                onCancel: (String remarkText) {
                                  Navigator.of(dialogContext).pop({
                                    'shouldCancel': false,
                                  });
                                },
                                onConfirm: (String remarkText) {
                                  if (remarkText.trim().isNotEmpty) {
                                    remark = remarkText.trim();
                                    Navigator.of(dialogContext).pop({
                                      'shouldCancel': true,
                                      'remark': remark,
                                    });
                                  }
                                },
                              );
                            },
                          );

                          if (result == null || result['shouldCancel'] != true) {
                            return;
                          }

                          // Get remark from result
                          remark = result['remark'] ?? '';
                          if (remark.isEmpty) {
                            return;
                          }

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
                                    color: white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircularProgressIndicator(
                                        color: Colors.purple.shade700,
                                      ),
                                      SizedBox(height: 16),
                                      CommonTextWidget.PoppinsMedium(
                                        text: 'Cancelling booking...',
                                        fontSize: 14,
                                        color: black2E2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );

                          try {

                            // Create cancel booking request
                            final cancelRequest = HotelCancelBookingRequest(
                              agentId: SharedPref.HOTEL_AGENT_ID,
                              refNum: refNum,
                              remark: remark,
                            );

                            // Call cancel booking API
                            final cancelResponse = await HotelApi.cancelBooking(cancelRequest);

                            // Close loading dialog
                            if (Navigator.of(context, rootNavigator: true).canPop()) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }

                            // Show success message
                            if (cancelResponse.status?.code == "200") {
                              Get.snackbar(
                                'Success',
                                cancelResponse.status?.description ?? 'Hotel booking cancelled successfully',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.green.shade400,
                                colorText: Colors.white,
                                duration: Duration(seconds: 3),
                              );

                              // Navigate back after a short delay
                              Future.delayed(Duration(seconds: 1), () {
                                Get.back();
                              });
                            } else {
                              // Show error message from API
                              Get.snackbar(
                                'Error',
                                cancelResponse.status?.description ?? 'Failed to cancel booking',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red.shade400,
                                colorText: Colors.white,
                                duration: Duration(seconds: 3),
                              );
                            }
                          } catch (e) {
                            // Close loading dialog
                            if (Navigator.of(context, rootNavigator: true).canPop()) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }
                            
                            print("Error cancelling hotel booking: $e");
                            Get.snackbar(
                              'Error',
                              'Failed to cancel booking: ${e.toString().replaceAll('Exception: ', '')}',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red.shade400,
                              colorText: Colors.white,
                              duration: Duration(seconds: 3),
                            );
                          }
                        },
                        icon: Icon(Icons.cancel, size: 20),
                        label: Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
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

// Separate StatefulWidget for Cancel Booking Dialog
class _CancelBookingDialog extends StatefulWidget {
  final Function(String) onCancel;
  final Function(String) onConfirm;

  const _CancelBookingDialog({
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  State<_CancelBookingDialog> createState() => _CancelBookingDialogState();
}

class _CancelBookingDialogState extends State<_CancelBookingDialog> {
  late final TextEditingController _remarkController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _remarkController = TextEditingController();
    _remarkController.addListener(_validateRemark);
  }

  void _validateRemark() {
    if (_remarkController.text.trim().isEmpty) {
      setState(() {
        _errorText = 'Please enter cancellation reason';
      });
    } else {
      setState(() {
        _errorText = null;
      });
    }
  }

  @override
  void dispose() {
    _remarkController.removeListener(_validateRemark);
    _remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isValid = _remarkController.text.trim().isNotEmpty;
    
    return AlertDialog(
      title: CommonTextWidget.PoppinsBold(
        text: 'Cancel Booking',
        fontSize: 18,
        color: black2E2,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextWidget.PoppinsRegular(
                text: 'Are you sure you want to cancel this hotel booking? This action cannot be undone.',
                fontSize: 14,
                color: grey717,
              ),
              SizedBox(height: 16),
              CommonTextWidget.PoppinsMedium(
                text: 'Remark *',
                fontSize: 14,
                color: black2E2,
              ),
              SizedBox(height: 8),
              TextField(
                controller: _remarkController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Enter cancellation reason...',
                  hintStyle: TextStyle(
                    color: grey717,
                    fontSize: 13,
                    fontFamily: 'PoppinsRegular',
                  ),
                  errorText: _errorText,
                  errorStyle: TextStyle(
                    color: Colors.red.shade600,
                    fontSize: 12,
                    fontFamily: 'PoppinsRegular',
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: _errorText != null ? Colors.red.shade600 : greyE8E,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: _errorText != null ? Colors.red.shade600 : greyE8E,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: _errorText != null ? Colors.red.shade600 : redCA0,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: Colors.red.shade600,
                      width: 2,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: Colors.red.shade600,
                      width: 2,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
                style: TextStyle(
                  color: black2E2,
                  fontSize: 14,
                  fontFamily: 'PoppinsRegular',
                ),
              ),
            ],
          ),
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      actions: [
        TextButton(
          onPressed: () {
            widget.onCancel('');
          },
          child: CommonTextWidget.PoppinsSemiBold(
            text: 'No',
            fontSize: 14,
            color: grey717,
          ),
        ),
        TextButton(
          onPressed: isValid
              ? () {
                  final remarkText = _remarkController.text.trim();
                  if (remarkText.isNotEmpty) {
                    widget.onConfirm(remarkText);
                  } else {
                    setState(() {
                      _errorText = 'Please enter cancellation reason';
                    });
                  }
                }
              : null,
          child: CommonTextWidget.PoppinsSemiBold(
            text: 'Yes, Cancel',
            fontSize: 14,
            color: isValid ? Colors.red.shade600 : grey717,
          ),
        ),
      ],
    );
  }
}

