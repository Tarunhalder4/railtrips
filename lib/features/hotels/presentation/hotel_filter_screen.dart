import 'package:flutter/material.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../data/combined_hotel_data.dart';

class HotelFilterScreen extends StatefulWidget {
  final int totalHotels;
  final List<CombinedHotelData> allHotels;
  final double initialMinPrice;
  final double initialMaxPrice;
  final int? initialStarRating;
  final List<String> initialSelectedPriceRanges;
  final List<String> initialSelectedMealOptions;
  final List<String> initialSelectedAmenities;

  const HotelFilterScreen({
    Key? key,
    required this.totalHotels,
    required this.allHotels,
    this.initialMinPrice = 0,
    this.initialMaxPrice = 50000,
    this.initialStarRating,
    this.initialSelectedPriceRanges = const [],
    this.initialSelectedMealOptions = const [],
    this.initialSelectedAmenities = const [],
  }) : super(key: key);

  @override
  State<HotelFilterScreen> createState() => _HotelFilterScreenState();
}

class _HotelFilterScreenState extends State<HotelFilterScreen> {
  String selectedCategory = 'Price per Night';
  String filterSearchQuery = '';
  bool _isUpdatingSliderProgrammatically = false;

  // Filter values
  late double minPrice;
  late double maxPrice;
  int? selectedStarRating;
  
