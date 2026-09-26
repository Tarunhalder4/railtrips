import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/flight_constants.dart';
import 'package:makeyourtripapp/FlightScreens/two_way_all_flights.dart';
import 'package:makeyourtripapp/Screens/Utills/common_button_widget.dart';
import 'package:makeyourtripapp/Model/ResponseModel/response_model.dart';
import 'package:makeyourtripapp/FlightScreens/traveller_selection_page.dart';
import '../Screens/Utills/UtillsFunction/utills.dart';
import '../Utils/animated_page.dart';
import 'airport_search_page.dart';
import 'flight_search_screen2.dart';
import 'one_way_all_flights.dart';

class OneAndTwoWaySearchPage extends StatelessWidget {
  final int journeyType;
  static String traceId = "";

  OneAndTwoWaySearchPage(this.journeyType, {Key? key, Colors? color})
      : super(key: key);

  final Rx<TravellerAndCabinClass> rxTravellerAndCabinClass =
      TravellerAndCabinClass(
              adult: 1,
              child: 0,
              infant: 0,
              cabinClass: TravellerAndCabinClass.ECONOMY_AND_PREMIUM_ECONOMY)
          .obs;

  final Rx<Airport> rxAirportDep = Airport(
      airportCode: 'DEL',
      airportName: 'Indira Gandhi International Airport',
      cityName: 'Delhi',
      countryName: '')
      .obs;

  final Rx<Airport> rxAirportArr = Airport(
      airportCode: 'BOM',
      airportName: 'Chhatrapati Shivaji International Airport',
      cityName: 'Mumbai',
      countryName: ''
  ).obs;

