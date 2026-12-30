import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/utils/utills.dart';
import '../../../app/theme/colors.dart';
import '../../flights/presentation/screens/flight_search_screen2.dart';
import '../data/models/ResponseModel/hotel_suggestion.dart';
import 'controller/hotel_search_controller.dart';
import 'hotel_search_city_screen.dart';
import 'hotel_search_result.dart';

class HotelSearchScreen extends GetView<HotelSearchController> {
  const HotelSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HotelSearchController>(
      init: HotelSearchController(),
      builder: (_) {
        return Scaffold(
          backgroundColor: white,
          body: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: screenWidth(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Obx(() => Row(
                        children: [
                          Expanded(
                            child: InfoRowCard(
                              title1: controller.city.value.isEmpty
                                  ? 'City'
                                  : controller.city.value,
                              leftIcon: Icons.search,
                              title2: "India",
                              onTapLeft: () async {
                                var result = await Get.to(
                                      () => const HotelSearchCityScreen(),
                                );

                                if (result != null && result is Data) {
                                  controller.updateCity(result);

                                  HotelSearchController.searchHotelCode =
                                  result.type == "hotel"
                                      ? result.hotelCode ?? ""
                                      : "";
                                }
                              },
                            ),
                          ),

                          const SizedBox(width: 8),

                          ElevatedButton(
                            onPressed: controller.isNearMeLoading.value
                                ? null
                                : controller.searchNearMe,

                            child: controller.isNearMeLoading.value
                                ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                                : const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.my_location, size: 18),
                                SizedBox(width: 5),
                                Text("Near Me"),
                              ],
                            ),
                          ),
                        ],
                      )),

                      Obx(() =>InfoRowCard(leftIcon: Icons.calendar_month,onTapLeft: () => _pickDates(context),title1: _formatDate(controller.checkIn.value),title2: '${controller.nights} NIGHTS', title4: _formatDate(controller.checkOut.value),),),
                      Obx(() =>InfoRowCard(title1:'${controller.rooms.value} Room, ${controller.adults.value} Adults & ${controller.children.value} Children', onTapLeft: () async {
                        await showModalBottomSheet(
                          context: context,
                          builder: (_) => _GuestPicker(controller: controller),
                        );
                      }, leftIcon: Icons.person,),),
                      SizedBox(height: 40),
                      GradientButton(text: "SEARCH", onPressed: () {
                        // Validate inputs
                        if (controller.cityCode.value.isEmpty) {
                          Get.snackbar(
                            'Error',
                            'Please select a destination city',
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                          return;
                        }

                        // Format dates as YYYY-MM-DD
                        String formatDate(DateTime date) {
                          return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                        }

                        // Navigate to search results
                        Get.to(() => HotelSearchResult(
                          cityCode: controller.cityCode.value,
                          checkIn: formatDate(controller.checkIn.value),
                          checkOut: formatDate(controller.checkOut.value),
                          rooms: controller.rooms.value,
                          adults: controller.adults.value,
                          children: controller.children.value,
                        ));
                      },),

                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickDates(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTimeRange? range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 2),
      initialDateRange: DateTimeRange(
        start: controller.checkIn.value,
        end: controller.checkOut.value,
      ),
    );
    if (range != null) {
      controller.updateDates(range.start, range.end);
    }
  }

  String _dowShort(int weekday) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[(weekday + 5) % 7];
  }

  String _monthShort(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  String _formatDate(DateTime d) {
    return '${d.day} ${_monthShort(d.month)} \'${d.year % 100}, ${_dowShort(d.weekday)}';
  }
}

class _GuestPicker extends StatelessWidget {
  final HotelSearchController controller;

  const _GuestPicker({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _StepperRow(
              title: 'Rooms',
              value: controller.rooms,
              minValue: 1,
            ),
            const SizedBox(height: 8),
            _StepperRow(
              title: 'Adults',
              value: controller.adults,
              minValue: 1,
            ),
            const SizedBox(height: 8),
            _StepperRow(
              title: 'Children',
              value: controller.children,
              minValue: 0,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepperRow extends StatelessWidget {
  final String title;
  final RxInt value;
  final int minValue;

  const _StepperRow(
      {required this.title, required this.value, required this.minValue});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        children: [
          Expanded(
              child: Text(title,
                  style: const TextStyle(fontWeight: FontWeight.w600))),
          IconButton(
            onPressed: value.value > minValue ? () => value.value-- : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Text('${value.value}'),
          IconButton(
            onPressed: () => value.value++,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      );
    });
  }
}