  @override
  void initState() {
    super.initState();
    minPrice = widget.initialMinPrice;
    maxPrice = widget.initialMaxPrice;
    selectedStarRating = widget.initialStarRating;
    selectedPriceRanges = Set<String>.from(widget.initialSelectedPriceRanges);
    selectedMealOptions = Set<String>.from(widget.initialSelectedMealOptions);
    selectedAmenities = Set<String>.from(widget.initialSelectedAmenities);
    
    // Update slider range if price ranges are already selected
    if (selectedPriceRanges.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final priceRanges = [
          {'label': '₹ 0 - ₹ 1500', 'min': 0, 'max': 1500},
          {'label': '₹ 1500 - ₹ 3000', 'min': 1500, 'max': 3000},
          {'label': '₹ 3000 - ₹ 6000', 'min': 3000, 'max': 6000},
          {'label': '₹ 6000 - ₹ 9000', 'min': 6000, 'max': 9000},
          {'label': '₹ 9000 - ₹ 12000', 'min': 9000, 'max': 12000},
          {'label': '₹ 12000 - ₹ 15000', 'min': 12000, 'max': 15000},
          {'label': '₹ 15000 - ₹ 30000', 'min': 15000, 'max': 30000},
          {'label': '₹ 30000+', 'min': 30000, 'max': 50000},
        ];
        _updateSliderRangeFromSelectedRanges(priceRanges);
      });
    }
  }
  int? selectedUserRating;
  Set<String> selectedMealOptions = {};
  Set<String> selectedPropertyTypes = {};
  Set<String> selectedAmenities = {};
  bool freeCancellation = false;
  Set<String> selectedPriceRanges = {};

  final List<Map<String, dynamic>> categories = [
    {'name': 'Price per Night', 'icon': Icons.currency_rupee},
    {'name': 'Star Rating', 'icon': Icons.star},
    {'name': 'Meal Options', 'icon': Icons.restaurant},
    {'name': 'Amenities', 'icon': Icons.spa},
  ];

  final List<Map<String, dynamic>> mealOptions = [
    {'name': 'Breakfast + Lunch/Dinner Included'},
    {'name': 'All Meals Included'},
    {'name': 'Breakfast Included'},
    {'name': 'Pure Veg Properties'},
  ];

  final List<Map<String, dynamic>> propertyTypes = [
    {'name': 'Hotel'},
    {'name': 'Homestay'},
  ];

  // Predefined narrow filter list for amenities
  final List<Map<String, dynamic>> amenities = [
    {'name': 'WiFi', 'keywords': ['wifi', 'wi-fi', 'wireless', 'internet']},
    {'name': 'Pool', 'keywords': ['pool', 'swimming']},
    {'name': 'Parking', 'keywords': ['parking', 'car park']},
    {'name': 'Room Service', 'keywords': ['room service', 'roomservice']},
    {'name': 'Bonfire', 'keywords': ['bonfire', 'campfire']},
    {'name': 'Transfers', 'keywords': ['transfer', 'shuttle', 'airport transfer', 'railway transfer']},
    {'name': 'Spa', 'keywords': ['spa', 'massage', 'wellness']},
    {'name': 'Bar', 'keywords': ['bar', 'pub', 'lounge']},
    {'name': 'Cafe', 'keywords': ['cafe', 'coffee', 'café']},
    {'name': 'Smoking', 'keywords': ['smoking', 'smoke']},
    {'name': 'Alcohol Allowed', 'keywords': ['alcohol', 'liquor', 'wine', 'beer', 'drink']},
  ];
  
  // Helper function to check if facility contains the filter keyword
  bool _facilityMatchesFilter(String facility, String filterName, List<String>? keywords) {
    final facilityLower = facility.toLowerCase().trim();
    final filterLower = filterName.toLowerCase().trim();
    
    // Check if facility contains filter name
    if (facilityLower.contains(filterLower) || filterLower.contains(facilityLower)) {
      return true;
    }
    
    // Check if facility contains any of the keywords
    if (keywords != null) {
      for (var keyword in keywords) {
        if (facilityLower.contains(keyword.toLowerCase())) {
          return true;
        }
      }
    }
    
    return false;
  }

  int get appliedFiltersCount {
    int count = 0;
    if (minPrice > 0 || maxPrice < 50000) count++;
    if (selectedStarRating != null) count++;
    if (selectedUserRating != null) count++;
    if (selectedMealOptions.isNotEmpty) count++;
    if (selectedPropertyTypes.isNotEmpty) count++;
    if (selectedAmenities.isNotEmpty) count++;
    if (freeCancellation) count++;
    return count;
  }

  int _getFilteredHotelCount() {
    int count = 0;
    for (var hotel in widget.allHotels) {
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

      // Price filter - only apply if user has actually set a filter
      bool isPriceFilterApplied = selectedPriceRanges.isNotEmpty || 
                                   minPrice > widget.initialMinPrice || 
                                   maxPrice < widget.initialMaxPrice;
      
      if (isPriceFilterApplied) {
        if (hotelMinPrice != null) {
          // If price ranges are selected, check if hotel price falls in any selected range
          if (selectedPriceRanges.isNotEmpty) {
            bool priceInSelectedRange = false;
            for (var rangeKey in selectedPriceRanges) {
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
              continue;
            }
          } else {
            // Use slider range if no checkboxes selected
            if (hotelMinPrice! < minPrice || hotelMinPrice! > maxPrice) {
              continue;
            }
          }
        } else {
          // If no price available and price filter is applied, exclude this hotel
          continue;
        }
      }

      // Star rating filter
      if (selectedStarRating != null) {
        int? hotelStarRating;
        // Prefer hotelDetails.rating (int), fallback to hotelItem.rating (String)
        if (hotel.hotelDetails?.hotelRating != null) {
          hotelStarRating = hotel.hotelDetails!.hotelRating;
        } else if (hotel.hotelItem.hotelRating != null) {
          // Convert string rating to int (e.g., "FiveStar" -> 5, "FourStar" -> 4)
          final ratingStr = hotel.hotelItem.hotelRating!.toLowerCase();
          if (ratingStr.contains('five')) hotelStarRating = 5;
          else if (ratingStr.contains('four')) hotelStarRating = 4;
          else if (ratingStr.contains('three')) hotelStarRating = 3;
          else if (ratingStr.contains('two')) hotelStarRating = 2;
          else if (ratingStr.contains('one')) hotelStarRating = 1;
        }
        
        if (hotelStarRating != selectedStarRating) {
          continue;
        }
      }

      // Meal options filter
      if (selectedMealOptions.isNotEmpty) {
        bool hasMatchingMeal = false;
        
        if (hotel.search1Result != null &&
            hotel.search1Result!.rooms != null &&
            hotel.search1Result!.rooms!.isNotEmpty) {
          for (var room in hotel.search1Result!.rooms!) {
            final mealType = room.mealType.toString();
            final mealTypeName = mealType.replaceAll('MealType.', '');
            
            // Map filter screen meal options to actual meal types
            for (var selectedMeal in selectedMealOptions) {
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
          continue;
        }
      }

      // Amenities filter - ALL selected amenities must be present (AND logic)
      if (selectedAmenities.isNotEmpty) {
        if (hotel.hotelDetails?.hotelFacilities == null || 
            hotel.hotelDetails!.hotelFacilities!.isEmpty) {
          continue; // Skip if hotel has no facilities
        }
        
        final facilities = hotel.hotelDetails!.hotelFacilities!;
        
        // Check if hotel has ALL selected amenities
        bool hasAllSelectedAmenities = true;
        for (var selectedAmenity in selectedAmenities) {
          // Find the amenity config to get keywords
          final amenityConfig = amenities.firstWhere(
            (a) => a['name'] == selectedAmenity,
            orElse: () => {'name': selectedAmenity, 'keywords': []},
          );
          
          final keywords = amenityConfig['keywords'] as List<String>?;
          
          // Check if any facility matches this filter
          bool found = false;
          for (var facility in facilities) {
            if (_facilityMatchesFilter(facility, selectedAmenity, keywords)) {
              found = true;
              break;
            }
          }
          
          if (!found) {
            hasAllSelectedAmenities = false;
            break;
          }
        }
        
        if (!hasAllSelectedAmenities) {
          continue;
        }
      }

      count++;
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: black2E2),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonTextWidget.PoppinsBold(
                        text: 'Filters',
                        fontSize: 18,
                        color: black2E2,
                      ),
                      const SizedBox(height: 2),
                      CommonTextWidget.PoppinsRegular(
                        text: '${_getFilteredHotelCount()} of ${widget.totalHotels} hotels',
                        fontSize: 12,
                        color: grey717,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Main content
          Expanded(
            child: Row(
              children: [
                // Left sidebar - Categories
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: greyE9E.withOpacity(0.3),
                    border: Border(
                      right: BorderSide(color: greyE9E, width: 1),
                    ),
                  ),
                  child: ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = selectedCategory == category['name'];
                      final hasFilter = _hasFilterForCategory(category['name']);

                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedCategory = category['name'] as String;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : Colors.transparent,
                            border: isSelected
                                ? Border(
                                    left: BorderSide(
                                      color: redCA0,
                                      width: 3,
                                    ),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                category['icon'] as IconData,
                                size: 20,
                                color: isSelected ? redCA0 : grey717,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CommonTextWidget.PoppinsMedium(
                                  text: category['name'] as String,
                                  fontSize: 14,
                                  color: isSelected ? redCA0 : black2E2,
                                ),
                              ),
                              if (hasFilter)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: redCA0,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Right content - Filter options
                Expanded(
                  child: _buildFilterContent(),
                ),
              ],
            ),
          ),

          // Bottom bar with applied filters and buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _resetFilters();
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: greyE9E),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: CommonTextWidget.PoppinsMedium(
                          text: 'Reset',
                          fontSize: 14,
                          color: black2E2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          // Apply filters and go back
                          final filterData = _getFilterData();
                          Navigator.of(context).pop(filterData);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: redCA0,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                          child: CommonTextWidget.PoppinsBold(
                            text: 'APPLY FILTERS',
                            fontSize: 14,
                            color: Colors.white,
                          ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterContent() {
    switch (selectedCategory) {
      case 'Price per Night':
        return _buildPriceFilter();
      case 'Star Rating':
        return _buildStarRatingFilter();
      case 'Meal Options':
        return _buildMealOptionsFilter();
      case 'Amenities':
        return _buildAmenitiesFilter();
      default:
        return Center(
          child: CommonTextWidget.PoppinsRegular(
            text: 'Filter options for ${selectedCategory}',
            fontSize: 14,
            color: grey717,
          ),
        );
    }
  }

  Widget _buildPriceFilter() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTextWidget.PoppinsSemiBold(
              text: 'PRICE PER NIGHT',
              fontSize: 14,
              color: black2E2,
            ),
            const SizedBox(height: 24),
            RangeSlider(
              values: RangeValues(minPrice, maxPrice),
              min: 0,
              max: 50000,
              divisions: 50,
              labels: RangeLabels(
                '₹${minPrice.toInt()}',
                '₹${maxPrice.toInt()}',
              ),
              onChanged: (RangeValues values) {
                setState(() {
                  minPrice = values.start;
                  maxPrice = values.end;
                  // Only clear selected price ranges when slider is manually adjusted by user
                  // Don't clear if slider is being updated programmatically
                  if (!_isUpdatingSliderProgrammatically) {
                    selectedPriceRanges.clear();
                  }
                });
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹0'),
                Text('₹50,000'),
              ],
            ),
            const SizedBox(height: 24),
            Divider(color: greyE9E),
            const SizedBox(height: 16),
            ..._buildPriceRangeOptions(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPriceRangeOptions() {
    final priceRanges = [
      {'label': '₹ 0 - ₹ 1500', 'min': 0, 'max': 1500},
      {'label': '₹ 1500 - ₹ 3000', 'min': 1500, 'max': 3000},
      {'label': '₹ 3000 - ₹ 6000', 'min': 3000, 'max': 6000},
      {'label': '₹ 6000 - ₹ 9000', 'min': 6000, 'max': 9000},
      {'label': '₹ 9000 - ₹ 12000', 'min': 9000, 'max': 12000},
      {'label': '₹ 12000 - ₹ 15000', 'min': 12000, 'max': 15000},
      {'label': '₹ 15000 - ₹ 30000', 'min': 15000, 'max': 30000},
      {'label': '₹ 30000+', 'min': 30000, 'max': 50000},
    ];

    return priceRanges.map((range) {
      final rangeKey = '${range['min']}-${range['max']}';
      final isSelected = selectedPriceRanges.contains(rangeKey);
      
      return CheckboxListTile(
        value: isSelected,
        onChanged: (value) {
          setState(() {
            if (value == true) {
              selectedPriceRanges.add(rangeKey);
            } else {
              selectedPriceRanges.remove(rangeKey);
            }
            // Update slider range based on all selected ranges
            _updateSliderRangeFromSelectedRanges(priceRanges);
          });
        },
        title: CommonTextWidget.PoppinsRegular(
          text: range['label'] as String,
          fontSize: 14,
          color: black2E2,
        ),
        contentPadding: EdgeInsets.zero,
      );
    }).toList();
  }

  void _updateSliderRangeFromSelectedRanges(List<Map<String, dynamic>> priceRanges) {
    _isUpdatingSliderProgrammatically = true;
    
    if (selectedPriceRanges.isEmpty) {
      minPrice = 0;
      maxPrice = 50000;
      _isUpdatingSliderProgrammatically = false;
      return;
    }

    double min = double.infinity;
    double max = 0.0;

    for (var rangeKey in selectedPriceRanges) {
      final parts = rangeKey.split('-');
      if (parts.length == 2) {
        final rangeMin = double.tryParse(parts[0]) ?? 0;
        final rangeMax = double.tryParse(parts[1]) ?? 50000;
        if (rangeMin < min) min = rangeMin;
        if (rangeMax > max) max = rangeMax;
      }
    }

    setState(() {
      minPrice = min == double.infinity ? 0 : min;
      maxPrice = max == 0.0 ? 50000 : max;
    });
    
    // Reset flag after a short delay to allow slider to update
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _isUpdatingSliderProgrammatically = false;
      }
    });
  }

  Widget _buildStarRatingFilter() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsSemiBold(
            text: 'STAR RATING',
            fontSize: 14,
            color: black2E2,
          ),
          const SizedBox(height: 16),
          ...List.generate(5, (index) {
            final rating = 5 - index;
            final isSelected = selectedStarRating == rating;
            return CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  selectedStarRating = value! ? rating : null;
                });
              },
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                  (i) => SizedBox(
                    width: 16,
                    child: Icon(
                      i < rating ? Icons.star : Icons.star_border,
                      size: 14,
                      color: Colors.amber,
                    ),
                  ),
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMealOptionsFilter() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsSemiBold(
            text: 'MEAL OPTIONS',
            fontSize: 14,
            color: black2E2,
          ),
          const SizedBox(height: 16),
          ...mealOptions.map((option) {
            final isSelected = selectedMealOptions.contains(option['name']);

            return CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  if (value!) {
                    selectedMealOptions.add(option['name']);
                  } else {
                    selectedMealOptions.remove(option['name']);
                  }
                });
              },
              title: Text(option['name']),
              contentPadding: EdgeInsets.zero,
            );
          }),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildPropertyTypeFilter() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTextWidget.PoppinsSemiBold(
            text: 'PROPERTY TYPE',
            fontSize: 14,
            color: black2E2,
          ),
          const SizedBox(height: 16),
          ...propertyTypes.map((type) {
            final isSelected = selectedPropertyTypes.contains(type['name']);

            return CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  if (value!) {
                    selectedPropertyTypes.add(type['name']);
                  } else {
                    selectedPropertyTypes.remove(type['name']);
                  }
                });
              },
              title: Text(type['name']),
              contentPadding: EdgeInsets.zero,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAmenitiesFilter() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          CommonTextWidget.PoppinsSemiBold(
            text: 'AMENITIES',
            fontSize: 14,
            color: black2E2,
          ),
          const SizedBox(height: 16),
          ...amenities.map((amenity) {
            final isSelected = selectedAmenities.contains(amenity['name']);

            return CheckboxListTile(
              value: isSelected,
              onChanged: (value) {
                setState(() {
                  if (value!) {
                    selectedAmenities.add(amenity['name']);
                  } else {
                    selectedAmenities.remove(amenity['name']);
                  }
                });
              },
              title: CommonTextWidget.PoppinsRegular(
                text: amenity['name'] as String,
                fontSize: 14,
                color: black2E2,
              ),
              contentPadding: EdgeInsets.zero,
            );
          }),
          ],
        ),
      ),
    );
  }

  bool _hasFilterForCategory(String category) {
    switch (category) {
      case 'Price per Night':
        return minPrice > 0 || maxPrice < 50000;
      case 'Star Rating':
        return selectedStarRating != null;
      case 'User Rating':
        return selectedUserRating != null;
      case 'Meal Options':
        return selectedMealOptions.isNotEmpty;
      case 'Property Type':
        return selectedPropertyTypes.isNotEmpty;
      case 'Free Cancellation':
        return freeCancellation;
      case 'Amenities':
        return selectedAmenities.isNotEmpty;
      default:
        return false;
    }
  }

  void _resetFilters() {
    setState(() {
      minPrice = 0;
      maxPrice = 50000;
      selectedStarRating = null;
      selectedUserRating = null;
      selectedMealOptions.clear();
      selectedPropertyTypes.clear();
      selectedAmenities.clear();
      freeCancellation = false;
      selectedPriceRanges.clear();
    });
  }

  Map<String, dynamic> _getFilterData() {
    return {
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'starRating': selectedStarRating,
      'selectedPriceRanges': selectedPriceRanges.toList(),
      'selectedMealOptions': selectedMealOptions.toList(),
      'selectedAmenities': selectedAmenities.toList(),
    };
  }
}

