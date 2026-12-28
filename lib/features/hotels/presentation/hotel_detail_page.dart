import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/app/theme/font_family.dart';
import 'package:makeyourtripapp/core/utils/utills.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
import 'package:makeyourtripapp/core/network/hotel_api.dart';
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/features/hotels/presentation/select_room_page.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../data/models/RequestModel/hotel_details_by_codes_request.dart';
import '../data/models/ResponseModel/hotel_details_response.dart';
import '../data/models/ResponseModel/hotel_search_response.dart' as hotel_search_response;

class HotelDetailController extends GetxController {
  final RxBool isLoading = false.obs;
  final Rx<HotelDetailResponse?> hotelDetailResponse =
      Rx<HotelDetailResponse?>(null);
  final RxString errorMessage = ''.obs;

  final String hotelCode;

  HotelDetailController({required this.hotelCode});

  @override
  void onInit() {
    super.onInit();
    fetchHotelDetails();
  }

  Future<void> fetchHotelDetails() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
     // final response = await HotelApi.getHotelDetails(hotelCode: hotelCode);
      final response = await HotelApi.getHotelDetailsByCodes(HotelDetailsByCodesRequest(hotelCodes: hotelCode));
      print('Hotel Details Response: ${response.hotelDetails?.first.hotelCode}');
      hotelDetailResponse.value = response;
    } catch (e) {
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
      errorMessage.value = errorMsg;
      print('Error fetching hotel details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void retry() {
    fetchHotelDetails();
  }
}

class HotelDetailPage extends StatelessWidget {
  final String hotelCode;
  final hotel_search_response.HotelResult? hotelResult;
  final int adults;
  final int children;
  final String checkIn;
  final String checkOut;

