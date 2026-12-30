import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/features/hotels/presentation/hotel_detail_page.dart';
import 'package:makeyourtripapp/features/hotels/presentation/hotel_filter_screen.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../data/combined_hotel_data.dart';
import 'controller/hotel_search_controller.dart';
import 'controller/hotel_search_result_controller.dart';

class HotelSearchResult extends StatelessWidget {
  final String cityCode;
  final String checkIn;
  final String checkOut;
  final int rooms;
  final int adults;
  final int children;

  const HotelSearchResult({
    Key? key,
    required this.cityCode,
    required this.checkIn,
    required this.checkOut,
    required this.rooms,
    required this.adults,
    required this.children,
  }) : super(key: key);

  void _showFilterDialog(
      BuildContext context, HotelSearchResultController controller) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: HotelFilterScreen(
              totalHotels: controller.allHotels.length,
              allHotels: controller.allHotels.toList(),
              initialMinPrice: controller.minPriceFilter,
              initialMaxPrice: controller.maxPriceFilter,
              initialStarRating: controller.starRatingFilter,
              initialSelectedPriceRanges: controller.selectedPriceRangesFilter,
              initialSelectedMealOptions: controller.selectedMealOptionsFilter,
              initialSelectedAmenities: controller.selectedAmenitiesFilter,
            ),
          ),
        );
      },
    ).then((filterData) {
      if (filterData != null) {
        controller.applyFilters(
          minPrice: filterData['minPrice'] as double,
          maxPrice: filterData['maxPrice'] as double,
          starRating: filterData['starRating'] as int?,
          selectedPriceRanges:
              (filterData['selectedPriceRanges'] as List?)?.cast<String>() ??
                  [],
          selectedMealOptions:
              (filterData['selectedMealOptions'] as List?)?.cast<String>() ??
                  [],
          selectedRoomAmenities:
              (filterData['selectedRoomAmenities'] as List?)?.cast<String>() ??
                  [],
          selectedAmenities:
              (filterData['selectedAmenities'] as List?)?.cast<String>() ?? [],
          selectedHouseRules:
              (filterData['selectedHouseRules'] as List?)?.cast<String>() ?? [],
          selectedBrands:
              (filterData['selectedBrands'] as List?)?.cast<String>() ?? [],
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HotelSearchResultController>(
      init: HotelSearchResultController(
        cityCode: cityCode,
        checkIn: checkIn,
        checkOut: checkOut,
        rooms: rooms,
        adults: adults,
        children: children,
      ),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back,
              ),
              onPressed: () => Get.back(),
            ),
            title: CommonTextWidget.PoppinsBold(
              text: "Hotel Search Results",
              fontSize: 16,
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => _showFilterDialog(context, controller),
              ),
            ],
          ),
          body: Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: redCA0),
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
                      const SizedBox(height: 16),
                      CommonTextWidget.PoppinsMedium(
                        text: 'Error',
                        fontSize: 18,
                        color: black2E2,
                      ),
                      const SizedBox(height: 8),
                      CommonTextWidget.PoppinsRegular(
                        text: controller.errorMessage.value,
                        fontSize: 14,
                        color: grey717,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => controller.searchHotels(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: redCA0,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (controller.hotels.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.hotel,
                      size: 64,
                      color: grey717,
                    ),
                    const SizedBox(height: 16),
                    CommonTextWidget.PoppinsMedium(
                      text: 'No hotels found',
                      fontSize: 18,
                      color: black2E2,
                    ),
                    const SizedBox(height: 8),
                    CommonTextWidget.PoppinsRegular(
                      text: 'Try adjusting your search criteria',
                      fontSize: 14,
                      color: grey717,
                    ),
                  ],
                ),
              );
            }

            final searchCode = HotelSearchController.searchHotelCode;

            if (searchCode.isNotEmpty) {
              final index = controller.hotels.indexWhere(
                (hotel) => hotel.hotelItem.hotelCode.toString() == searchCode,
              );

              if (index != -1) {
                final hotel = controller.hotels.removeAt(index);
                controller.hotels.insert(0, hotel);
              }
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.hotels.length,
              itemBuilder: (context, index) {
                final combinedData = controller.hotels[index];
                return _HotelCard(
                  combinedData: combinedData,
                  adults: adults,
                  children: children,
                  checkIn: checkIn,
                  checkOut: checkOut,
                );
              },
            );
          }),
        );
      },
    );
  }
}

class _HotelCard extends StatefulWidget {
  final CombinedHotelData combinedData;
  final int adults;
  final int children;
  final String checkIn;
  final String checkOut;

  const _HotelCard({
    required this.combinedData,
    required this.adults,
    required this.children,
    required this.checkIn,
    required this.checkOut,
  });

  @override
  State<_HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<_HotelCard> {
  PageController? _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _initPageController();
  }

