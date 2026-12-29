import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/network/hotel_api.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import 'package:makeyourtripapp/features/hotels/presentation/hotel_detail_page.dart';
import 'package:makeyourtripapp/features/hotels/presentation/hotel_filter_screen.dart';
import '../../../core/utils/utills.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../data/combined_hotel_data.dart';
import '../data/models/RequestModel/hotel_details_by_codes_request.dart';
import '../data/models/RequestModel/hotel_search1_request.dart';
import '../data/models/RequestModel/hotel_search_request_model.dart';
import '../data/models/ResponseModel/hotel_details_response.dart';
import '../data/models/ResponseModel/hotel_search_response.dart';
import 'hotel_search_screen.dart';

class HotelSearchResultController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<CombinedHotelData> hotels = <CombinedHotelData>[].obs;
  final RxList<CombinedHotelData> allHotels =
      <CombinedHotelData>[].obs; // Store all hotels
  final RxString errorMessage = ''.obs;
  late Position currentPosition;

  // Filter values
  double minPriceFilter = 0;
  double maxPriceFilter = 50000;
  int? starRatingFilter;
  List<String> selectedPriceRangesFilter = [];
  List<String> selectedMealOptionsFilter = [];
  List<String> selectedRoomAmenitiesFilter = [];
  List<String> selectedAmenitiesFilter = [];
  List<String> selectedHouseRulesFilter = [];
  List<String> selectedBrandsFilter = [];

  final String cityCode;
  final String checkIn;
  final String checkOut;
  final int rooms;
  final int adults;
  final int children;

  HotelSearchResultController({
    required this.cityCode,
    required this.checkIn,
    required this.checkOut,
    required this.rooms,
    required this.adults,
    required this.children,
  });

  // Predefined amenities with keywords for matching
  static const Map<String, List<String>> _amenityKeywords = {
    'WiFi': ['wifi', 'wi-fi', 'wireless', 'internet'],
    'Pool': ['pool', 'swimming'],
    'Parking': ['parking', 'car park'],
    'Room Service': ['room service', 'roomservice'],
    'Bonfire': ['bonfire', 'campfire'],
    'Transfers': [
      'transfer',
      'shuttle',
      'airport transfer',
      'railway transfer'
    ],
    'Spa': ['spa', 'massage', 'wellness'],
    'Bar': ['bar', 'pub', 'lounge'],
    'Cafe': ['cafe', 'coffee', 'café'],
    'Smoking': ['smoking', 'smoke'],
    'Alcohol Allowed': ['alcohol', 'liquor', 'wine', 'beer', 'drink'],
  };

  // Helper function to check if facility matches filter
  bool _facilityMatchesFilter(String facility, String filterName) {
    final facilityLower = facility.toLowerCase().trim();
    final filterLower = filterName.toLowerCase().trim();

    // Check if facility contains filter name
    if (facilityLower.contains(filterLower) ||
        filterLower.contains(facilityLower)) {
      return true;
    }

    // Check if facility contains any of the keywords
    final keywords = _amenityKeywords[filterName];
    if (keywords != null) {
      for (var keyword in keywords) {
        if (facilityLower.contains(keyword.toLowerCase())) {
          return true;
        }
      }
    }

    return false;
  }

  @override
  void onInit() {
    super.onInit();
    searchHotels();
  }

  Future<void> searchHotels() async {
    isLoading.value = true;
    errorMessage.value = '';
    hotels.clear();

    try {
      // Step 1: Get hotel list
      final hotelListResponse = await HotelApi.getHotelList(
          cityCode); ///////////////////////////// demo data
      //final hotelListResponse = HotelListResponse.fromJson(await readJsonFromNewHotelList());  ///////////////////////////// live data

      if (hotelListResponse.hotels == null ||
          hotelListResponse.hotels!.isEmpty) {
        errorMessage.value = 'No hotels found in this city';
        return;
      }

      // Get hotel codes - take all available or maximum
      final hotelItems = hotelListResponse.hotels!;
      final codes = hotelItems
          .map((item) => item.hotelCode.toString())
          // .take(10)
          .join(',');

      // final codes = hotelItems
      //     .map((item) => item.hotelCode.toString())
      //     .join(',');

      final hotelCodes = HotelSearchController.searchHotelCode.isNotEmpty
          ? '$codes,${HotelSearchController.searchHotelCode}'
          : codes;

      // Create PaxRoom for each room
      int adultsPerRoom = adults ~/ rooms;
      int remainingAdults = adults % rooms;

      List<PaxRoom> paxRooms = [];
      for (int i = 0; i < rooms; i++) {
        int roomAdults = adultsPerRoom + (i < remainingAdults ? 1 : 0);
        int roomChildren = (i == 0) ? children : 0;
        paxRooms.add(PaxRoom(
          adults: roomAdults,
          children: roomChildren,
          childrenAges: (i == 0 && children > 0)
              ? List.generate(children, (index) => 5)
              : [],
        ));
      }

      // Step 2: Call search1 API
      final search1Request = HotelSearch1Request(
        agentId: SharedPref.agentId,
        checkIn: checkIn,
        checkOut: checkOut,
        hotelCodes: hotelCodes,
        noOfRooms: rooms,
        page: 1,
        paxRooms: paxRooms,
        guestNationality: 'IN',
        filters: null,
      );

      final search1Response =
          await HotelApi.search(search1Request); //// demo data
      // final search1Response = HotelSearch1Response.fromJson(await readJsonFromNewHotelSearch());  /// live data

      // Step 3: Get hotel details with images - use hotel codes from search1Response
      // String detailsHotelCodes = '';
      // if (search1Response.hotelResult != null && search1Response.hotelResult!.isNotEmpty) {
      //   detailsHotelCodes = search1Response.hotelResult!
      //       .map((result) => result.hotelCode ?? '')
      //       .where((code) => code.isNotEmpty)
      //       .join(',');
      // } else {
      //   // Fallback to all hotel codes if search1Response is empty
      //   detailsHotelCodes = hotelCodes;
      // }

      final detailsRequest = HotelDetailsByCodesRequest(
        // hotelCodes: detailsHotelCodes,
        hotelCodes: hotelCodes,
      );

      final detailsResponse =
          await HotelApi.getHotelDetailsByCodes(detailsRequest); ///// live data
      // final detailsResponse = HotelDetailResponse.fromJson(await readJsonFromNewHotelDetail());  /////// demo data

      // Step 4: Combine the data - Only add hotels that have search1Result (price data)
      final List<CombinedHotelData> combinedData = [];

      // Create a set of hotel codes that have search1Result for quick lookup
      final Set<String> hotelsWithPrice = {};
      if (search1Response.hotelResult != null) {
        for (var result in search1Response.hotelResult!) {
          if (result.hotelCode != null && result.hotelCode!.isNotEmpty) {
            hotelsWithPrice.add(result.hotelCode!);
          }
        }
      }

      // Only process hotels that have price data from search1
      for (var hotelItem in hotelItems) {
        final hotelCodeStr = hotelItem.hotelCode.toString();

        // Skip hotels that don't have price data
        if (!hotelsWithPrice.contains(hotelCodeStr)) {
          continue;
        }

        // Find corresponding search1 result
        HotelResult? search1Result;
        if (search1Response.hotelResult != null) {
          try {
            search1Result = search1Response.hotelResult?.firstWhere(
              (result) => result.hotelCode == hotelCodeStr,
            );
          } catch (e) {
            // Should not happen since we already checked, but handle gracefully
            continue;
          }
        } else {
          continue;
        }

        // Find corresponding hotel details
        HotelDetails? hotelDetails;
        if (detailsResponse.hotelDetails != null) {
          try {
            hotelDetails = detailsResponse.hotelDetails!.firstWhere(
              (details) => details.hotelCode == hotelCodeStr,
            );
          } catch (e) {
            // Not found, will be null - that's okay, we'll still show the hotel
          }
        }

        combinedData.add(CombinedHotelData(
          hotelItem: hotelItem,
          search1Result: search1Result,
          hotelDetails: hotelDetails,
        ));
      }

      // Sort hotels by price (ascending - lowest first)
      combinedData.sort((a, b) {
        double? priceA;
        double? priceB;

        if (a.search1Result != null &&
            a.search1Result!.rooms != null &&
            a.search1Result!.rooms!.isNotEmpty) {
          final validRooms = a.search1Result!.rooms!
              .where((room) => room.totalFare != null && room.totalFare! > 0)
              .map((room) => room.totalFare!)
              .toList();
          if (validRooms.isNotEmpty) {
            priceA = validRooms.reduce((x, y) => x < y ? x : y);
          }
        }

        if (b.search1Result != null &&
            b.search1Result!.rooms != null &&
            b.search1Result!.rooms!.isNotEmpty) {
          final validRooms = b.search1Result!.rooms!
              .where((room) => room.totalFare != null && room.totalFare! > 0)
              .map((room) => room.totalFare!)
              .toList();
          if (validRooms.isNotEmpty) {
            priceB = validRooms.reduce((x, y) => x < y ? x : y);
          }
        }

        // Hotels with no price go to the end
        if (priceA == null && priceB == null) return 0;
        if (priceA == null) return 1;
        if (priceB == null) return -1;

        return priceA.compareTo(priceB);
      });

      currentPosition = await getCurrentLocation();

      if(currentPosition != null){
        sortHotelsByDistance(combinedData,currentPosition);
      }

      allHotels.value = combinedData;
      hotels.value = combinedData;
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  // Apply filters to hotels
  void applyFilters({
    double? minPrice,
    double? maxPrice,
    int? starRating,
    List<String>? selectedPriceRanges,
    List<String>? selectedMealOptions,
    List<String>? selectedRoomAmenities,
    List<String>? selectedAmenities,
    List<String>? selectedHouseRules,
    List<String>? selectedBrands,
  }) {
    minPriceFilter = minPrice ?? 0;
    maxPriceFilter = maxPrice ?? 50000;
    starRatingFilter = starRating;
    selectedPriceRangesFilter = selectedPriceRanges ?? [];
    selectedMealOptionsFilter = selectedMealOptions ?? [];
    selectedRoomAmenitiesFilter = selectedRoomAmenities ?? [];
    selectedAmenitiesFilter = selectedAmenities ?? [];
    selectedHouseRulesFilter = selectedHouseRules ?? [];
    selectedBrandsFilter = selectedBrands ?? [];

    List<CombinedHotelData> filtered = allHotels.where((hotel) {
      // Price filter
      double? hotelMinPrice;
      if (hotel.search1Result != null &&
          hotel.search1Result!.rooms != null &&
          hotel.search1Result!.rooms!.isNotEmpty) {
        final validRooms = hotel.search1Result!.rooms!
            .where((room) => room.totalFare != null && room.totalFare! > 0)
            .map((room) => room.totalFare!)
            .toList();
        if (validRooms.isNotEmpty) {
          hotelMinPrice = validRooms.reduce((a, b) => a < b ? a : b);
        }
      }

      if (hotelMinPrice != null) {
        // If price ranges are selected, check if hotel price falls in any selected range
        if (selectedPriceRangesFilter.isNotEmpty) {
          bool priceInSelectedRange = false;
          for (var rangeKey in selectedPriceRangesFilter) {
            final parts = rangeKey.split('-');
            if (parts.length == 2) {
              final rangeMin = double.tryParse(parts[0]) ?? 0;
              final rangeMax = double.tryParse(parts[1]) ?? 50000;
              if (hotelMinPrice! >= rangeMin && hotelMinPrice! <= rangeMax) {
                priceInSelectedRange = true;
                break;
              }
            }
          }
          if (!priceInSelectedRange) {
            return false;
          }
        } else {
          // Use slider range if no checkboxes selected
          if (hotelMinPrice! < minPriceFilter ||
              hotelMinPrice! > maxPriceFilter) {
            return false;
          }
        }
      } else {
        // If no price available, skip if price filter is applied
        if (selectedPriceRangesFilter.isNotEmpty ||
            minPriceFilter > 0 ||
            maxPriceFilter < 50000) {
          return false;
        }
      }

      // Star rating filter
      if (starRatingFilter != null) {
        int? hotelStarRating;
        // Prefer hotelDetails.rating (int), fallback to hotelItem.rating (String)
        if (hotel.hotelDetails?.hotelRating != null) {
          hotelStarRating = hotel.hotelDetails!.hotelRating;
        } else if (hotel.hotelItem.hotelRating != null) {
          // Convert string rating to int (e.g., "FiveStar" -> 5, "FourStar" -> 4)
          final ratingStr = hotel.hotelItem.hotelRating!.toLowerCase();
          if (ratingStr.contains('five'))
            hotelStarRating = 5;
          else if (ratingStr.contains('four'))
            hotelStarRating = 4;
          else if (ratingStr.contains('three'))
            hotelStarRating = 3;
          else if (ratingStr.contains('two'))
            hotelStarRating = 2;
          else if (ratingStr.contains('one')) hotelStarRating = 1;
        }

        if (hotelStarRating != starRatingFilter) {
          return false;
        }
      }

      // Meal options filter
      if (selectedMealOptionsFilter.isNotEmpty) {
        bool hasMatchingMeal = false;

        if (hotel.search1Result != null &&
            hotel.search1Result!.rooms != null &&
            hotel.search1Result!.rooms!.isNotEmpty) {
          for (var room in hotel.search1Result!.rooms!) {
            final mealType = room.mealType.toString();
            final mealTypeName = mealType.replaceAll('MealType.', '');

            // Map filter screen meal options to actual meal types
            for (var selectedMeal in selectedMealOptionsFilter) {
              bool matches = false;

              if (selectedMeal == 'Breakfast Included') {
                matches = mealTypeName == 'BREAK_FAST' ||
                    mealTypeName == 'BREAKFAST_FOR_2';
              } else if (selectedMeal == 'Breakfast + Lunch/Dinner Included') {
                matches = mealTypeName == 'BREAKFAST_FOR_2' ||
                    mealTypeName == 'DINNER';
              } else if (selectedMeal == 'All Meals Included') {
                matches = mealTypeName == 'BREAKFAST_FOR_2' ||
                    mealTypeName == 'BREAK_FAST' ||
                    mealTypeName == 'DINNER';
              }

              if (matches) {
                hasMatchingMeal = true;
                break;
              }
            }

            if (hasMatchingMeal) break;
          }
        }

        if (!hasMatchingMeal) {
          return false;
        }
      }

      // Room Amenities filter
      if (selectedRoomAmenitiesFilter.isNotEmpty) {
        bool hasMatchingRoomAmenity = false;

        if (hotel.search1Result != null &&
            hotel.search1Result!.rooms != null &&
            hotel.search1Result!.rooms!.isNotEmpty) {
          for (var room in hotel.search1Result!.rooms!) {
            if (room.name != null && room.name!.isNotEmpty) {
              final roomName = room.name!.join(' ').toLowerCase();
              for (var amenity in selectedRoomAmenitiesFilter) {
                if (roomName.contains(amenity.toLowerCase())) {
                  hasMatchingRoomAmenity = true;
                  break;
                }
              }
              if (hasMatchingRoomAmenity) break;
            }
          }
        }

        if (!hasMatchingRoomAmenity) {
          return false;
        }
      }

      // Amenities filter - ALL selected amenities must be present (AND logic)
      if (selectedAmenitiesFilter.isNotEmpty) {
        if (hotel.hotelDetails?.hotelFacilities == null ||
            hotel.hotelDetails!.hotelFacilities!.isEmpty) {
          return false; // Skip if hotel has no facilities
        }

        final facilities = hotel.hotelDetails!.hotelFacilities!;

        // Check if hotel has ALL selected amenities
        for (var selectedAmenity in selectedAmenitiesFilter) {
          // Check if any facility matches this filter
          bool found = facilities.any(
              (facility) => _facilityMatchesFilter(facility, selectedAmenity));

          if (!found) {
            return false; // Hotel doesn't have this amenity
          }
        }
      }

      // House Rules filter
      if (selectedHouseRulesFilter.isNotEmpty) {
        bool hasMatchingHouseRule = false;

        if (hotel.hotelDetails?.description != null) {
          final description = hotel.hotelDetails!.description!.toLowerCase();
          for (var rule in selectedHouseRulesFilter) {
            final ruleLower = rule.toLowerCase();
            if (description
                    .contains(ruleLower.replaceAll('allowed', '').trim()) ||
                description.contains(ruleLower)) {
              hasMatchingHouseRule = true;
              break;
            }
          }
        }

        if (!hasMatchingHouseRule &&
            hotel.hotelDetails?.hotelFacilities != null) {
          final facilities = hotel.hotelDetails!.hotelFacilities!
              .map((f) => f.toLowerCase())
              .toList();
          for (var rule in selectedHouseRulesFilter) {
            final ruleLower = rule.toLowerCase();
            if (facilities.any((f) =>
                f.contains(ruleLower.replaceAll('allowed', '').trim()))) {
              hasMatchingHouseRule = true;
              break;
            }
          }
        }

        if (!hasMatchingHouseRule) {
          return false;
        }
      }

      // Brands filter
      if (selectedBrandsFilter.isNotEmpty) {
        bool hasMatchingBrand = false;

        final hotelName = hotel.hotelItem.hotelName?.toLowerCase() ?? '';
        for (var brand in selectedBrandsFilter) {
          final brandLower = brand.toLowerCase();
          if (hotelName.contains(brandLower)) {
            hasMatchingBrand = true;
            break;
          }
        }

        if (!hasMatchingBrand) {
          return false;
        }
      }

      return true;
    }).toList();

    // Sort filtered hotels by price (ascending - lowest first)
    filtered.sort((a, b) {
      double? priceA;
      double? priceB;

      if (a.search1Result != null &&
          a.search1Result!.rooms != null &&
          a.search1Result!.rooms!.isNotEmpty) {
        final validRooms = a.search1Result!.rooms!
            .where((room) => room.totalFare != null && room.totalFare! > 0)
            .map((room) => room.totalFare!)
            .toList();
        if (validRooms.isNotEmpty) {
          priceA = validRooms.reduce((x, y) => x < y ? x : y);
        }
      }

      if (b.search1Result != null &&
          b.search1Result!.rooms != null &&
          b.search1Result!.rooms!.isNotEmpty) {
        final validRooms = b.search1Result!.rooms!
            .where((room) => room.totalFare != null && room.totalFare! > 0)
            .map((room) => room.totalFare!)
            .toList();
        if (validRooms.isNotEmpty) {
          priceB = validRooms.reduce((x, y) => x < y ? x : y);
        }
      }

      // Hotels with no price go to the end
      if (priceA == null && priceB == null) return 0;
      if (priceA == null) return 1;
      if (priceB == null) return -1;

      return priceA.compareTo(priceB);
    });

    hotels.value = filtered;
  }

  // Reset filters
  void resetFilters() {
    minPriceFilter = 0;
    maxPriceFilter = 50000;
    starRatingFilter = null;
    selectedPriceRangesFilter = [];
    selectedMealOptionsFilter = [];
    selectedRoomAmenitiesFilter = [];
    selectedAmenitiesFilter = [];
    selectedHouseRulesFilter = [];
    selectedBrandsFilter = [];
    hotels.value = allHotels.toList();
  }
}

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
              // Top right icons (heart and menu)
              // Positioned(
              //   top: 8,
              //   right: 8,
              //   child: Row(
              //     children: [
              //       Container(
              //         padding: const EdgeInsets.all(6),
              //         decoration: BoxDecoration(
              //           color: Colors.white.withOpacity(0.9),
              //           shape: BoxShape.circle,
              //         ),
              //         child: Icon(Icons.favorite_border, size: 20, color: black2E2),
              //       ),
              //       const SizedBox(width: 8),
              //       Container(
              //         padding: const EdgeInsets.all(6),
              //         decoration: BoxDecoration(
              //           color: Colors.white.withOpacity(0.9),
              //           shape: BoxShape.circle,
              //         ),
              //         child: Icon(Icons.more_vert, size: 20, color: black2E2),
              //       ),
              //     ],
              //   ),
              // ),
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