  const HotelDetailPage({
    Key? key,
    required this.hotelCode,
    required this.hotelResult,
    this.adults = 1,
    this.children = 0,
    required this.checkIn,
    required this.checkOut,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HotelDetailController>(
      init: HotelDetailController(hotelCode: hotelCode),
      builder: (controller) => Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: black2E2),
            onPressed: () => Get.back(),
          ),
          title: CommonTextWidget.PoppinsSemiBold(
            text: 'Hotel Details',
            fontSize: 18,
            color: black2E2,
          ),
          centerTitle: true,
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: redCA0),
                  SizedBox(height: 16),
                  CommonTextWidget.PoppinsMedium(
                    text: 'Loading hotel details...',
                    fontSize: 14,
                    color: grey717,
                  ),
                ],
              ),
            );
          }

          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: redCA0,
                    ),
                    SizedBox(height: 16),
                    CommonTextWidget.PoppinsSemiBold(
                      text: 'Oops! Something went wrong',
                      fontSize: 18,
                      color: black2E2,
                    ),
                    SizedBox(height: 8),
                    CommonTextWidget.PoppinsRegular(
                      text: controller.errorMessage.value,
                      fontSize: 14,
                      color: grey717,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    CommonButtonWidget.button(
                      onTap: () => controller.retry(),
                      text: 'Retry',
                      buttonColor: redCA0,
                    ),
                  ],
                ),
              ),
            );
          }

          final hotelDetails = controller.hotelDetailResponse.value;
          if (hotelDetails == null ||
              hotelDetails.hotelDetails == null ||
              hotelDetails.hotelDetails!.isEmpty) {
            return Center(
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
                    text: 'No hotel details found',
                    fontSize: 18,
                    color: black2E2,
                  ),
                ],
              ),
            );
          }

          final hotel = hotelDetails.hotelDetails!.first;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hotel Images
                _buildImageSection(context,hotel),

                // Hotel Name and Rating
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CommonTextWidget.PoppinsBold(
                              text: hotel.hotelName ?? 'N/A',
                              fontSize: 24,
                              color: black2E2,
                            ),
                          ),
                          _buildRatingWidget(hotel.hotelRating),
                        ],
                      ),
                      SizedBox(height: 16),

                      // Address
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on, size: 20, color: redCA0),
                          SizedBox(width: 8),
                          Expanded(
                            child: CommonTextWidget.PoppinsMedium(
                              text: hotel.address ?? 'N/A',
                              fontSize: 14,
                              color: grey717,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),

                      // Select Rooms Button (Top)
                      if (hotelCode.isNotEmpty && hotelResult != null) ...[
                        CommonButtonWidget.button(
                          onTap: () {
                            Get.to(() => SelectRoomPage(
                              hotelResult: hotelResult,
                              hotelName: hotel.hotelName ?? '',
                              adults: adults,
                              children: children,
                              checkIn: checkIn,
                              checkOut: checkOut,
                            ));
                          },
                          text: 'Select Rooms',
                          buttonColor: redCA0,
                        ),
                        SizedBox(height: 24),
                      ],

                      // Description
                      if (hotel.description != null &&
                          hotel.description!.isNotEmpty) ...[
                        _buildInfoCard(
                          title: 'Description',
                          icon: Icons.info_outline,
                          child: _buildDescriptionText(hotel.description!),
                        ),
                        SizedBox(height: 16),
                      ],

                      // Contact Information
                      _buildInfoCard(
                        title: 'Contact Information',
                        icon: Icons.contact_phone,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (hotel.phoneNumber != null &&
                                hotel.phoneNumber!.isNotEmpty)
                              _buildContactItem(
                                  Icons.phone, 'Phone', hotel.phoneNumber!),
                            if (hotel.email != null && hotel.email!.isNotEmpty)
                              _buildContactItem(
                                  Icons.email, 'Email', hotel.email!),
                            if (hotel.hotelWebsiteUrl != null &&
                                hotel.hotelWebsiteUrl!.isNotEmpty)
                              _buildContactItem(Icons.language, 'Website',
                                  hotel.hotelWebsiteUrl!),
                            if (hotel.faxNumber != null &&
                                hotel.faxNumber!.isNotEmpty)
                              _buildContactItem(
                                  Icons.print, 'Fax', hotel.faxNumber!),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),

                      // Location Details
                      _buildInfoCard(
                        title: 'Location Details',
                        icon: Icons.location_city,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (hotel.cityName != null &&
                                hotel.cityName!.isNotEmpty)
                              _buildInfoItem(
                                  Icons.location_on, 'City', hotel.cityName!),
                            if (hotel.countryName != null &&
                                hotel.countryName!.isNotEmpty)
                              _buildInfoItem(
                                  Icons.public, 'Country', hotel.countryName!),
                            if (hotel.pinCode != null &&
                                hotel.pinCode!.isNotEmpty)
                              _buildInfoItem(
                                  Icons.pin, 'Pin Code', hotel.pinCode!),

                            // Location
                            InkWell(
                              onTap: () {
                                if (hotel.map != null && hotel.map!.isNotEmpty) {
                                  final coordinates = getCoordinates(hotel.map!);

                                  if (coordinates != null) {
                                    final double latitude = coordinates[0];
                                    final double longitude = coordinates[1];

                                    print("tarun callme $latitude");
                                    print("tarun callme $longitude");

                                    openGoogleMaps(latitude, longitude);
                                  }
                                }
                              },
                              child: _buildInfoItem(
                                Icons.map,
                                'Find the Best root',
                                  'In Google Map'
                              )
                            )

                          ],
                        ),
                      ),
                      SizedBox(height: 16),

                      // Check-in/Check-out Times
                      _buildInfoCard(
                        title: 'Check-in & Check-out',
                        icon: Icons.access_time,
                        child: Row(
                          children: [
                            if (hotel.checkInTime != null &&
                                hotel.checkInTime!.isNotEmpty)
                              Expanded(
                                child: _buildTimeItem(Icons.login, 'Check-in',
                                    hotel.checkInTime!),
                              ),
                            if (hotel.checkOutTime != null &&
                                hotel.checkOutTime!.isNotEmpty) ...[
                              SizedBox(width: 16),
                              Expanded(
                                child: _buildTimeItem(Icons.logout, 'Check-out',
                                    hotel.checkOutTime!),
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 16),

                      // Hotel Facilities
                      if (hotel.hotelFacilities != null &&
                          hotel.hotelFacilities!.isNotEmpty) ...[
                        _buildInfoCard(
                          title: 'Hotel Facilities',
                          icon: Icons.room_service,
                          child: _ExpandableFacilitiesWidget(
                            facilities: hotel.hotelFacilities!,
                          ),
                        ),
                        SizedBox(height: 16),
                      ],

                      // Attractions
                      if (hotel.attractions != null &&
                          hotel.attractions!.isNotEmpty) ...[
                        _buildInfoCard(
                          title: 'Nearby Attractions',
                          icon: Icons.place,
                          child: _ExpandableAttractionsWidget(
                            attractions: hotel.attractions!,
                          ),
                        ),
                        SizedBox(height: 16),
                      ],

                      // Hotel Fees
                      if (hotel.hotelFees != null) ...[
                        _buildInfoCard(
                          title: 'Hotel Fees',
                          icon: Icons.receipt,
                          child: _buildHotelFees(hotel.hotelFees!),
                        ),
                        SizedBox(height: 16),
                      ],

                      // Book Hotel Button
                      if (hotelCode.isNotEmpty && hotelResult != null) ...[
                        SizedBox(height: 24),
                        CommonButtonWidget.button(
                          onTap: () {
                            Get.to(() => SelectRoomPage(
                              hotelResult: hotelResult,
                              hotelName: hotel.hotelName ?? '',
                              adults: adults,
                              children: children,
                              checkIn: checkIn,
                              checkOut: checkOut,
                            ));
                          },
                          text: 'Select Rooms',
                          buttonColor: redCA0,
                        ),
                        SizedBox(height: 16),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, HotelDetails hotel) {
    if (hotel.images == null || hotel.images!.isEmpty) {
      return Container(
        height: screenHeight(context)*0.3,
        width: screenWidth(context),
        decoration: BoxDecoration(
          color: greyE9E,
        ),
        child: Icon(
          Icons.hotel,
          size: 64,
          color: grey717,
        ),
      );
    }

    return _AutoScrollImageCarousel(
      images: hotel.images!,
      height: screenHeight(context)*0.3,
    );
  }

  Widget _buildRatingWidget(int? rating) {
    if (rating == null) {
      return SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: redCA0.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, size: 16, color: redCA0),
          SizedBox(width: 4),
          CommonTextWidget.PoppinsBold(
            text: rating.toString(),
            fontSize: 14,
            color: redCA0,
          ),
        ],
      ),
    );
  }

  Widget _buildFacilitiesGrid(BuildContext context, List<String> facilities) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: facilities.map((facility) {
        return Container(
          constraints:
              BoxConstraints(maxWidth: MediaQuery.of(context).size.width - 48),
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: whiteF2F,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: greyE9E),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 16, color: green00A),
              SizedBox(width: 6),
              Flexible(
                child: Text(
                  facility,
                  style: TextStyle(
                    fontSize: 12,
                    color: black2E2,
                    fontFamily: FontFamily.PoppinsRegular,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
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
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: redCA0.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 20, color: redCA0),
              ),
              SizedBox(width: 12),
              CommonTextWidget.PoppinsBold(
                text: title,
                fontSize: 18,
                color: black2E2,
              ),
            ],
          ),
          SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildDescriptionText(String htmlText) {
    // Simple HTML tag stripping for basic display
    String cleanText = htmlText
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    return _ExpandableTextWidget(text: cleanText);
  }

  Widget _buildContactItem(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: redCA0),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: grey717,
                    fontFamily: FontFamily.PoppinsRegular,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    color: black2E2,
                    fontFamily: FontFamily.PoppinsMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: redCA0),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: grey717,
                    fontFamily: FontFamily.PoppinsRegular,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    color: black2E2,
                    fontFamily: FontFamily.PoppinsMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeItem(IconData icon, String label, String time) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteF2F,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: greyE9E),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: redCA0),
              SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: grey717,
                  fontFamily: FontFamily.PoppinsRegular,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            time,
            style: TextStyle(
              fontSize: 16,
              color: black2E2,
              fontFamily: FontFamily.PoppinsBold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttractionsList(Map<String, dynamic> attractions) {
    List<Widget> attractionItems = [];
    attractions.forEach((key, value) {
      if (value != null && value.toString().isNotEmpty) {
        attractionItems.add(
          Container(
            margin: EdgeInsets.only(bottom: 8),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: whiteF2F,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyE9E),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.place, size: 18, color: redCA0),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      color: black2E2,
                      fontFamily: FontFamily.PoppinsRegular,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    });

    if (attractionItems.isEmpty) {
      return Text(
        'No attractions listed',
        style: TextStyle(
          fontSize: 14,
          color: grey717,
          fontFamily: FontFamily.PoppinsRegular,
        ),
      );
    }

    return Column(children: attractionItems);
  }

  Widget _buildHotelFees(HotelFees fees) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (fees.hotelId != null && fees.hotelId!.isNotEmpty)
          _buildInfoItem(Icons.hotel, 'Hotel ID', fees.hotelId!),
        if (fees.mandatory != null && fees.mandatory!.isNotEmpty) ...[
          SizedBox(height: 12),
          Text(
            'Mandatory Fees',
            style: TextStyle(
              fontSize: 14,
              color: black2E2,
              fontFamily: FontFamily.PoppinsBold,
            ),
          ),
          SizedBox(height: 8),
          ...fees.mandatory!.map((fee) => Padding(
                padding: EdgeInsets.only(left: 16, bottom: 4),
                child: Text(
                  fee.toString(),
                  style: TextStyle(
                    fontSize: 13,
                    color: grey717,
                    fontFamily: FontFamily.PoppinsRegular,
                  ),
                ),
              )),
        ],
        if (fees.optional != null && fees.optional!.isNotEmpty) ...[
          SizedBox(height: 12),
          Text(
            'Optional Fees',
            style: TextStyle(
              fontSize: 14,
              color: black2E2,
              fontFamily: FontFamily.PoppinsBold,
            ),
          ),
          SizedBox(height: 8),
          ...fees.optional!.map((fee) => Padding(
                padding: EdgeInsets.only(left: 16, bottom: 4),
                child: Text(
                  fee.toString(),
                  style: TextStyle(
                    fontSize: 13,
                    color: grey717,
                    fontFamily: FontFamily.PoppinsRegular,
                  ),
                ),
              )),
        ],
        if ((fees.mandatory == null || fees.mandatory!.isEmpty) &&
            (fees.optional == null || fees.optional!.isEmpty) &&
            (fees.hotelId == null || fees.hotelId!.isEmpty))
          Text(
            'No additional fees',
            style: TextStyle(
              fontSize: 14,
              color: grey717,
              fontFamily: FontFamily.PoppinsRegular,
            ),
          ),
      ],
    );
  }
}