  void _initPageController() {
    List<String> images = [];
    if (widget.combinedData.hotelDetails?.images != null &&
        widget.combinedData.hotelDetails!.images!.isNotEmpty) {
      images = List<String>.from(widget.combinedData.hotelDetails!.images!);
    }
    if (widget.combinedData.hotelItem.image != null &&
        widget.combinedData.hotelItem.image!.isNotEmpty) {
      if (!images.contains(widget.combinedData.hotelItem.image!)) {
        images.add(widget.combinedData.hotelItem.image!);
      }
    }

    if (images.isNotEmpty && _pageController == null) {
      _pageController = PageController();
      _pageController!.addListener(() {
        if (_pageController!.page != null) {
          setState(() {
            _currentPage = _pageController!.page!.round();
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  String _getRatingText(String? rating) {
    if (rating == null || rating.isEmpty) return 'Not Rated';
    return rating;
  }

  String _getStarRating(int? rating) {
    if (rating == null) return '0';
    return rating.toString();
  }

  @override
  Widget build(BuildContext context) {
    final hotel = widget.combinedData.hotelItem;
    final search1Result = widget.combinedData.search1Result;
    final hotelDetails = widget.combinedData.hotelDetails;

    final minPrice = search1Result != null &&
            search1Result.rooms != null &&
            search1Result.rooms!.isNotEmpty
        ? search1Result.rooms!
            .where((room) => room.totalFare != null)
            .map((room) => room.totalFare!)
            .reduce((a, b) => a < b ? a : b)
        : null;

    final images = hotelDetails?.images ?? [];
    final hasImages = images.isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyE9E),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Scrollable Images Section
          Stack(
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: greyE9E,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: hasImages && _pageController != null
                    ? PageView.builder(
                        controller: _pageController,
                        itemCount: images.length,
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.network(
                              images[index],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: greyE9E,
                                  child: Icon(Icons.hotel,
                                      size: 64, color: grey717),
                                );
                              },
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  color: greyE9E,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                      color: redCA0,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      )
                    : Icon(Icons.hotel, size: 64, color: grey717),
              ),
              // Image indicator dots
              if (hasImages && images.length > 1)
                Positioned(
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: Container(
                    constraints:
                        const BoxConstraints(maxWidth: double.infinity),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        images.length > 20
                            ? 20
                            : images.length, // Limit to 20 dots max
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          width: _currentPage == index ? 8 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(3),
                            color: _currentPage == index
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Rating and Sponsored Tag
                Row(
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                '${_getRatingText(hotel.hotelRating)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Text(
                              ' Good',
                              style:
                                  TextStyle(fontSize: 12, color: Colors.blue),
                            ),
                            const Text(
                              ' (105)',
                              style:
                                  TextStyle(fontSize: 11, color: Colors.blue),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'SPONSORED',
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward,
                              size: 12, color: Colors.grey),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Hotel Name
                CommonTextWidget.PoppinsSemiBold(
                  text: hotel.hotelName ?? 'Hotel Name',
                  fontSize: 18,
                  color: black2E2,
                ),
                const SizedBox(height: 4),

                // Star Rating
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < (hotelDetails?.hotelRating ?? 0)
                          ? Icons.star
                          : Icons.star_border,
                      size: 16,
                      color: Colors.amber,
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                // Location
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: grey717),
                    const SizedBox(width: 4),
                    Expanded(
                      child: CommonTextWidget.PoppinsRegular(
                        text: hotel.address ??
                            hotel.cityName ??
                            'Location not available',
                        fontSize: 12,
                        color: grey717,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.purple),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Limited Time Offer',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.purple,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                    "${widget.combinedData.distanceKm?.toStringAsFixed(1)} Km",
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                ],),
                // Limited Time Offer Tag

                const SizedBox(height: 12),

                // Divider
                Divider(color: greyE9E),
                const SizedBox(height: 12),

                // Price and Room Info
                if (minPrice != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Strikethrough original price
                            if (minPrice < minPrice * 1.75)
                              Row(
                                children: [
                                  Text(
                                    '₹ ${(minPrice * 1.75).toStringAsFixed(0)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: grey717,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '₹ ${minPrice.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: redCA0,
                                    ),
                                  ),
                                ],
                              )
                            else
                              Text(
                                '₹ ${minPrice.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: redCA0,
                                ),
                              ),
                            const SizedBox(height: 4),
                            Text(
                              '+ ₹ ${((minPrice * 0.13)).toStringAsFixed(0)} taxes & fees',
                              style: TextStyle(fontSize: 11, color: grey717),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Per Night',
                              style: TextStyle(fontSize: 11, color: grey717),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to hotel details
                          Get.to(() => HotelDetailPage(
                                hotelCode: hotel.hotelCode.toString(),
                                hotelResult:
                                    search1Result, // You may need to adapt this
                                adults: widget.adults,
                                children: widget.children,
                                checkIn: widget.checkIn,
                                checkOut: widget.checkOut,
                              ));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: redCA0,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('View Details'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Key Features
                  if (hotelDetails?.description != null)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          size: 16,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            hotelDetails!.description!,
                            style: TextStyle(fontSize: 11, color: grey717),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                ] else
                  CommonTextWidget.PoppinsRegular(
                    text: 'No rooms available',
                    fontSize: 14,
                    color: grey717,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
