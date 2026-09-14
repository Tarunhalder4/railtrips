import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Model/ResponseModel/response_model.dart';
import '../Screens/Utills/UtillsFunction/utills.dart';

class OneWayFlightDetail extends StatelessWidget {
  final List<ResultModel> flights;
  var showDeparture = true.obs;
  var selectedDeparturePos = 0.obs;
  var selectedReturnPos = 0.obs;

  OneWayFlightDetail(
      {super.key,
        required this.flights,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: Colors.green[50],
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
                          ? flights[0]
                          .segments[0]
                          .origin
                          .airport
                          .cityName ??
                          ""
                          : flights[0]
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
                            ? flights[0]
                            .segments[flights[0]
                            .segments
                            .length -
                            1]
                            .destination
                            .airport
                            .cityName ??
                            ""
                            :  flights[0]
                            .segments[ flights[0]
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
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Obx(
                              () => ListView.separated(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: showDeparture.value
                                ? flights[0].segments.length
                                : flights[0].segments.length,
                            itemBuilder: (context, index) {
                              return showFlightDetail(
                                  context,
                                  showDeparture.value
                                      ? flights[0].segments[index]
                                      : flights[0].segments[index]);
                            },
                            separatorBuilder: (context, index) =>
                                showGroundDuration(context, showDeparture.value
                                    ? flights[0].segments[index+1].groundTime
                                    : flights[0].segments[index+1].groundTime,
                                    showDeparture.value
                                        ? flights[0].segments[index].destination.airport.cityName ??""
                                        : flights[0].segments[index].destination.airport.cityName ??""),
                          )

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

  Widget showFlightDetail(BuildContext context, SegmentModel segment) {
    return SizedBox(
      width: Get.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
        children: [
          Row(
            children: [
              Image.asset("assets/images/AirlineLogo/${findMatchingFile(segment.airline.airlineCode ?? '', getList()) ?? "9H.gif"}",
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
          Image.asset("assets/images/FlightLogo/waiting.png",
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
      height: 30,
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
