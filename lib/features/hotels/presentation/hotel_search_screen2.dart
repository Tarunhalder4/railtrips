import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/utils/utills.dart';
import '../../../app/theme/colors.dart';
import '../../flights/presentation/screens/flight_search_screen2.dart';
import '../data/models/ResponseModel/hotel_suggestion.dart';
import 'hotel_search_city_screen.dart';
import 'hotel_search_result.dart';

class HotelSearchController extends GetxController {
  final RxString city = 'Delhi NRC'.obs;
  final RxString cityCode = '418069'.obs;
  static String searchHotelCode = "";
  final Rx<DateTime> checkIn = DateTime.now().add(const Duration(days: 2)).obs;
  final Rx<DateTime> checkOut = DateTime.now().add(const Duration(days: 4)).obs;
  final RxInt rooms = 1.obs;
  final RxInt adults = 2.obs;
  final RxInt children = 0.obs;

  int get nights => checkOut.value.difference(checkIn.value).inDays;

  void updateDates(DateTime newCheckIn, DateTime newCheckOut) {
    checkIn.value = newCheckIn;
    checkOut.value = newCheckOut.isAfter(newCheckIn)
        ? newCheckOut
        : newCheckIn.add(const Duration(days: 1));
  }

  void updateCity(Data cityModel) {
    city.value = cityModel.type == "city"
        ? cityModel.cityName ?? ""
        : cityModel.hotelName ?? "";
    cityCode.value = cityModel.cityCode ?? "";
  }
}

class HotelSearchScreen extends GetView<HotelSearchController> {
  const HotelSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HotelSearchController>(
      init: HotelSearchController(),
      builder: (_) {
        return Scaffold(
          backgroundColor: white,
         // appBar: AppBar(title: const Text('Search Hotelsfsdfsdfgsdf')),
          body: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: screenWidth(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Hotel Image
                      // ClipRRect(
                      //   borderRadius: BorderRadius.circular(12),
                      //   child: Image.asset(
                      //     hotelJaipur,
                      //     height: screenHeight(context)*0.3,
                      //     width: double.infinity,
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),


                      Obx(() => InfoRowCard(title1: controller.city.value.isEmpty
                          ? 'City'
                          : controller.city.value, leftIcon: Icons.search,title2: "India",onTapLeft:  () async {
                        var result = await Get.to(() => const HotelSearchCityScreen());
                        if (result != null && result is Data) {
                          controller.updateCity(result);
                          if(result.type == "hotel") {
                            HotelSearchController.searchHotelCode = result.hotelCode ?? "";
                          }else{
                            HotelSearchController.searchHotelCode = "";
                          }
                        }
                      }),),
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

                      //  SizedBox(height: screenHeight(context)*0.03),
                      // _LocationField(controller: controller),
                      // SizedBox(height: screenHeight(context)*0.03),
                      // _DateRangeCard(controller: controller),
                      // SizedBox(height: screenHeight(context)*0.03),
                      // _GuestCard(controller: controller),
                      // SizedBox(height: screenHeight(context)*0.1),
                      //
                      // Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: screenWidth(context)*0.1),
                      //   child: ElevatedButton(
                      //     onPressed: () {
                      //       // Validate inputs
                      //       if (controller.cityCode.value.isEmpty) {
                      //         Get.snackbar(
                      //           'Error',
                      //           'Please select a destination city',
                      //           backgroundColor: Colors.red,
                      //           colorText: Colors.white,
                      //         );
                      //         return;
                      //       }
                      //
                      //       // Format dates as YYYY-MM-DD
                      //       String formatDate(DateTime date) {
                      //         return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                      //       }
                      //
                      //       // Navigate to search results
                      //       Get.to(() => HotelSearchResult(
                      //         cityCode: controller.cityCode.value,
                      //         checkIn: formatDate(controller.checkIn.value),
                      //         checkOut: formatDate(controller.checkOut.value),
                      //         rooms: controller.rooms.value,
                      //         adults: controller.adults.value,
                      //         children: controller.children.value,
                      //       ));
                      //     },
                      //     style: ElevatedButton.styleFrom(
                      //       padding: const EdgeInsets.symmetric(vertical: 16),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //     ),
                      //     child: const Text('SEARCH'),
                      //   ),
                      // ),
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

// class _LocationField extends StatelessWidget {
//   final HotelSearchController controller;
//
//   const _LocationField({required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return InkWell(
//         onTap: () async {
//           var result = await Get.to(() => const HotelSearchCityScreen());
//           if (result != null && result is Data) {
//             controller.updateCity(result);
//             if(result.type == "hotel") {
//               HotelSearchController.searchHotelCode = result.hotelCode ?? "";
//             }else{
//               HotelSearchController.searchHotelCode = "";
//             }
//           }
//         },
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: Colors.black12),
//           ),
//           child: Row(
//             children: [
//               const Icon(Icons.search),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       controller.city.value.isEmpty
//                           ? 'City'
//                           : controller.city.value,
//                       style: TextStyle(
//                         fontWeight: controller.city.value.isEmpty
//                             ? FontWeight.normal
//                             : FontWeight.w600,
//                         fontSize: controller.city.value.isEmpty ? 14 : 16,
//                         color: controller.city.value.isEmpty
//                             ? Colors.grey
//                             : Colors.black,
//                       ),
//                     ),
//                     if (controller.city.value.isNotEmpty)
//                       Text(
//                         'India',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }

// class _DateRangeCard extends StatelessWidget {
//   final HotelSearchController controller;
//
//   const _DateRangeCard({required this.controller});
//
//   Future<void> _pickDates(BuildContext context) async {
//     final DateTime now = DateTime.now();
//     final DateTimeRange? range = await showDateRangePicker(
//       context: context,
//       firstDate: DateTime(now.year, now.month, now.day),
//       lastDate: DateTime(now.year + 2),
//       initialDateRange: DateTimeRange(
//         start: controller.checkIn.value,
//         end: controller.checkOut.value,
//       ),
//     );
//     if (range != null) {
//       controller.updateDates(range.start, range.end);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final DateTime inDate = controller.checkIn.value;
//       final DateTime outDate = controller.checkOut.value;
//       return InkWell(
//         onTap: () => _pickDates(context),
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: Colors.black12),
//           ),
//           child: Row(
//             children: [
//               const Icon(Icons.calendar_today_outlined),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       _formatDate(inDate),
//                       style: const TextStyle(fontWeight: FontWeight.w600),
//                     ),
//                     Text('${controller.nights} NIGHTS',
//                         style: const TextStyle(color: Colors.black54)),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 _formatDate(outDate),
//                 style: const TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
//
//   String _dowShort(int weekday) {
//     const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//     return days[(weekday + 5) % 7];
//   }
//
//   String _monthShort(int month) {
//     const months = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec'
//     ];
//     return months[month - 1];
//   }
//
//   String _formatDate(DateTime d) {
//     return '${d.day} ${_monthShort(d.month)} \'${d.year % 100}, ${_dowShort(d.weekday)}';
//   }
// }

// class _GuestCard extends StatelessWidget {
//   final HotelSearchController controller;
//
//   const _GuestCard({required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return InkWell(
//         onTap: () async {
//           await showModalBottomSheet(
//             context: context,
//             builder: (_) => _GuestPicker(controller: controller),
//           );
//         },
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: Colors.black12),
//           ),
//           child: Row(
//             children: [
//               const Icon(Icons.person_outline),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Text(
//                   '${controller.rooms.value} Room, ${controller.adults.value} Adults & ${controller.children.value} Children',
//                   style: const TextStyle(fontWeight: FontWeight.w600),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }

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
