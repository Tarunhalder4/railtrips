import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/BusScreens/bus_item_widget.dart';
import 'package:makeyourtripapp/BusScreens/select_seat_page.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/bus_search_controller.dart';
import 'package:makeyourtripapp/Model/BusModel/bus_search_response.dart';
import 'package:makeyourtripapp/Screens/Utills/common_button_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

class ShowBusList extends StatefulWidget {
  final String? agentId;
  final String? journeyDate;
  final String? originCityId;
  final String? destinationCityId;
  final String? originName;
  final String? destinationName;

  const ShowBusList({
    super.key,
    this.agentId,
    this.journeyDate,
    this.originCityId,
    this.destinationCityId,
    this.originName,
    this.destinationName,
  });

  @override
  State<ShowBusList> createState() => _ShowBusListState();
}

class _ShowBusListState extends State<ShowBusList> {
  final BusSearchController controller = Get.put(BusSearchController());
  final RxInt selectedBusIndex = (-1).obs;
  final RxString selectedSortOption = 'Price'.obs;

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() async {
    try {
      // Use provided parameters or fallback to defaults
      final journeyDate = widget.journeyDate ?? '2025-10-07';
      final originCityId = widget.originCityId ?? '9573';
      final destinationCityId = widget.destinationCityId ?? '8463';

      // Set origin and destination names if provided
      if (widget.originName != null) {
        controller.origin.value = widget.originName!;
      }
      if (widget.destinationName != null) {
        controller.destination.value = widget.destinationName!;
      }

      // Load data from actual API
      await controller.searchBuses(
        journeyDate: journeyDate,
        originCityId: originCityId,
        destinationCityId: destinationCityId,
      );
    } catch (e) {
      // Fallback to sample data if API fails
      print('Error API call failed, loading sample data: $e');
      // controller.loadSampleData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF2F,
      appBar: AppBar(
        backgroundColor: redCA0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Obx(() => CommonTextWidget.PoppinsBold(
              text:
                  '${controller.origin.value} to ${controller.destination.value}',
              color: Colors.white,
              fontSize: 16,
            )),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchSummary(),
          Expanded(child: _buildBusList()),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildSearchSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Obx(() => Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (controller.busResults.isNotEmpty)
                    CommonTextWidget.PoppinsMedium(
                      text: '${controller.busResults.length} buses found',
                      fontSize: 14,
                      color: grey717,
                    ),
                  CommonTextWidget.PoppinsMedium(
                    text: controller.journeyDate.value,
                    fontSize: 14,
                    color: grey717,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.sort, size: 16, color: grey717),
                  const SizedBox(width: 8),
                  CommonTextWidget.PoppinsRegular(
                    text: 'Sort by: ',
                    fontSize: 12,
                    color: grey717,
                  ),
                  Obx(() => CommonTextWidget.PoppinsMedium(
                        text: selectedSortOption.value,
                        fontSize: 12,
                        color: redCA0,
                      )),
                ],
              ),
            ],
          )),
    );
  }

  Widget _buildBusList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator(color: redCA0));
      }

      if (controller.errorMessage.value.isNotEmpty) {
        return _buildErrorState();
      }

      if (controller.busResults.isEmpty) {
        return _buildEmptyState();
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 100),
        itemCount: controller.busResults.length,
        itemBuilder: (context, index) {
          final bus = controller.busResults[index];
          return Obx(() => BusItemWidget(
                busResult: bus,
                isSelected: selectedBusIndex.value == index,
                onTap: () {
                  selectedBusIndex.value = index;
                  // _navigateToBooking(bus);
                  //_showBusDetails(bus);
                },
              ));
        },
      );
    });
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: grey717),
          const SizedBox(height: 16),
          CommonTextWidget.PoppinsMedium(
            text: controller.errorMessage.value,
            fontSize: 16,
            color: grey717,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          CommonButtonWidget.button(
            text: 'Retry',
            buttonColor: redCA0,
            onTap: () {
              // Retry logic
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_bus_outlined, size: 64, color: grey717),
          const SizedBox(height: 16),
          CommonTextWidget.PoppinsMedium(
            text: 'No buses found',
            fontSize: 16,
            color: grey717,
          ),
          const SizedBox(height: 8),
          CommonTextWidget.PoppinsRegular(
            text: 'Try adjusting your search criteria',
            fontSize: 14,
            color: greyA1A,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Obx(() {
      if (selectedBusIndex.value >= 0) {
        final selectedBus = controller.busResults[selectedBusIndex.value];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selected: ${selectedBus.travelName}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: grey717,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    CommonTextWidget.PoppinsBold(
                      text: '₹${selectedBus.busPrice.publishedPriceRoundedOff}',
                      fontSize: 16,
                      color: redCA0,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 1,
                child: CommonButtonWidget.button(
                  text: 'Book Now',
                  buttonColor: redCA0,
                  onTap: () => _navigateToBooking(selectedBus),
                ),
              ),
            ],
          ),
        );
      }
      return const SizedBox.shrink();
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: greyD8D,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonTextWidget.PoppinsBold(
                    text: 'Sort & Filter',
                    fontSize: 18,
                    color: black2E2,
                  ),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: CommonTextWidget.PoppinsMedium(
                      text: 'Done',
                      fontSize: 16,
                      color: redCA0,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsMedium(
                    text: 'Sort by',
                    fontSize: 16,
                    color: black2E2,
                  ),
                  const SizedBox(height: 12),
                  ...['Price', 'Departure Time', 'Arrival Time', 'Duration']
                      .map((option) {
                    return Obx(() => RadioListTile<String>(
                          title: CommonTextWidget.PoppinsRegular(
                            text: option,
                            fontSize: 14,
                            color: black2E2,
                          ),
                          value: option,
                          groupValue: selectedSortOption.value,
                          onChanged: (value) {
                            selectedSortOption.value = value!;
                            _applySorting(value);
                          },
                          activeColor: redCA0,
                          contentPadding: EdgeInsets.zero,
                        ));
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _applySorting(String sortOption) {
    switch (sortOption) {
      case 'Price':
        controller.sortByPrice();
        break;
      case 'Departure Time':
        controller.sortByDepartureTime();
        break;
      case 'Arrival Time':
        controller.sortByArrivalTime();
        break;
      case 'Duration':
        controller.sortByDuration();
        break;
    }
  }

  void _navigateToBooking(BusResult bus) {
    Get.to(() => SelectSeatPage(
          busType: bus.busType,
          travelName: bus.travelName,
          routeId: bus.routeId,
          traceId: controller.traceId.value,
          resultIndex: bus.resultIndex.toString(),
          origin: controller.origin.value,
          destination: controller.destination.value,
          journeyDate: controller.journeyDate.value,
        ));
  }
}
