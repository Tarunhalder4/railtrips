import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/BusScreens/show_bus_list.dart';
import 'package:makeyourtripapp/BusScreens/bus_depot_search_screen.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/bus_api.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
import 'package:makeyourtripapp/Screens/Utills/common_button_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:intl/intl.dart';
import '../FlightScreens/flight_search_screen2.dart';
import '../Model/BusModel/bus_city.dart';
import '../Utils/shared_pref.dart';

class BusSearchScreen extends StatefulWidget {
  BusSearchScreen({Key? key}) : super(key: key);

  @override
  State<BusSearchScreen> createState() => _BusSearchScreenState();
}

class _BusSearchScreenState extends State<BusSearchScreen> {
  int selectedIndex = 0;
  DateTime selectedDate = DateTime.now().add(Duration(days: 2));

  static final String _SELECT_BUS_ORIGIN_CITY = "select_origin_city";
  static final String _SELECT_BUS_DESTINATION_CITY = "select_destination_city";

  // Selected cities
  Rx<BusCity?> selectedOriginCity =
  // Rx<BusCity?>(BusCity(id: 27114, cityId: 7226, cityName: "Gwalior"));
  Rx<BusCity?>(BusCity(id: 27553, cityId: 7485, cityName: "Hyderabad"));
  Rx<BusCity?> selectedDestinationCity =
  // Rx<BusCity?>(BusCity(id: 25385, cityId: 230, cityName: "Delhi"));
  Rx<BusCity?>(BusCity(id: 22939, cityId: 6395, cityName: "Bangalore"));

  String get formattedDate => DateFormat('dd MMM').format(selectedDate);

  String get formattedDay => DateFormat('EEEE').format(selectedDate);

  String get dayStatus {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected =
    DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

    if (selected.isAtSameMomentAs(today)) {
      return "Today, $formattedDay";
    } else if (selected.isAtSameMomentAs(today.add(Duration(days: 1)))) {
      return "Tomorrow, $formattedDay";
    } else {
      return "$formattedDay";
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }


  Future<void> loadCity() async {
    final originCity =
    await SharedPref.getBusCity(_SELECT_BUS_ORIGIN_CITY);

    final destinationCity =
    await SharedPref.getBusCity(_SELECT_BUS_DESTINATION_CITY);

    if (originCity != null) {
      selectedOriginCity.value = originCity;
    }

    if (destinationCity != null) {
      selectedDestinationCity.value = destinationCity;
    }
  }

  @override
  Widget build(BuildContext context) {
    loadCity();
    return Scaffold(
      backgroundColor: white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Stack(
              alignment: Alignment.centerRight,
              children: [
                Column(
                  children: [
                    Obx(()=> InfoRowCard(title1: "From", onTapLeft: ()async {
                      BusCity? value = await Get.to(
                              () => BusDepotSearchScreen(isDeparture: true));

                      if (value != null && value.cityId > 0) {
                        if (selectedDestinationCity.value?.cityId == value.cityId) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Error: Source and Destination Station must not be same'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          selectedOriginCity.value = value;
                          await SharedPref.saveBusCity(value,_SELECT_BUS_ORIGIN_CITY);
                        }
                      }


                      // if (value != null) {
                      //   selectedOriginCity.value = value as BusCity;
                      //   await SharedPref.saveBusCity(value,_SELECT_BUS_ORIGIN_CITY);
                      // }

                    }, title2 : selectedOriginCity.value?.cityName ?? "Select City", leftIcon: Icons.pin_drop_outlined,),),


                    Obx(()=>  InfoRowCard(title1: "To",onTapLeft :() async {
                      BusCity? value = await Get.to(
                              () => BusDepotSearchScreen(isDeparture: false));

                      if (value != null && value.cityId > 0) {
                        if (selectedOriginCity.value?.cityId == value.cityId) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Error: Source and Destination Station must not be same'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          selectedDestinationCity.value = value;
                          await SharedPref.saveBusCity(value,_SELECT_BUS_DESTINATION_CITY);
                        }
                      }

                      // if (value != null) {
                      //   selectedDestinationCity.value = value as BusCity;
                      //   await SharedPref.saveBusCity(value,_SELECT_BUS_DESTINATION_CITY);
                      // }


                    }, leftIcon: Icons.pin_drop_outlined,title2: selectedDestinationCity.value?.cityName ?? "Select City",),),
                  ],
                ),
                Positioned(
                  right: 20,
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 4,
                    child: IconButton(
                      onPressed: swapStations,
                      icon: const Icon(
                        Icons.swap_vert,
                        color: Colors.blue,
                      ),
                      tooltip: "Swap stations",
                    ),
                  ),
                ),
              ],
            ),

