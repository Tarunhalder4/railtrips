import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/constants/images.dart';
import '../../../../app/theme/colors.dart';
import '../../data/models/ResponseModel/response_model.dart';
import '../widgets/flight_carry_bag.dart';
import 'FlightDetail/two_way_flight_details_page.dart';
import 'traveller_selection_page.dart';
import '../../../../core/utils/utills.dart';
import '../../../../core/widgets/utils/common_button_widget.dart';

class RoundedFlightDetail extends StatelessWidget {
  final List<ResultModel> departureFlight;
  final List<ResultModel> returnFlight;
  final TravellerAndCabinClass travellerAndCabinClass;
  var showDeparture = true.obs;
  var selectedDeparturePos = 0.obs;
  var selectedReturnPos = 0.obs;

  RoundedFlightDetail(
      {super.key,
      required this.departureFlight,
      required this.returnFlight,
      required this.travellerAndCabinClass});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 8,
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom,
          ),
          child: Column(
            children: [
              SizedBox(height: 10),
              Container(
                height: 3,
                width: 50,
                color: CupertinoColors.inactiveGray,
              ),
      
              //////////// cancel and title ////////////
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    color: Colors.grey,
                    icon: Icon(Icons.cancel_outlined),
                  ),
                  Text(
                    "Flight detail & Fare options",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
      
              //////////// departure and return button ////////////
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Obx(() => SizedBox(
                        width: (Get.width/3),
                        child: OutlinedButton(
                          onPressed: () {
                            showDeparture.value = true;
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: showDeparture.value
                                ? CupertinoColors.activeBlue
                                : Colors.transparent,
                            foregroundColor: showDeparture.value
                                ? Colors.white
                                : CupertinoColors.activeBlue,
                            side: BorderSide(
                                color: CupertinoColors.activeBlue, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text("Departure"),
                        ),
                      )),
                  Obx(() => SizedBox(
                        width: (Get.width/3) ,
                        child: OutlinedButton(
                          onPressed: () {
                            showDeparture.value = false;
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: showDeparture.value
                                ? Colors.transparent
                                : CupertinoColors.activeBlue,
                            foregroundColor: showDeparture.value
                                ? CupertinoColors.activeBlue
                                : Colors.white,
                            side: BorderSide(
                                color: CupertinoColors.activeBlue, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text("Return"),
                        ),
                      )),
                ],
              ),
              SizedBox(height: 10),
      
              Expanded(
                child: Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      ///////////// Header /////////////
                      Container(
                        width: Get.width,
                        decoration: BoxDecoration(
                          color: CupertinoColors.activeBlue,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18)),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Obx(
                                () => Text(
                                  showDeparture.value
                                      ? departureFlight[0]
                                              .segments[0]
                                              .origin
                                              .airport
                                              .cityName ??
                                          ""
                                      : returnFlight[0]
                                              .segments[0]
                                              .origin
                                              .airport
                                              .cityName ??
                                          "",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(width: 5),
                              Text("->",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(width: 5),
                              Obx(
                                () => Text(
                                    showDeparture.value
                                        ? departureFlight[0]
                                                .segments[departureFlight[0]
                                                        .segments
                                                        .length -
                                                    1]
                                                .destination
                                                .airport
                                                .cityName ??
                                            ""
                                        : returnFlight[0]
                                                .segments[returnFlight[0]
                                                        .segments
                                                        .length -
                                                    1]
                                                .destination
                                                .airport
                                                .cityName ??
                                            "",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              )
                            ],
                          ),
                        ),
                      ),
      
                      Expanded(
                        child: Stack(
                          children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 85.0),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Obx(
                                            () => ListView.separated(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          itemCount: showDeparture.value
                                              ? departureFlight[0].segments.length
                                              : returnFlight[0].segments.length,
                                          itemBuilder: (context, index) {
                                            return showFlightDetail(
                                                context,
                                                showDeparture.value
                                                    ? departureFlight[0].segments[index]
                                                    : returnFlight[0].segments[index]);
                                          },
                                          separatorBuilder: (context, index) =>
                                              showGroundDuration(context, showDeparture.value
                                                  ? departureFlight[0].segments[index+1].groundTime
                                                  : returnFlight[0].segments[index+1].groundTime,
                                                  showDeparture.value
                                                      ? departureFlight[0].segments[index].destination.airport.cityName ??""
                                                      : returnFlight[0].segments[index].destination.airport.cityName ??""),
                                        )
      
                                    ),
                                  ),
                                  showDifferentPrice(),
                                ],
      
                              ),
                            ),
                          ),
      
                          Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: showTotalPrice(context))
      
                        ],
                      ),
                    ),
      
                  ],
                ),
              ),
              ),
            ],
          )),
    );
  }

  Widget showDifferentPrice() {
    return Obx(() => ListView.separated(
      physics: NeverScrollableScrollPhysics(),

      shrinkWrap: true,
      separatorBuilder: (context, index) => Divider(
        color: Colors.grey,
        thickness: 1,
        indent: 16,
        endIndent: 16,
      ),
      itemCount: showDeparture.value
          ? departureFlight.length
          : returnFlight.length,
      itemBuilder: (context, index1) {
        return SizedBox(
          width: Get.width,
          child: InkWell(
              onTap: () {
                if (showDeparture.value) {
                  selectedDeparturePos.value = index1;
                } else {
                  selectedReturnPos.value = index1;
                }
              },
              child: Obx(
                () => SelectableFlightCarryBag(
                  resultModel: showDeparture.value
                      ? departureFlight
                      : returnFlight,
                  index: index1,
                  selected: showDeparture.value
                      ? selectedDeparturePos.value == index1
                      : selectedReturnPos.value == index1,
                  travellerAndCabinClass: travellerAndCabinClass,
                ),
              )),
        );
      },
    ));
  }

  Widget showTotalPrice(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      color: Colors.grey.shade200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Text(
                "Total price ₹ ${departureFlight[selectedDeparturePos.value].fare.publishedFare + returnFlight[selectedReturnPos.value].fare.publishedFare}",
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          CommonButtonWidget.simpleButton(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TwoWayFlightDetailsPage(
                        departureResultModel:
                            departureFlight[selectedDeparturePos.value],
                        returnResultModel:
                            returnFlight[selectedReturnPos.value],
                        travellerAndCabinClass: travellerAndCabinClass)),
              );
            },
            buttonColor: blue1F9,
            text: "Book Now",
          )
        ],
      ),
    );
  }

  Widget showFlightDetail(BuildContext context, SegmentModel segment) {
    return SizedBox(
      width: Get.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
        children: [
          Row(
            children: [
              Image.asset("assets/image/flight/AirlineLogo/${findMatchingFile(segment.airline.airlineCode ?? '', getList()) ?? "9H.gif"}",
                  height: 25, width: 25),
              SizedBox(width: 10),
              Text("${segment.airline.airlineName} | ",
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
              Text("${segment.airline.airlineCode} ${segment.airline.flightNumber}",
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(
            width: Get.width,
            child: Divider(
              thickness: 1, // line thickness
              color: Colors.grey, // line color
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: showFlightTimeAndAirport(
                    context,
                    getDataTimeSeparated(segment.origin.depTime ?? "")?[1] ?? "",
                    formatDate(
                        getDataTimeSeparated(segment.origin.depTime ?? "")?[0] ??
                            ""),
                    segment.origin.airport.cityName ?? "",
                    segment.origin.airport.airportName ?? "",
                    true),
              ),
              SizedBox(
                width: 5,
              ),
              showDuration(formatChangeHrsAndMin(segment.duration)),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: showFlightTimeAndAirport(
                    context,
                    getDataTimeSeparated(segment.destination.arrTime ?? "")?[1] ??
                        "",
                    formatDate(
                        getDataTimeSeparated(segment.destination.arrTime)?[0] ??
                            ""),
                    segment.destination.airport.cityName ?? "",
                    segment.destination.airport.airportName ?? "",
                    false),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget showGroundDuration(BuildContext context, int duration, String cityName) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image.asset(flightWaitingIcon,
              height: 25, width: 25),
          SizedBox(width: 10),
          Column(
            children: [
              Text("Change of Planes",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.orange, fontSize: 10)),
              Text("${formatChangeHrsAndMin(duration)} Layout at $cityName",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }

  Widget showFlightTimeAndAirport(
    BuildContext context,
    String time,
    String date,
    String cityName,
    String airportName,
    bool departure,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          crossAxisAlignment:
              departure ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(time,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            Text(date, style: Theme.of(context).textTheme.titleMedium),
            Text(cityName, 
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
                maxLines: 1),
            SizedBox(
              width: constraints.maxWidth,
              child: Text(
                airportName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: departure ? TextAlign.start : TextAlign.end,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget showDuration(String duration) {
    return SizedBox(
      height: 35,
      width: 50,
      child: Column(
        children: [
          Text(
            duration,
            style: TextStyle(
                color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 10),
          ),
          Divider(
            thickness: 2, // line thickness
            color: Colors.grey, // line color
          ),
        ],
      ),
    );
  }
}