  @override
  Widget build(BuildContext context) {
    Future<void> pickDateRange() async {
      final DateTime start = CommonButtonWidget.selectedDate.value;
      final DateTime end = CommonButtonWidget.returnDate.value;
      final DateTimeRange initialRange = start.isAfter(end)
          ? DateTimeRange(start: end, end: start)
          : DateTimeRange(start: start, end: end);
      final DateTimeRange? range = await showDateRangePicker(
        context: context,
        initialDateRange: initialRange,
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
      );
      if (range != null) {
        CommonButtonWidget.selectedDate.value = range.start;
        CommonButtonWidget.returnDate.value = range.end;
      }
    }

    return Scaffold(
      backgroundColor: white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(screenWidth(context) * 0.05),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // FROM Section
            Stack(
              children: [

                Column(
                  children: [

                    Obx(()=> InfoRowCard(
                      leftIcon: Icons.flight_takeoff,
                      title1: "From",
                      title2:  "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}",
                      title3: "${rxAirportDep.value.airportName}",
                      onTapLeft: ()async {
                        var value = await Get.to(
                              () => AirportSearchScreen(
                            isDeparture: true,
                            otherAirportDisplayText:
                            rxAirportArr.value.cityName ?? '',
                            initialActiveFieldText:
                            '',
                          ),
                        );
                        final selected = value as Airport;
                        final depKey =
                            "${selected.cityName} ${selected.airportCode}";
                        final arrKey =
                            "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}";
                        if (depKey == arrKey) {
                          Get.snackbar(
                            "Invalid selection",
                            "Departure and arrival cannot be the same.",
                            snackPosition: SnackPosition.TOP,
                            margin: const EdgeInsets.all(12),
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                          return;
                        }
                        rxAirportDep.value = selected;
                        rxAirportDep.refresh();
                      },
                    )),


                    // Container(
                    //   child: FloatingActionButton(
                    //     onPressed: () {
                    //       var listTemp = rxAirportArr.value;
                    //       rxAirportArr.value = rxAirportDep.value;
                    //       rxAirportDep.value = listTemp;
                    //       // Swap functionality can be added here
                    //     },
                    //     mini: true,
                    //     child: Icon(Icons.swap_vert),
                    //   ),
                    // ),

                    Obx(()=> InfoRowCard(
                      leftIcon: Icons.flight_land,
                      title1: "To",
                      title2:  "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}",
                      title3: "${rxAirportArr.value.airportName}",
                      onTapLeft: ()  async {
                        var value = await Get.to(
                              () => AirportSearchScreen(
                            isDeparture: false,
                            otherAirportDisplayText:
                            rxAirportDep.value.cityName ?? '',
                            initialActiveFieldText:
                            '',
                          ),
                        );
                        final selected = value as Airport;
                        final depKey =
                            "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}";
                        final arrKey =
                            "${selected.cityName} ${selected.airportCode}";
                        if (depKey == arrKey) {
                          Get.snackbar(
                            "Invalid selection",
                            "Departure and arrival cannot be the same.",
                            snackPosition: SnackPosition.TOP,
                            margin: const EdgeInsets.all(12),
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                          return;
                        }
                        rxAirportArr.value = selected;
                        rxAirportArr.refresh();
                      },
                    ),),

                    Obx(()=> InfoRowCard(
                      leftIcon: Icons.calendar_today,
                      title2:  "DEPARTURE DATE",
                      title3: "${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}",
                      rightIcon: journeyType == 2 ? Icons.calendar_today : null,
                      title4: journeyType == 2 ? "RETURN DATE" : null,
                      title5: journeyType == 2 ? "${CommonButtonWidget.returnDate.value.day.toString()}/${CommonButtonWidget.returnDate.value.month.toString()}/${CommonButtonWidget.returnDate.value.year.toString()}" : null,
                      onTapLeft: () {
                        if (journeyType == 2) {
                          pickDateRange();
                        } else {
                          CommonButtonWidget.pickDate(context);
                        }
                      },
                    ),),

                    Obx(()=> InfoRowCard(
                      leftIcon: Icons.person,
                      title2:"TRAVELLERS & CLASS" ,
                      title3: "${rxTravellerAndCabinClass.value.adult + rxTravellerAndCabinClass.value.child + rxTravellerAndCabinClass.value.infant} ${rxTravellerAndCabinClass.value.cabinClass}" ,
                      onTapLeft: ()  async {
                        var result = await Get.to(() => TravellerSelectionPage(rxTravellerAndCabinClass: rxTravellerAndCabinClass,));
                        rxTravellerAndCabinClass.value = result;
                      },
                    ),),

                    Container(height: 40,),

                    GradientButton(text: "Search",onPressed: ()  {
                      FlightConstant.one_way = journeyType == 1;
                      checkAndSaveFlightToken();
                      Get.to(() => journeyType == 1
                          ?
                      AnimatedPage(
                          child:  OneWayAllFlights(
                              travellerDetail: TravellerDetail(
                                  arrAirport: rxAirportArr.value,
                                  depAirport: rxAirportDep.value,
                                  dateTime: CommonButtonWidget.selectedDate.value,
                                  travellerAndCabinClass:
                                  rxTravellerAndCabinClass.value,
                                  journeyType: journeyType))
                      )

                          :
                      AnimatedPage(
                          child:  TwoWayAllFlights(
                              travellerDetail: TravellerDetail(
                                  arrAirport: rxAirportArr.value,
                                  depAirport: rxAirportDep.value,
                                  dateTime: CommonButtonWidget.selectedDate.value,
                                  returnDateTime: CommonButtonWidget.returnDate.value,
                                  // Add return date for two-way flights
                                  travellerAndCabinClass:
                                  rxTravellerAndCabinClass.value,
                                  journeyType: journeyType))
                      )
                      );
                    },),

                    // InkWell(
                    //   onTap: () async {
                    //     var value = await Get.to(
                    //       () => AirportSearchScreen(
                    //         isDeparture: true,
                    //         otherAirportDisplayText:
                    //             rxAirportArr.value.cityName ?? '',
                    //         initialActiveFieldText:
                    //             '',
                    //       ),
                    //     );
                    //     final selected = value as Airport;
                    //     final depKey =
                    //         "${selected.cityName} ${selected.airportCode}";
                    //     final arrKey =
                    //         "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}";
                    //     if (depKey == arrKey) {
                    //       Get.snackbar(
                    //         "Invalid selection",
                    //         "Departure and arrival cannot be the same.",
                    //         snackPosition: SnackPosition.TOP,
                    //         margin: const EdgeInsets.all(12),
                    //         backgroundColor: Colors.red,
                    //         colorText: Colors.white,
                    //       );
                    //       return;
                    //     }
                    //     rxAirportDep.value = selected;
                    //     rxAirportDep.refresh();
                    //   },
                    //   child: Obx(() => FlightDetailRow(
                    //         icon: Icons.flight_takeoff,
                    //         title: "FROM",
                    //         city:
                    //             "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}",
                    //         airport: "${rxAirportDep.value.airportName}",
                    //       )),
                    // ),


                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     SizedBox(height: 1.5,width: screenWidth(context)*0.65,
                    //         child: Divider(thickness: 1.5,color: Theme.of(context).primaryColor ,)),
                    //     Container(
                    //       child: FloatingActionButton(
                    //         onPressed: () {
                    //           var listTemp = rxAirportArr.value;
                    //           rxAirportArr.value = rxAirportDep.value;
                    //           rxAirportDep.value = listTemp;
                    //           // Swap functionality can be added here
                    //         },
                    //         mini: true,
                    //         child: Icon(Icons.swap_vert),
                    //       ),
                    //     ),
                    //
                    //   ],
                    // ),

                    // InkWell(
                    //     onTap: ()
                    //     async {
                    //       var value = await Get.to(
                    //         () => AirportSearchScreen(
                    //           isDeparture: false,
                    //           otherAirportDisplayText:
                    //               rxAirportDep.value.cityName ?? '',
                    //           initialActiveFieldText:
                    //               '',
                    //         ),
                    //       );
                    //       final selected = value as Airport;
                    //       final depKey =
                    //           "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}";
                    //       final arrKey =
                    //           "${selected.cityName} ${selected.airportCode}";
                    //       if (depKey == arrKey) {
                    //         Get.snackbar(
                    //           "Invalid selection",
                    //           "Departure and arrival cannot be the same.",
                    //         snackPosition: SnackPosition.TOP,
                    //         margin: const EdgeInsets.all(12),
                    //         backgroundColor: Colors.red,
                    //         colorText: Colors.white,
                    //         );
                    //         return;
                    //       }
                    //       rxAirportArr.value = selected;
                    //       rxAirportArr.refresh();
                    //     },
                    //     child: Obx(() => FlightDetailRow(
                    //         icon: Icons.flight_land,
                    //         title: "TO",
                    //         city:
                    //             "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}",
                    //         airport: "${rxAirportArr.value.airportName}"))),

                  //  Divider(thickness: 1.5,color: Theme.of(context).primaryColor ,),
                  //  SizedBox(height: screenHeight(context)*0.01,),

                  ],
                ),



              ],
            ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //       flex: 1,
            //       child: InkWell(
            //           onTap: () {
            //             if (journeyType == 2) {
            //               pickDateRange();
            //             } else {
            //               CommonButtonWidget.pickDate(context);
            //             }
            //           },
            //           child: Obx(
            //             () =>
            //                 DateRow(
            //               icon: Icons.calendar_today,
            //               title: "DEPARTURE DATE",
            //               date:
            //                   "${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}",
            //               //  extraText: "+ADD RETURN DATE",
            //             ),
            //           )),
            //     ),
            //     if (journeyType == 2)
            //       Expanded(
            //         flex: 1,
            //         child: InkWell(
            //             onTap: () {
            //             pickDateRange();
            //             },
            //             child: Obx(
            //               () => DateRow(
            //                 icon: Icons.calendar_today,
            //                 title: "RETURN DATE",
            //                 date:
            //                     "${CommonButtonWidget.returnDate.value.day.toString()}/${CommonButtonWidget.returnDate.value.month.toString()}/${CommonButtonWidget.returnDate.value.year.toString()}",
            //                 //  extraText: "+ADD RETURN DATE",
            //               ),
            //             )),
            //       ),
            //   ],
            // ),
            //
            // Divider(thickness: 1.5,color: Theme.of(context).primaryColor ,),

            // Travellers and Class Section
            // InkWell(
            //   onTap: () async {
            //     var result = await Get.to(() => TravellerSelectionPage(rxTravellerAndCabinClass: rxTravellerAndCabinClass,));
            //     rxTravellerAndCabinClass.value = result;
            //   },
            //   child: Obx(
            //     () => TravellersRow(
            //       icon: Icons.person,
            //       travellers:
            //           "${rxTravellerAndCabinClass.value.adult + rxTravellerAndCabinClass.value.child + rxTravellerAndCabinClass.value.infant}",
            //       classType: rxTravellerAndCabinClass.value.cabinClass,
            //     ),
            //   ),
            // ),
            //
            // Divider(thickness: 1.5,color: Theme.of(context).primaryColor ,),
            // SizedBox(height: screenHeight(context)*0.04,),

            // CommonButtonWidget.button(
            //   onTap: ()
            //   {
            //     FlightConstant.one_way = journeyType == 1;
            //     checkAndSaveFlightToken();
            //     Get.to(() => journeyType == 1
            //         ?
            //     AnimatedPage(
            //        child:  OneWayAllFlights(
            //             travellerDetail: TravellerDetail(
            //                 arrAirport: rxAirportArr.value,
            //                 depAirport: rxAirportDep.value,
            //                 dateTime: CommonButtonWidget.selectedDate.value,
            //                 travellerAndCabinClass:
            //                 rxTravellerAndCabinClass.value,
            //                 journeyType: journeyType))
            //     )
            //
            //         :
            //     AnimatedPage(
            //       child:  TwoWayAllFlights(
            //           travellerDetail: TravellerDetail(
            //               arrAirport: rxAirportArr.value,
            //               depAirport: rxAirportDep.value,
            //               dateTime: CommonButtonWidget.selectedDate.value,
            //               returnDateTime: CommonButtonWidget.returnDate.value,
            //               // Add return date for two-way flights
            //               travellerAndCabinClass:
            //               rxTravellerAndCabinClass.value,
            //               journeyType: journeyType))
            //     )
            //     );
            //   },
            //   buttonColor: Theme.of(context).primaryColor,
            //   text: "SEARCH",
            // )
          ],
        ),
      ),
    );
  }
}

// class FlightDetailRow extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String city;
//   final String airport;
//
//   FlightDetailRow({
//     required this.icon,
//     required this.title,
//     required this.city,
//     required this.airport,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, color: Theme.of(context).primaryColor),
//         SizedBox(width: 8),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               city,
//               style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
//             ),
//             Text(
//               airport,
//               style: TextStyle(fontSize: 17.sp, color:Theme.of(context).colorScheme.onSurface),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

class DateRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;

  // final String extraText;

  DateRow({
    required this.icon,
    required this.title,
    required this.date,
    // required this.extraText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.blue),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
                ),
                Text(
                  date,
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: screenHeight(context)*0.01,),
      ],
    );
  }
}

// class TravellersRow extends StatelessWidget {
//   final IconData icon;
//   final String travellers;
//   final String classType;
//
//   TravellersRow({
//     required this.icon,
//     required this.travellers,
//     required this.classType,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, color: Colors.blue),
//         SizedBox(width: 8),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "TRAVELLERS & CLASS",
//               style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               "$travellers, $classType",
//               style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

class TravellerDetail {
  Airport depAirport;
  Airport arrAirport;
  DateTime dateTime;
  DateTime? returnDateTime; // Optional return date for two-way flights
  TravellerAndCabinClass travellerAndCabinClass;
  int journeyType;

  TravellerDetail({
    required this.arrAirport,
    required this.depAirport,
    required this.dateTime,
    this.returnDateTime, // Optional return date
    required this.travellerAndCabinClass,
    required this.journeyType,
  });
}
