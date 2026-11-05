import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/constants/flight_constants.dart';
import 'package:makeyourtripapp/features/flights/presentation/widgets/two_way_all_flights.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
import 'package:makeyourtripapp/features/flights/presentation/screens/traveller_selection_page.dart';
import '../../../../core/utils/utills.dart';
import '../../../../core/utils/animated_page.dart';
import '../../data/models/ResponseModel/response_model.dart';
import 'airport_search_page.dart';
import 'flight_search_screen2.dart';
import 'one_way_all_flights.dart';

class OneAndTwoWaySearchPage extends StatelessWidget {
  final int journeyType;
  static String traceId = "";

  OneAndTwoWaySearchPage(this.journeyType, {Key? key, Colors? color}) : super(key: key);

  final Rx<TravellerAndCabinClass> rxTravellerAndCabinClass = TravellerAndCabinClass(adult: 1, child: 0, infant: 0, cabinClass: TravellerAndCabinClass.ECONOMY_AND_PREMIUM_ECONOMY).obs;

  final Rx<Airport> rxAirportDep = Airport(airportCode: 'DEL', airportName: 'Indira Gandhi International Airport', cityName: 'Delhi', countryName: '').obs;

  final Rx<Airport> rxAirportArr = Airport(airportCode: 'BOM', airportName: 'Chhatrapati Shivaji International Airport', cityName: 'Mumbai', countryName: '').obs;

  @override
  Widget build(BuildContext context) {
    Future<void> pickDateRange() async {
      final DateTime today = DateUtils.dateOnly(DateTime.now());

      final DateTime start = CommonButtonWidget.selectedDate.value;
      final DateTime end = CommonButtonWidget.returnDate.value;

      // Past dates ko aaj ki date mein adjust karo
      final DateTime validStart =
      start.isBefore(today) ? today : start;

      final DateTime validEnd =
      end.isBefore(today) ? today : end;

      final DateTimeRange initialRange =
      validStart.isAfter(validEnd)
          ? DateTimeRange(start: validEnd, end: validStart)
          : DateTimeRange(start: validStart, end: validEnd);

      final DateTimeRange? range = await showDateRangePicker(
        context: context,
        initialDateRange: initialRange,
        firstDate: today, // Past dates disabled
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
          children: [
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Column(
                  children: [
                    Obx(() => InfoRowCard(
                          leftIcon: Icons.flight_takeoff,
                          title1: "From",
                          title2: "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}",
                          title3: "${rxAirportDep.value.airportName}",
                          onTapLeft: () async {
                            var value = await Get.to(
                              () => AirportSearchScreen(
                                isDeparture: true,
                                otherAirportDisplayText: rxAirportArr.value.cityName ?? '',
                                initialActiveFieldText: '',
                              ),
                            );
                            final selected = value as Airport;
                            print("tarun ${selected.cityName}1");
                            final depKey = "${selected.cityName} ${selected.airportCode}";
                            final arrKey = "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}";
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
                    Obx(
                      () => InfoRowCard(
                        leftIcon: Icons.flight_land,
                        title1: "To",
                        title2: "${rxAirportArr.value.cityName} ${rxAirportArr.value.airportCode}",
                        title3: "${rxAirportArr.value.airportName}",
                        onTapLeft: () async {
                          var value = await Get.to(
                            () => AirportSearchScreen(
                              isDeparture: false,
                              otherAirportDisplayText: rxAirportDep.value.cityName ?? '',
                              initialActiveFieldText: '',
                            ),
                          );
                          final selected = value as Airport;
                          final depKey = "${rxAirportDep.value.cityName} ${rxAirportDep.value.airportCode}";
                          final arrKey = "${selected.cityName} ${selected.airportCode}";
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
                      ),
                    ),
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
            Obx(
              () => InfoRowCard(
                leftIcon: Icons.calendar_today,
                title2: "DEPARTURE DATE",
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
              ),
            ),
            Obx(
              () => InfoRowCard(
                leftIcon: Icons.person,
                title2: "TRAVELLERS & CLASS",
                title3: "${rxTravellerAndCabinClass.value.adult + rxTravellerAndCabinClass.value.child + rxTravellerAndCabinClass.value.infant} ${rxTravellerAndCabinClass.value.cabinClass}",
                onTapLeft: () async {
                  var result = await Get.to(() => TravellerSelectionPage(
                        rxTravellerAndCabinClass: rxTravellerAndCabinClass,
                      ));
                  rxTravellerAndCabinClass.value = result;
                },
              ),
            ),
            Container(
              height: 40,
            ),
            GradientButton(
              text: "Search",
              onPressed: () {
                FlightConstant.one_way = journeyType == 1;
                checkAndSaveFlightToken();
                Get.to(() => journeyType == 1
                    ? AnimatedPage(child: OneWayAllFlights(travellerDetail: TravellerDetail(arrAirport: rxAirportArr.value, depAirport: rxAirportDep.value, dateTime: CommonButtonWidget.selectedDate.value, travellerAndCabinClass: rxTravellerAndCabinClass.value, journeyType: journeyType)))
                    : AnimatedPage(
                        child: TwoWayAllFlights(
                            travellerDetail: TravellerDetail(
                                arrAirport: rxAirportArr.value,
                                depAirport: rxAirportDep.value,
                                dateTime: CommonButtonWidget.selectedDate.value,
                                returnDateTime: CommonButtonWidget.returnDate.value,
                                // Add return date for two-way flights
                                travellerAndCabinClass: rxTravellerAndCabinClass.value,
                                journeyType: journeyType))));
              },
            ),
          ],
        ),
      ),
    );
  }

  void swapStations() {
    final temp = rxAirportDep.value;

    rxAirportDep.value = rxAirportArr.value;
    rxAirportArr.value = temp;
  }
}

class DateRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;

  DateRow({
    required this.icon,
    required this.title,
    required this.date,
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
        SizedBox(
          height: screenHeight(context) * 0.01,
        ),
      ],
    );
  }
}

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