// Expandable Attractions Widget
class _ExpandableAttractionsWidget extends StatefulWidget {
  final Map<String, dynamic> attractions;
  final int initialCount;

  const _ExpandableAttractionsWidget({
    Key? key,
    required this.attractions,
    this.initialCount = 8,
  }) : super(key: key);

  @override
  State<_ExpandableAttractionsWidget> createState() =>
      _ExpandableAttractionsWidgetState();
}

class _ExpandableAttractionsWidgetState
    extends State<_ExpandableAttractionsWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    List<MapEntry<String, dynamic>> validAttractions = [];
    widget.attractions.forEach((key, value) {
      if (value != null && value.toString().isNotEmpty) {
        validAttractions.add(MapEntry(key, value));
      }
    });

    if (validAttractions.isEmpty) {
      return Text(
        'No attractions listed',
        style: TextStyle(
          fontSize: 14,
          color: grey717,
          fontFamily: FontFamily.PoppinsRegular,
        ),
      );
    }

    final bool showSeeMore = validAttractions.length > widget.initialCount;
    final List<MapEntry<String, dynamic>> displayedAttractions = _isExpanded
        ? validAttractions
        : validAttractions.take(widget.initialCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...displayedAttractions.map((entry) {
          return Container(
            margin: EdgeInsets.only(bottom: 8),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: whiteF2F,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyE9E),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.place, size: 18, color: redCA0),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    entry.value.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      color: black2E2,
                      fontFamily: FontFamily.PoppinsRegular,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        if (showSeeMore)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  Text(
                    _isExpanded ? 'See Less' : 'See More',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      fontFamily: FontFamily.PoppinsSemiBold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// Expandable Facilities Widget
class _ExpandableFacilitiesWidget extends StatefulWidget {
  final List<String> facilities;
  final int initialCount;

  const _ExpandableFacilitiesWidget({
    Key? key,
    required this.facilities,
    this.initialCount = 8,
  }) : super(key: key);

  @override
  State<_ExpandableFacilitiesWidget> createState() =>
      _ExpandableFacilitiesWidgetState();
}

class _ExpandableFacilitiesWidgetState
    extends State<_ExpandableFacilitiesWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool showSeeMore = widget.facilities.length > widget.initialCount;
    final List<String> displayedFacilities = _isExpanded
        ? widget.facilities
        : widget.facilities.take(widget.initialCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: displayedFacilities.map((facility) {
            return Container(
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 48),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: whiteF2F,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: greyE9E),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, size: 16, color: green00A),
                  SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      facility,
                      style: TextStyle(
                        fontSize: 12,
                        color: black2E2,
                        fontFamily: FontFamily.PoppinsRegular,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        if (showSeeMore)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: Row(
                children: [
                  Text(
                    _isExpanded ? 'See Less' : 'See More',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      fontFamily: FontFamily.PoppinsSemiBold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// Expandable Text Widget
// Auto-scroll image carousel widget
class _AutoScrollImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;

  const _AutoScrollImageCarousel({
    Key? key,
    required this.images,
    required this.height,
  }) : super(key: key);

  @override
  State<_AutoScrollImageCarousel> createState() => _AutoScrollImageCarouselState();
}

class _AutoScrollImageCarouselState extends State<_AutoScrollImageCarousel> {
  late PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        if (_currentPage < widget.images.length - 1) {
          _currentPage++;
        } else {
          // Loop back to start
          _currentPage = 0;
        }
        _pageController.animateToPage(
          _currentPage,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: screenWidth(context),
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.images.length,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        itemBuilder: (context, index) {
          return Image.network(
            widget.images[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: greyE9E,
                child: Center(
                  child: Icon(Icons.hotel, size: 64, color: grey717),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ExpandableTextWidget extends StatefulWidget {
  final String text;
  final int maxLines;

  const _ExpandableTextWidget({
    Key? key,
    required this.text,
    this.maxLines = 8,
  }) : super(key: key);

  @override
  State<_ExpandableTextWidget> createState() => _ExpandableTextWidgetState();
}

class _ExpandableTextWidgetState extends State<_ExpandableTextWidget> {
  bool _isExpanded = false;
  bool _showSeeMore = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkTextOverflow();
    });
  }

  void _checkTextOverflow() {
    final textPainter = TextPainter(
      text: TextSpan(
        text: widget.text,
        style: TextStyle(
          fontSize: 14,
          color: grey717,
          fontFamily: FontFamily.PoppinsRegular,
          height: 1.5,
        ),
      ),
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(maxWidth: double.infinity);
    if (textPainter.didExceedMaxLines) {
      setState(() {
        _showSeeMore = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          style: TextStyle(
            fontSize: 14,
            color: grey717,
            fontFamily: FontFamily.PoppinsRegular,
            height: 1.5,
          ),
          maxLines: _isExpanded ? null : widget.maxLines,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),

        if (_showSeeMore)
          Text(""),
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  Text(
                    _isExpanded ? 'See Less' : 'See More',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      fontFamily: FontFamily.PoppinsSemiBold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
