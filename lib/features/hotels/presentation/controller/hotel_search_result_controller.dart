import 'package:geolocator/geolocator.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../../../core/network/hotel_api.dart';
import '../../../../core/storage/shared_pref.dart';
import '../../../../core/utils/utills.dart';
import '../../data/combined_hotel_data.dart';
import '../../data/models/RequestModel/hotel_details_by_codes_request.dart';
import '../../data/models/RequestModel/hotel_search1_request.dart';
import '../../data/models/RequestModel/hotel_search_request_model.dart';
import '../../data/models/ResponseModel/hotel_details_response.dart';
import '../../data/models/ResponseModel/hotel_search_response.dart';
import 'hotel_search_controller.dart';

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
