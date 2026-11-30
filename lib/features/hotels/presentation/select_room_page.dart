import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
import 'package:makeyourtripapp/features/hotels/presentation/hotel_prebook_page.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../data/models/ResponseModel/hotel_search_response.dart' as hotel_search_response;

class SelectRoomPage extends StatelessWidget {
  final hotel_search_response.HotelResult? hotelResult;
  final String hotelName;
  final int adults;
  final int children;
  final String checkIn;
  final String checkOut;

  const SelectRoomPage({
    Key? key,
    required this.hotelResult,
    required this.hotelName,
    this.adults = 2,
    this.children = 0,
    required this.checkIn,
    required this.checkOut,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (hotelResult == null || hotelResult!.rooms.isEmpty) {
      return Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: black2E2),
            onPressed: () => Get.back(),
          ),
          title: CommonTextWidget.PoppinsSemiBold(
            text: 'Select Room',
            fontSize: 18,
            color: black2E2,
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.hotel,
                size: 64,
                color: grey717,
              ),
              SizedBox(height: 16),
              CommonTextWidget.PoppinsMedium(
                text: 'No rooms available',
                fontSize: 18,
                color: black2E2,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: black2E2),
          onPressed: () => Get.back(),
        ),
        title: CommonTextWidget.PoppinsSemiBold(
          text: 'Select Room',
          fontSize: 18,
          color: black2E2,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hotel Code and Currency Info
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: whiteF2F,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: greyE9E),
                ),
                child: Row(
                  children: [
                    Icon(Icons.hotel, color: redCA0, size: 24),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonTextWidget.PoppinsBold(
                            text: 'Hotel Code: ${hotelResult!.hotelCode}',
                            fontSize: 16,
                            color: black2E2,
                          ),
                          SizedBox(height: 4),
                          CommonTextWidget.PoppinsRegular(
                            text: 'Currency: ${_getCurrencyString(hotelResult!.currency)}',
                            fontSize: 14,
                            color: grey717,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Rooms List
              CommonTextWidget.PoppinsBold(
                text: 'Available Rooms',
                fontSize: 20,
                color: black2E2,
              ),
              SizedBox(height: 16),

              // Rooms Cards
              ...hotelResult!.rooms.asMap().entries.map((entry) {
                int index = entry.key;
                hotel_search_response.Room room = entry.value;
                return _buildRoomCard(room, hotelResult!.currency, index);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoomCard(
      hotel_search_response.Room room, hotel_search_response.Currency currency, int index) {
    String currencyString = _getCurrencyString(currency);
    String roomName = room.name.isNotEmpty ? room.name.first : 'Room ${index + 1}';
    String mealType = _getMealTypeString(room.mealType);

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyE9E),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Room Name
          Row(
            children: [
              Icon(Icons.bed, color: redCA0, size: 24),
              SizedBox(width: 12),
              Expanded(
                child: CommonTextWidget.PoppinsBold(
                  text: roomName,
                  fontSize: 18,
                  color: black2E2,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),

          // Room Details
          _buildDetailRow(Icons.restaurant, 'Meal Type', mealType),
          SizedBox(height: 8),
          _buildDetailRow(Icons.info_outline, 'Inclusion', room.inclusion.isNotEmpty ? room.inclusion : 'N/A'),
          SizedBox(height: 8),
          _buildDetailRow(
              Icons.refresh, 'Refundable', room.isRefundable ? 'Yes' : 'No'),
          SizedBox(height: 8),
          if (room.beddingGroup != null && room.beddingGroup!.isNotEmpty)
            _buildDetailRow(Icons.bed, 'Bedding Group', room.beddingGroup!),
          
          // Room Promotions
          if (room.roomPromotion != null && room.roomPromotion!.isNotEmpty) ...[
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: room.roomPromotion!.map((promo) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: redCA0.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: redCA0.withOpacity(0.3)),
                    ),
                    child: CommonTextWidget.PoppinsRegular(
                      text: promo,
                      fontSize: 12,
                      color: redCA0,
                    ),
                  )).toList(),
            ),
          ],

          SizedBox(height: 16),

          // Price Section
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: whiteF2F,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonTextWidget.PoppinsRegular(
                      text: 'Total Fare',
                      fontSize: 14,
                      color: grey717,
                    ),
                    CommonTextWidget.PoppinsBold(
                      text: '$currencyString ${room.totalFare.toStringAsFixed(2)}',
                      fontSize: 16,
                      color: black2E2,
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonTextWidget.PoppinsRegular(
                      text: 'Total Tax',
                      fontSize: 14,
                      color: grey717,
                    ),
                    CommonTextWidget.PoppinsRegular(
                      text: '$currencyString ${room.totalTax.toStringAsFixed(2)}',
                      fontSize: 14,
                      color: grey717,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Divider(color: greyE9E),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: 'Total Amount',
                      fontSize: 16,
                      color: black2E2,
                    ),
                    CommonTextWidget.PoppinsBold(
                      text: '$currencyString ${(room.totalFare + room.totalTax).toStringAsFixed(2)}',
                      fontSize: 18,
                      color: redCA0,
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // Book Room Button
          CommonButtonWidget.button(
            onTap: () {
              Get.to(() => HotelPreBookPage(
                bookingCode: room.bookingCode,
                hotelName: hotelName,
                adults: adults,
                children: children,
                checkIn: checkIn,
                checkOut: checkOut,
              ));
            },
            text: 'Book Room',
            buttonColor: redCA0,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: redCA0),
        SizedBox(width: 8),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 100,
                child: CommonTextWidget.PoppinsRegular(
                  text: '$label:',
                  fontSize: 14,
                  color: grey717,
                ),
              ),
              Expanded(
                child: CommonTextWidget.PoppinsMedium(
                  text: value,
                  fontSize: 14,
                  color: black2E2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getCurrencyString(hotel_search_response.Currency currency) {
    switch (currency) {
      case hotel_search_response.Currency.INR:
        return 'INR';
      default:
        return currency.toString().split('.').last;
    }
  }

  String _getMealTypeString(hotel_search_response.MealType mealType) {
    switch (mealType) {
      case hotel_search_response.MealType.ROOM_ONLY:
        return 'Room Only';
      case hotel_search_response.MealType.BREAKFAST_FOR_2:
        return 'Breakfast For 2';
      case hotel_search_response.MealType.BREAK_FAST:
        return 'Breakfast';
      case hotel_search_response.MealType.DINNER:
        return 'Dinner';
      default:
        return mealType.toString().split('.').last;
    }
  }
}