            InfoRowCard(title1: "DATE",title2:formattedDate, title3 : dayStatus, leftIcon: Icons.calendar_month,onTapLeft: () => _selectDate(context),),

            SizedBox(height: 40),
            GradientButton(onPressed: () {
              if (selectedOriginCity.value == null ||
                  selectedDestinationCity.value == null) {
                Get.snackbar(
                  'Error',
                  'Please select both origin and destination cities',
                  backgroundColor: redCA0,
                  colorText: Colors.white,
                );
                return;
              }

              Get.to(() => ShowBusList(
                agentId: SharedPref.agentId,
                journeyDate: selectedDate.toIso8601String().split('T')[0],
                // Format: YYYY-MM-DD
                originCityId: selectedOriginCity.value!.cityId.toString(),
                destinationCityId:
                selectedDestinationCity.value!.cityId.toString(),
                originName: selectedOriginCity.value!.cityName,
                destinationName: selectedDestinationCity.value!.cityName,
              ));
            },text: "SEARCH",),


            // Expanded(
            //   child: SingleChildScrollView(
            //     child:
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //          SizedBox(height: 40),
            //         // Container(
            //         //   height: screenHeight(context) * 0.2,
            //         //   width: screenWidth(context),
            //         //   decoration: BoxDecoration(
            //         //     image: DecorationImage(
            //         //       image: AssetImage(busImage),
            //         //       fit: BoxFit.fill,
            //         //     ),
            //         //   ),
            //         // ),
            //         // SizedBox(height: 40),
            //
            //
            //         // // FROM Section
            //         // Padding(
            //         //   padding: EdgeInsets.symmetric(horizontal: 24),
            //         //   child: InkWell(
            //         //     onTap: () async {
            //         //       var value = await Get.to(
            //         //               () => BusDepotSearchScreen(isDeparture: true));
            //         //       if (value != null) {
            //         //         selectedOriginCity.value = value as BusCity;
            //         //       }
            //         //     },
            //         //     child: Obx(() => Container(
            //         //       width: screenWidth(context),
            //         //       decoration: BoxDecoration(
            //         //         borderRadius: BorderRadius.circular(5),
            //         //         color: grey9B9.withOpacity(0.15),
            //         //         border: Border.all(color: greyE2E, width: 1),
            //         //       ),
            //         //       child: Padding(
            //         //         padding: EdgeInsets.symmetric(
            //         //             horizontal: 15, vertical: 10),
            //         //         child: Row(
            //         //           children: [
            //         //             SvgPicture.asset(trainAndBusFromToIcon),
            //         //             SizedBox(width: 15),
            //         //             Column(
            //         //               crossAxisAlignment:
            //         //               CrossAxisAlignment.start,
            //         //               children: [
            //         //                 CommonTextWidget.PoppinsMedium(
            //         //                   text: "FROM",
            //         //                   color: grey888,
            //         //                   fontSize: 14,
            //         //                 ),
            //         //                 Row(
            //         //                   mainAxisSize: MainAxisSize.min,
            //         //                   children: [
            //         //                     CommonTextWidget.PoppinsSemiBold(
            //         //                       text: selectedOriginCity
            //         //                           .value?.cityName ??
            //         //                           "Select City",
            //         //                       color: black2E2,
            //         //                       fontSize: 16,
            //         //                     ),
            //         //                   ],
            //         //                 ),
            //         //               ],
            //         //             ),
            //         //           ],
            //         //         ),
            //         //       ),
            //         //     )),
            //         //   ),
            //         // ),
            //
            //         // SizedBox(height: 15),
            //         // TO Section
            //         // Padding(
            //         //   padding: EdgeInsets.symmetric(horizontal: 24),
            //         //   child: InkWell(
            //         //     onTap: () async {
            //         //       var value = await Get.to(
            //         //               () => BusDepotSearchScreen(isDeparture: false));
            //         //       if (value != null) {
            //         //         selectedDestinationCity.value = value as BusCity;
            //         //       }
            //         //     },
            //         //     child: Obx(() => Container(
            //         //       width: screenWidth(context),
            //         //       decoration: BoxDecoration(
            //         //         borderRadius: BorderRadius.circular(5),
            //         //         color: grey9B9.withOpacity(0.15),
            //         //         border: Border.all(color: greyE2E, width: 1),
            //         //       ),
            //         //       child: Padding(
            //         //         padding: EdgeInsets.symmetric(
            //         //             horizontal: 15, vertical: 10),
            //         //         child: Row(
            //         //           children: [
            //         //             SvgPicture.asset(trainAndBusFromToIcon),
            //         //             SizedBox(width: 15),
            //         //             Column(
            //         //               crossAxisAlignment:
            //         //               CrossAxisAlignment.start,
            //         //               children: [
            //         //                 CommonTextWidget.PoppinsMedium(
            //         //                   text: "TO",
            //         //                   color: grey888,
            //         //                   fontSize: 14,
            //         //                 ),
            //         //                 Row(
            //         //                   mainAxisSize: MainAxisSize.min,
            //         //                   children: [
            //         //                     CommonTextWidget.PoppinsSemiBold(
            //         //                       text: selectedDestinationCity
            //         //                           .value?.cityName ??
            //         //                           "Select City",
            //         //                       color: black2E2,
            //         //                       fontSize: 16,
            //         //                     ),
            //         //                   ],
            //         //                 ),
            //         //               ],
            //         //             ),
            //         //           ],
            //         //         ),
            //         //       ),
            //         //     )),
            //         //   ),
            //         // ),
            //         // SizedBox(height: 20),
            //
            //         // Padding(
            //         //   padding: EdgeInsets.symmetric(horizontal: 24),
            //         //   child: InkWell(
            //         //     onTap: () => _selectDate(context),
            //         //     child: Container(
            //         //       width: screenWidth(context),
            //         //       decoration: BoxDecoration(
            //         //         borderRadius: BorderRadius.circular(5),
            //         //         color: grey9B9.withOpacity(0.15),
            //         //         border: Border.all(color: greyE2E, width: 1),
            //         //       ),
            //         //       child: Padding(
            //         //         padding: EdgeInsets.symmetric(
            //         //             horizontal: 14, vertical: 10),
            //         //         child: Row(
            //         //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         //           children: [
            //         //             Expanded(
            //         //               child: Row(
            //         //                 children: [
            //         //                   SvgPicture.asset(calendarPlus),
            //         //                   SizedBox(width: 10),
            //         //                   Column(
            //         //                     crossAxisAlignment:
            //         //                     CrossAxisAlignment.start,
            //         //                     children: [
            //         //                       CommonTextWidget.PoppinsMedium(
            //         //                         text: "DATE",
            //         //                         color: grey888,
            //         //                         fontSize: 14,
            //         //                       ),
            //         //                       CommonTextWidget.PoppinsSemiBold(
            //         //                         text: formattedDate,
            //         //                         color: black2E2,
            //         //                         fontSize: 14,
            //         //                       ),
            //         //                       CommonTextWidget.PoppinsRegular(
            //         //                         text: dayStatus,
            //         //                         color: black2E2,
            //         //                         fontSize: 12,
            //         //                       ),
            //         //                     ],
            //         //                   ),
            //         //                 ],
            //         //               ),
            //         //             ),
            //         //             Icon(
            //         //               Icons.arrow_forward_ios,
            //         //               color: grey888,
            //         //               size: 16,
            //         //             ),
            //         //           ],
            //         //         ),
            //         //       ),
            //         //     ),
            //         //   ),
            //         // ),
            //         // SizedBox(height: 18),
            //
            //         // Padding(
            //         //   padding: EdgeInsets.symmetric(horizontal: 24),
            //         //   child: CommonButtonWidget.button(
            //         //     text: "SEARCH",
            //         //     buttonColor: redCA0,
            //         //     onTap: ()
            //         //     {
            //         //       if (selectedOriginCity.value == null ||
            //         //           selectedDestinationCity.value == null) {
            //         //         Get.snackbar(
            //         //           'Error',
            //         //           'Please select both origin and destination cities',
            //         //           backgroundColor: redCA0,
            //         //           colorText: Colors.white,
            //         //         );
            //         //         return;
            //         //       }
            //         //
            //         //       Get.to(() => ShowBusList(
            //         //         agentId: SharedPref.agentId,
            //         //         journeyDate: selectedDate.toIso8601String().split('T')[0],
            //         //         // Format: YYYY-MM-DD
            //         //         originCityId: selectedOriginCity.value!.cityId.toString(),
            //         //         destinationCityId:
            //         //         selectedDestinationCity.value!.cityId.toString(),
            //         //         originName: selectedOriginCity.value!.cityName,
            //         //         destinationName: selectedDestinationCity.value!.cityName,
            //         //       ));
            //         //     },
            //         //   ),
            //         // ),
            //         // SizedBox(height: 40),
            //       ],
            //     ),
            //   ),
            // ),

          ],
        ),
      ),
    );
  }

  void swapStations() {
    final temp = selectedOriginCity.value;

    selectedOriginCity.value = selectedDestinationCity.value;
    selectedDestinationCity.value = temp;
  }


}
