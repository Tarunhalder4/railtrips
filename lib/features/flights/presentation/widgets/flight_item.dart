import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/constants/flight_constants.dart';
import '../../../../core/constants/images.dart';
import '../../data/models/ResponseModel/response_model.dart';
import 'flight_carry_bag.dart';
import 'flight_helper.dart';
import 'one_way_flight_detail.dart';
import '../screens/traveller_selection_page.dart';
import '../../../../core/utils/utills.dart';

class FlightItem extends StatelessWidget {
  final RxBool seeMore = false.obs;
  final RxBool flightDetailMore = false.obs;
  final List<ResultModel> data;
  bool selected = true;
  final TravellerAndCabinClass travellerAndCabinClass;
  final CallBack callBack;
  bool oneWay = true;

  FlightItem(
      {super.key,
      required this.data,
      required this.travellerAndCabinClass,
      required this.selected,
      required this.callBack,
      required this.oneWay
      });

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              callBack();
              if(oneWay){
                if (seeMore.value) {
                  seeMore.value = false;
                  flightDetailMore.value = false;
                } else {
                  seeMore.value = true;
                  flightDetailMore.value = true;
                }
              }

            },
            child: Container(
                width: screenWidth(context),
                height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  color: Colors.white,
                  border: selected
                      ? Border.all(
                          color: Colors.blue, // Border color
                          width: 2.0, // Border stroke width
                        )
                      : Border.all(
                          color: Colors.white, // Border color
                          width: 0, // Border stroke width
                        ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Container(
                  child: Column(
                    children: [
                      // Airline and On-Time Info
                      Container(
                        // color: Colors.blue, // Set the color here
                        padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 35,
                                      // Set the desired width
                                      height: 35,
                                      // Set the desired height
                                      child: Image.asset(
                                        'assets/image/flight/AirlineLogo/${findMatchingFile(data[0].segments[0].airline.airlineCode ?? '', getList()) ?? "9H.gif"}',
                                        fit: BoxFit
                                            .contain, // Adjust the fit
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      data[0]
                                          .segments[0]
                                          .airline
                                          .airlineName ??
                                          '',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 8),
                                    if (data[0].isRefundable ?? false)
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: Image.asset(refundableIcon),
                                      ),
                                  ],
                                ),

                                if(oneWay)
                                  SizedBox(width: 90,height: 35,
                                      child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                          ),
                                          onPressed: () {
                                        if(oneWay){
                                          if (flightDetailMore.value) {
                                            flightDetailMore.value = false;
                                            seeMore.value = false;
                                          } else {
                                            flightDetailMore.value = true;
                                            seeMore.value = true;
                                          }
                                        }
                                      }, child: Text("detail",
                                        ))
                                  )
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "Flight No: ",
                                  style:
                                      TextStyle(color: greyA1A, fontSize: 10),
                                ),
                                Text(
                                    "${data[0].segments[0].airline.airlineCode} ${data[0].segments[0].airline.flightNumber}",
                                    style: TextStyle(
                                        color: greyA1A,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold))
                              ],
                            )
                          ],
                        ),
                      ),

                      Divider(),
                      // Flight Timing and Price
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  getDataTimeSeparated(
                                          data[0].segments[0].origin.depTime ??
                                              "")?[1] ??
                                      "",
                                  //dep_time,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  // flights.elementAt(index).origin.airport.cityName,
                                  data[0]
                                          .segments[0]
                                          .origin
                                          .airport
                                          .airportCode ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  formatDuration(getDurationInMinutes(
                                      data[0].segments[0].origin.depTime ?? "",
                                      getDestination(data[0])
                                          .destination
                                          .arrTime)),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.teal,
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
                                  height: 5,
                                  //color: Colors.lightBlue,
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: Container(
                                          width: 70,
                                          height: 1,
                                          color: Colors.grey,
                                          child: Text(""),
                                        ),
                                      ),
                                      if (data[0].segments.length > 1)
                                        Center(
                                          child: Container(
                                            width: 5,
                                            height: 5,
                                            color: Colors.blue,
                                            child: Text(""),
                                          ),
                                        )
                                    ],
                                  ),
                                ),
                                Text(
                                  getFlightDirectOrNot(data[0]),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  getDataTimeSeparated(getDestination(data[0])
                                              .destination
                                              .arrTime ??
                                          '')?[1] ??
                                      "",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  getDestination(data[0])
                                          .destination
                                          .airport
                                          .airportCode ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                    "${FlightConstant.price_symbol}${data[0].fare.publishedFare ?? ''}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    )),
                                Text(formatPassengers(travellerAndCabinClass.adult, travellerAndCabinClass.child, travellerAndCabinClass.infant),
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey,
                                    ))
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
          ),
          Obx(() => flightDetailMore.value
              ? flightDetailContainer( context,data, travellerAndCabinClass) : SizedBox()),

          Obx(() => seeMore.value
              ? flightPriceContainer(context,data, travellerAndCabinClass) : SizedBox()),
        ],
      ),
    ));
  }


  Widget flightDetailContainer(BuildContext context,
      List<ResultModel> data, TravellerAndCabinClass travellerAndCabinClass) {
    return Container(
      width: screenWidth(context),
      height: (220.0 * data[0].segments.length),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.green[50],
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: OneWayFlightDetail(flights:data,),
    );
  }

  Widget flightPriceContainer(
      BuildContext context,
      List<ResultModel> data,
      TravellerAndCabinClass travellerAndCabinClass,
      ) {
    return Container(
      width: screenWidth(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.green[50],
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: data.length,
        separatorBuilder: (context, index) => const Divider(
          color: Colors.grey,
          thickness: 1,
          indent: 16,
          endIndent: 16,
          height: 1,
        ),
        itemBuilder: (context, index) {
          return SizedBox(
            width: screenWidth(context),
            child: FlightCarryBag(
              resultModel: data[index],
              travellerAndCabinClass: travellerAndCabinClass,
            ),
          );
        },
      ),
    );
  }


  String formatPassengers(int adults, int children, int infants) {
    List<String> parts = [];

    if (adults > 0) parts.add('$adults adult${adults > 1 ? 's' : ''}');
    if (children > 0) parts.add('$children child${children > 1 ? 'ren' : ''}');
    if (infants > 0) parts.add('$infants infant${infants > 1 ? 's' : ''}');

    if (parts.isEmpty) return 'No passengers';

    if (parts.length == 1) return parts.first;
    if (parts.length == 2) return '${parts[0]} and ${parts[1]}';
    return '${parts[0]}, ${parts[1]} and ${parts[2]}';
  }

}

typedef CallBack = void Function();
