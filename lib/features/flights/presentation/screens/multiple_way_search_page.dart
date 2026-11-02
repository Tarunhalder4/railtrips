import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/constants/images.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_button_widget.dart';
import 'package:makeyourtripapp/features/flights/presentation/screens/traveller_selection_page.dart';
import '../../data/models/ResponseModel/pnr_details_model.dart';
import 'airport_search_page.dart';

class TravelItem {
  RxString fromAirport;
  RxString toAirport;
  RxString date;

  TravelItem({
    required this.fromAirport,
    required this.toAirport,
    required this.date,
  });

  TravelItem copyWith({
    required RxString fromAirport,
    required RxString toAirport,
    required RxString date,
  }) {
    return TravelItem(
      fromAirport: fromAirport,
      toAirport: toAirport,
      date: date,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fromAirport': fromAirport,
      'toAirport': toAirport,
      'date': date,
    };
  }
}

class MultipleWaySearchPage extends StatelessWidget {
  final int journeyType;
  final List<TravelItem> travelItems = [
    TravelItem(
        fromAirport: "DEL".obs, toAirport: "BOM".obs, date: "31/8/2025".obs),
  ].obs;

  MultipleWaySearchPage({Key? key, Colors? color, required this.journeyType}) : super(key: key);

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
          airportName: "Chhatrapati Shivaji Maharaj International Airport",
          cityName: 'Mumbai',
          countryName: '')
      .obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Flexible(
                fit: FlexFit.loose,
                child: ListView.builder(
                  itemCount: travelItems.length,
                  itemBuilder: (context, index) {
                    CommonButtonWidget commonButtonWidget = CommonButtonWidget();
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: () async {
                            var value = await Get.to(
                              () => AirportSearchScreen(
                                isDeparture: true,
                                otherAirportDisplayText:
                                    travelItems[index].toAirport.value,
                                initialActiveFieldText:
                                    travelItems[index].fromAirport.value,
                              ),
                            );
                            Airport airport = value as Airport;
                            print("tarun ${airport.airportCode}");
                            travelItems[index].fromAirport.value =
                                airport.airportCode ?? "";
                            print("tarun ${travelItems[index].fromAirport}");
                          },
                          child: Obx(() => FlightDetailRow(
                              icon: Icons.flight_takeoff,
                              title: "FROM",
                              city:
                                  " ${travelItems[index].fromAirport}",
                              airport: ""
                              )),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                            onTap: () async {
                              var value = await Get.to(
                                () => AirportSearchScreen(
                                  isDeparture: false,
                                  otherAirportDisplayText:
                                      travelItems[index].fromAirport.value,
                                  initialActiveFieldText:
                                      travelItems[index].toAirport.value,
                                ),
                              );
                              Airport airport = value as Airport;
                              travelItems[index].toAirport.value =
                                  airport.airportCode ?? "";
                            },
                            child: Obx(() => FlightDetailRow(
                                icon: Icons.flight_land,
                                title: "TO",
                                city:
                                    "${travelItems[index].toAirport}",
                                airport: ""
                                ))),
                        SizedBox(
                          width: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(onTap: () async {
                              DateTime dateTime = await commonButtonWidget.nonStaticPickDate(context);
                              String date =
                                  "${dateTime.day.toString()}/${dateTime.month.toString()}/${dateTime.year.toString()}";
                              travelItems[index].date.value = date;
                            }, child: Obx(() {
                              return DateRow(
                                icon: Icons.calendar_today,
                                title: "DEPARTURE DATE",
                                date: travelItems[index].date.value,
                                //  extraText: "+ADD RETURN DATE",
                              );
                            })),
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          onTap: () {
                            travelItems.removeAt(index);
                          },
                          child: Image.asset(
                            flightCancelIcon,
                            height: 24,
                            width: 24,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // Travellers and Class Section
            InkWell(
              onTap: () async {
                var result = await Get.to(() => TravellerSelectionPage(rxTravellerAndCabinClass: rxTravellerAndCabinClass,));
                rxTravellerAndCabinClass.value = result;
              },
              child: Obx(
                () => TravellersRow(
                  icon: Icons.person,
                  travellers:
                      "${rxTravellerAndCabinClass.value.adult + rxTravellerAndCabinClass.value.child + rxTravellerAndCabinClass.value.infant}",
                  classType: rxTravellerAndCabinClass.value.cabinClass,
                ),
              ),
            ),

            Divider(),

            CommonButtonWidget.button(
              onTap: () {
                travelItems.add(TravelItem(
                    fromAirport: "DEL".obs,
                    toAirport: "BOM".obs,
                    date: "31/8/2025".obs));
              },
              buttonColor: green00A,
              text: "+ADD CITY",
            ),

            Divider(),

            CommonButtonWidget.button(
              onTap: () {
                // checkAndSaveFlightToken();
                // Get.to(() => FlightCard(
                //     travellerDetail: TravellerDetail(
                //         arrAirport: rxAirportArr.value,
                //         depAirport: rxAirportDep.value,
                //         dateTime: CommonButtonWidget.selectedDate.value,
                //         travellerAndCabinClass:
                //         rxTravellerAndCabinClass.value,
                //       journeyType: journeyType
                //     )));
              },
              buttonColor: green00A,
              text: "SEARCH",
            )
          ],
        ),
      ),
    );
  }
}

class FlightDetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String city;
  final String airport;

  FlightDetailRow({
    required this.icon,
    required this.title,
    required this.city,
    required this.airport,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              city,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              airport,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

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
    return Row(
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
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                Text(
                  date,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class TravellersRow extends StatelessWidget {
  final IconData icon;
  final String travellers;
  final String classType;

  TravellersRow({
    required this.icon,
    required this.travellers,
    required this.classType,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TRAVELLERS & CLASS",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              "$travellers, $classType",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}
