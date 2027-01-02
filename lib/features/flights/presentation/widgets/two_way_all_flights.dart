import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../buses/presentation/controller/data_source_controller.dart';
import '../controller/sort_and_filter_controller.dart';
import '../../../../core/constants/flight_constants.dart';
import '../../../../core/network/flight_api.dart';
import '../../../../core/utils/utills.dart';
import '../../data/models/RequestModel/new_flight_search_request.dart';
import '../../data/models/ResponseModel/response_model.dart';
import 'filter_screen.dart';
import '../../../../core/storage/shared_pref.dart';
import 'flight_helper.dart';
import 'flight_item.dart';
import 'one_and_two_way_all_flights_helper_class.dart';
import '../screens/one_two_way_search_page.dart';

class TwoWayAllFlights extends StatelessWidget {
  TravellerDetail travellerDetail;

  TwoWayAllFlights({required this.travellerDetail});

  final List<FilterModel> filters = [
    FilterModel(
        tag: FilterVariables.nonStop, isSelected: false.obs, value: true),
    FilterModel(
        tag: FilterVariables.refundableFares,
        isSelected: false.obs,
        value: true),
    FilterModel(
        tag: FilterVariables.lateDepartures,
        isSelected: false.obs,
        value: true),
    FilterModel(
        tag: FilterVariables.afternoonDepartures,
        isSelected: false.obs,
        value: true),
    FilterModel(
        tag: FilterVariables.morningDepartures,
        isSelected: false.obs,
        value: true),
    FilterModel(
        tag: FilterVariables.earlyMorningDepartures,
        isSelected: false.obs,
        value: true),
  ].obs;
  List<FilterModel> selectedFilters = [];

  RxList<List<ResultModel>> departureFlights = <List<ResultModel>>[].obs;
  RxList<List<ResultModel>> returnFlights = <List<ResultModel>>[].obs;
  int totalDepFlightCount = 0;
  int totalReturnFlightCount = 0;
  List<ResultModel> allDepartureFlights = [];
  List<ResultModel> allReturnFlights = [];

  RxBool isSelectedFilter = false.obs;
  final controllerDep = Get.put(SelectionController(), tag: "dep");
  final controllerReturn = Get.put(SelectionController(), tag: "return");
  final controller = Get.put(FlightController());
  final dataSourceController = Get.put(DataSourceController());

  Future<bool> _handlePop() async {
    if (Get.isRegistered<FilterController>(tag: "dep")) {
      Get.find<FilterController>(tag: "dep").clearAll();
    }
    if (Get.isRegistered<FilterController>(tag: "return")) {
      Get.find<FilterController>(tag: "return").clearAll();
    }
    return true;
  }

  Future<void> _openFilter(BuildContext context, {required bool isReturn}) async {
    final depBase = allDepartureFlights.isNotEmpty
        ? allDepartureFlights
        : departureFlights.expand((item) => item).toList();
    final retBase = allReturnFlights.isNotEmpty
        ? allReturnFlights
        : returnFlights.expand((item) => item).toList();

    final baseFlights = isReturn ? retBase : depBase;
    final result = await Get.to<FlightFilterResult>(
      () => FilterScreen(
        baseFlights: baseFlights,
        stopsTitle: isReturn
            ? "Stops From ${travellerDetail.arrAirport.cityName}"
            : "Stops From ${travellerDetail.depAirport.cityName}",
        departureTitle: isReturn
            ? "Departure From ${travellerDetail.arrAirport.cityName}"
            : "Departure From ${travellerDetail.depAirport.cityName}",
        arrivalTitle: isReturn
            ? "Arrival at ${travellerDetail.depAirport.cityName}"
            : "Arrival at ${travellerDetail.arrAirport.cityName}",
        showApplyButton: true,
        controllerTag: isReturn ? "return" : "dep",
      ),
    );

    if (result != null) {
      final filtered = result.departureFlights;
      if (isReturn) {
        returnFlights.value =
            groupingFlight(shortByPublishedFare(filtered) ?? []);
        totalReturnFlightCount = returnFlights.length;
      } else {
        departureFlights.value =
            groupingFlight(shortByPublishedFare(filtered) ?? []);
        totalDepFlightCount = departureFlights.length;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    final isLargeScreen = width > 900;
    
    RxBool departure = true.obs;

    return Scaffold(
      appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () async {
                Get.bottomSheet(
                  SafeArea(
                    child: Container(
                      color: Colors.white,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            title: const Text("Filter Departure"),
                            onTap: () async {
                              Get.back();
                              await _openFilter(context, isReturn: false);
                            },
                          ),
                          ListTile(
                            title: const Text("Filter Return"),
                            onTap: () async {
                              Get.back();
                              await _openFilter(context, isReturn: true);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              tooltip: 'Filters',
            )
          ],
          title: Container(
        child: Column(children: [
          Row(
            children: [
              Text(
                "Search Flight",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: isTablet ? 20 : 18,
                ),
              ),
              Spacer(),
              Column(
                children: [
                  Text(
                    "Departure Date ${travellerDetail.dateTime.value.day}-${travellerDetail.dateTime.value.month}-${travellerDetail.dateTime.value.year}",
                    style: TextStyle(fontSize: isTablet ? 14 : 12),
                  ),
                  if(travellerDetail.returnDateTime?.value.day != null)
                    Text(
                      "Return Date ${travellerDetail.returnDateTime?.value.day}-${travellerDetail.returnDateTime?.value.month}-${travellerDetail.returnDateTime?.value.year}",
                      style: TextStyle(fontSize: isTablet ? 14 : 12),
                    )
                ],
              )
    
            ],
          ),
        ]),
      )),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future: dataSourceController.useLiveData.value
              ? FlightApi.flightSearch(FlightSearchRequest(
                  agentId: SharedPref.agentId,
                  adultCount: travellerDetail.travellerAndCabinClass.adult,
                  childCount: travellerDetail.travellerAndCabinClass.child,
                  infantCount: travellerDetail.travellerAndCabinClass.infant,
                  journeyType: 2,
                  domestic: true,
                  directFlight: false,
                  oneStopFlight: false,
                  preferredAirlines: null,
                  sources: null,
                  segments: [
                    FlightSegment(
                        origin: "${travellerDetail.depAirport.airportCode}",
                        destination:
                            "${travellerDetail.arrAirport.airportCode}",
                        flightCabinClass: 1,
                        // Use departure date for departure segment
                        preferredDepartureTime:
                            "${travellerDetail.dateTime.value.year % 10000}-${travellerDetail.dateTime.value.month.toString().padLeft(2, '0')}-${travellerDetail.dateTime.value.day.toString().padLeft(2, '0')}",
                        preferredArrivalTime:
                            "${travellerDetail.dateTime.value.year % 10000}-${travellerDetail.dateTime.value.month.toString().padLeft(2, '0')}-${travellerDetail.dateTime.value.day.toString().padLeft(2, '0')}"),
                    FlightSegment(
                        origin: "${travellerDetail.arrAirport.airportCode}",
                        destination:
                            "${travellerDetail.depAirport.airportCode}",
                        flightCabinClass: 1,
                        // Use return date for return segment (fallback to departure date if return date not provided)
                        preferredDepartureTime:
                            "${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.year % 10000}-${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.month.toString().padLeft(2, '0')}-${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.day.toString().padLeft(2, '0')}",
                        preferredArrivalTime:
                            "${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.year % 10000}-${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.month.toString().padLeft(2, '0')}-${(travellerDetail.returnDateTime ?? travellerDetail.dateTime).value.day.toString().padLeft(2, '0')}"),
                  ],
                  resultFareType: 0,
                ))
              : readJsonFromRoundedTripAssets(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                  child: Text(
                'Error: ${snapshot.error}',
                textAlign: TextAlign.center,
              ));
            } else if (snapshot.hasData) {
              ResponseModel responseModel =
                  ResponseModel.fromJson(snapshot.data?["Response"]);
              OneAndTwoWaySearchPage.traceId = responseModel.traceId!;
            
              if (controller.departureSelectedFlight.isEmpty ||
                  controller.returnSelectedFlight.isEmpty) {
                if (responseModel.results![0].isNotEmpty) {
                  controller.departureSelectedFlight.value = groupingFlight(
                      shortByPublishedFare(responseModel.results?[0] ?? []) ??
                          [])[0];
                }
                if (responseModel.results![1].isNotEmpty) {
                  controller.returnSelectedFlight.value = groupingFlight(
                      shortByPublishedFare(responseModel.results?[1] ?? []) ??
                          [])[0];
                }
              }
            
              departureFlights.value = groupingFlight(
                  shortByPublishedFare(responseModel.results?[0] ?? []) ?? []);
              returnFlights.value = groupingFlight(
                  shortByPublishedFare(responseModel.results?[1] ?? []) ?? []);
            
              if (allDepartureFlights.isEmpty) {
                allDepartureFlights = responseModel.results?[0] ?? [];
              }
              if (allReturnFlights.isEmpty) {
                allReturnFlights = responseModel.results?[1] ?? [];
              }
            
              totalDepFlightCount = departureFlights.length;
              totalReturnFlightCount = returnFlights.length;
            
              return
                Stack(
                children: [
                  ////////////// return and departure button //////////////////////////////////
                  Padding(
                    padding: EdgeInsets.only(
                      left: isLargeScreen ? width * 0.1 + 8 : (isTablet ? 16 : 8.0),
                      right: isLargeScreen ? width * 0.1 + 8 : (isTablet ? 16 : 8.0),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: departure.value
                                    ? Colors.green
                                    : Colors.grey,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  vertical: isTablet ? 16 : 12,
                                ),
                              ),
                              onPressed: () {
                                departure.value = true;
                              },
                              child: Text(
                                "Departure",
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: isTablet ? 12 : 8),
                        Expanded(
                          child: Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: departure.value
                                    ? Colors.grey
                                    : Colors.green,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  vertical: isTablet ? 16 : 12,
                                ),
                              ),
                              onPressed: () {
                                departure.value = false;
                              },
                              child: Text(
                                "Return",
                                style: TextStyle(
                                  fontSize: isTablet ? 18 : 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
            
                  Padding(
                    padding: EdgeInsets.only(
                      left: isLargeScreen ? width * 0.1 + 20 : (isTablet ? 16 : 20),
                      right: isLargeScreen ? width * 0.1 + 20 : (isTablet ? 16 : 20),
                      top: isTablet ? 205 : 185,
                    ),
                    child: Container(
                      width: width - (isLargeScreen ? width * 0.2 + 40 : (isTablet ? 32 : 40)),
                      height: isTablet ? 6 : 5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.grey.shade300,
                            Colors.grey.shade400,
                            Colors.grey.shade300,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(isTablet ? 6 : 5),
                      ),
                    ),
                  ),
            
                  ///////////////// show list departure and return flight ////////////////////////
                  Padding(
                      padding: EdgeInsets.only(
                        top: isTablet ? 215 : 195,
                        left: isLargeScreen ? width * 0.1 : 0,
                        right: isLargeScreen ? width * 0.1 : 0,
                      ),
                      child: Obx(() {
                        final currentFlights =
                            departure.value ? departureFlights : returnFlights;
            
                        if (currentFlights.isEmpty) {
                          return Center(child: Text(
                            'No data available',
                            style: TextStyle(fontSize: isTablet ? 18 : 16),
                          ));
                        }
            
                        return ListView.builder(
                            padding: EdgeInsets.only(
                              bottom: isTablet ? 100 : 200,
                            ),
                            itemCount: currentFlights.length,
                            itemBuilder: (context, index) {
                              return Obx(() => FlightItem(
                                    data: departure.value
                                        ? departureFlights[index]
                                        : returnFlights[index],
                                    travellerAndCabinClass:
                                        travellerDetail.travellerAndCabinClass,
                                    selected: departure.value
                                        ? controllerDep.selectedIndex.value ==
                                            index
                                        : controllerReturn
                                                .selectedIndex.value ==
                                            index,
                                    callBack: () {
                                      departure.value
                                          ? controllerDep.selectedIndex.value =
                                              index
                                          : controllerReturn
                                              .selectedIndex.value = index;
            
                                      departure.value
                                          ? controller.replaceDepartureFlight(
                                              departureFlights[index])
                                          : controller.replaceReturnFlight(
                                              returnFlights[index]);
                                    },
                                    oneWay: false,
                                  ));
                            });
                      })),
            
                  /////////////// show selected departure and return flight ////////////////////
                  Padding(
                    padding: EdgeInsets.only(
                      top: 3,
                      left: isLargeScreen ? width * 0.1 : (isTablet ? 16 : 0),
                      right: isLargeScreen ? width * 0.1 : (isTablet ? 16 : 0),
                    ),
                    child: Obx(() {
                      if (travellerDetail.journeyType == 2 &&
                          controller.departureSelectedFlight.isNotEmpty &&
                          controller.returnSelectedFlight.isNotEmpty) {
                        return Padding(
                          padding: EdgeInsets.only(top: isTablet ? 50 : 40),
                          child: DepartureAndReturnFlightDetail(
                            departureFlight: controller.departureSelectedFlight,
                            returnFlight: controller.returnSelectedFlight,
                            travellerDetail: travellerDetail,
                          ),
                        );
                      } else {
                        return const SizedBox();
                      }
                    }),
                  ),
            
                  ////////////// filter button //////////////////////////////////
                  Positioned(
                      bottom: isTablet ? 10 : 5,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: isTablet ? 85 : 75,
                        width: width,
                        padding: EdgeInsets.symmetric(
                          horizontal: isLargeScreen ? width * 0.1 : (isTablet ? 16 : 0),
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            SizedBox(
                              height: isTablet ? 60 : 50,
                              width: width - (isLargeScreen ? width * 0.2 : (isTablet ? 32 : 0)),
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.symmetric(
                                  horizontal: isTablet ? 8 : 4,
                                ),
                                itemCount: filters.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: isTablet ? 6.0 : 4.0),
                                      child: InkWell(
                                          onTap: () {
                                            isSelectedFilter.value =
                                                selectedFilters
                                                    .contains(filters[index]);
            
                                            if (isSelectedFilter.value) {
                                              filters[index].isSelected.value =
                                                  false;
                                              selectedFilters
                                                  .remove(filters[index]);
                                            } else {
                                              filters[index].isSelected.value =
                                                  true;
                                              selectedFilters
                                                  .add(filters[index]);
                                            }
            
                                            List<ResultModel> resultModel = [];
                                            if (selectedFilters.isNotEmpty) {
                                              resultModel = filter(
                                                      departure.value
                                                          ? (responseModel.results?[0] ??
                                                              [])
                                                          : (responseModel.results?[1] ??
                                                              []),
                                                      isNonStop: getFilterValue(
                                                          selectedFilters,
                                                          FilterVariables
                                                              .nonStop),
                                                      isRefundable: getFilterValue(
                                                          selectedFilters,
                                                          FilterVariables
                                                              .refundableFares),
                                                      lateDepartures:
                                                          getFilterValue(
                                                              selectedFilters,
                                                              FilterVariables
                                                                  .lateDepartures),
                                                      morningDepartures:
                                                          getFilterValue(
                                                              selectedFilters,
                                                              FilterVariables
                                                                  .morningDepartures),
                                                      afternoonDepartures:
                                                          getFilterValue(
                                                              selectedFilters,
                                                              FilterVariables
                                                                  .afternoonDepartures),
                                                      earlyMorningDepartures:
                                                          getFilterValue(
                                                              selectedFilters,
                                                              FilterVariables
                                                                  .earlyMorningDepartures)) ??
                                                  [];
            
                                              if (departure.value) {
                                                departureFlights.value =
                                                    groupingFlight(
                                                        shortByPublishedFare(
                                                                resultModel) ??
                                                            []);
                                              } else {
                                                returnFlights.value =
                                                    groupingFlight(
                                                        shortByPublishedFare(
                                                                resultModel) ??
                                                            []);
                                              }
                                            } else {
                                              if (departure.value) {
                                                departureFlights.value = groupingFlight(
                                                    shortByPublishedFare(departure
                                                                .value
                                                            ? (responseModel
                                                                        .results?[
                                                                    0] ??
                                                                [])
                                                            : (responseModel
                                                                        .results?[
                                                                    1] ??
                                                                [])) ??
                                                        []);
                                              } else {
                                                returnFlights.value = groupingFlight(
                                                    shortByPublishedFare(departure
                                                                .value
                                                            ? (responseModel
                                                                        .results?[
                                                                    0] ??
                                                                [])
                                                            : (responseModel
                                                                        .results?[
                                                                    1] ??
                                                                [])) ??
                                                        []);
                                              }
                                            }
            
                                            Fluttertoast.showToast(
                                              msg:
                                                  "Item count is ${departure.value ? departureFlights.length : returnFlights.length}/${departure.value ? totalDepFlightCount : totalReturnFlightCount} ",
                                              toastLength: Toast.LENGTH_SHORT,
                                              gravity: ToastGravity.TOP,
                                              backgroundColor: Colors.grey,
                                              textColor: Colors.white,
                                              fontSize: 14.0,
                                            );
                                          },
                                          child: FilterChipWidget(
                                              filterModel: filters[index])));
                                },
                              ),
                            ),
                          ],
                        ),
                      ))
                ],
              );
            } else {
              return Center(child: Text('No data available'));
            }
          },
            ),
      ),
        );
  }
}

class FilterChipWidget extends StatelessWidget {
  final FilterModel filterModel;

  const FilterChipWidget({required this.filterModel});

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    
    return Obx(() => Container(
          decoration: BoxDecoration(
            color:
                filterModel.isSelected.value ? Colors.green : Colors.grey[800],
            borderRadius: BorderRadius.circular(isTablet ? 24 : 20),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 20 : 16,
            vertical: isTablet ? 10 : 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                filterModel.tag,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isTablet ? 16 : 14,
                ),
              ),
            ],
          ),
        ));
  }
}

class DepartureAndReturnFlightDetail extends StatelessWidget {
  final List<ResultModel> departureFlight;
  final List<ResultModel> returnFlight;
  final TravellerDetail travellerDetail;

  const DepartureAndReturnFlightDetail(
      {super.key,
      required this.departureFlight,
      required this.returnFlight,
      required this.travellerDetail});

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    
    return Container(
       height: isTablet ? 140 : 125,
      padding: EdgeInsets.all(isTablet ? 16 : 12),
      margin: EdgeInsets.all(isTablet ? 16 : 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.grey.shade200,
            Colors.grey.shade300,
            Colors.grey.shade200,
          ],
        ),
        borderRadius: BorderRadius.circular(isTablet ? 8 : 5),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Departure Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Departure",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
                SizedBox(height: isTablet ? 8 : 6),
                Row(
                  children: [
                    Image.asset(
                      'assets/image/flight/AirlineLogo/${findMatchingFile(departureFlight[0].segments[0].airline.airlineCode ?? '', getList()) ?? "9H.gif"}',
                      height: isTablet ? 28 : 24,
                      width: isTablet ? 28 : 24,
                    ),
                    SizedBox(width: isTablet ? 10 : 8),
                    Flexible(
                      child: Text(
                          "${getDataTimeSeparated(getDestination(departureFlight[0]).origin.depTime ?? '')?[1] ?? ""} - ${getDataTimeSeparated(getDestination(departureFlight[0]).destination.arrTime ?? '')?[1] ?? ""} ",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(fontSize: isTablet ? 14 : 12)),
                    ),
                  ],
                ),
                SizedBox(height: isTablet ? 6 : 4),
                Text(
                  "${FlightConstant.price_symbol}${departureFlight[0].fare.publishedFare}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
              ],
            ),
          ),

          // Return Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Return",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
                SizedBox(height: isTablet ? 8 : 6),
                Row(
                  children: [
                    Image.asset(
                      'assets/image/flight/AirlineLogo/${findMatchingFile(returnFlight[0].segments[0].airline.airlineCode ?? '', getList()) ?? "9H.gif"}',
                      height: isTablet ? 28 : 24,
                      width: isTablet ? 28 : 24,
                    ),
                    SizedBox(width: isTablet ? 10 : 8),
                    Flexible(
                      child: Text(
                          "${getDataTimeSeparated(getDestination(returnFlight[0]).origin.depTime ?? '')?[1] ?? ""} - ${getDataTimeSeparated(getDestination(returnFlight[0]).destination.arrTime ?? '')?[1] ?? ""} ",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(fontSize: isTablet ? 14 : 12)),
                    ),
                  ],
                ),
                SizedBox(height: isTablet ? 6 : 4),
                Text(
                  "${FlightConstant.price_symbol}${returnFlight[0].fare.publishedFare}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
              ],
            ),
          ),

          // Price & Buttons
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "₹${departureFlight[0].fare.publishedFare + returnFlight[0].fare.publishedFare}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: isTablet ? 20 : 16,
                ),
              ),
              Text(
                "per adult",
                style: TextStyle(
                  fontSize: isTablet ? 14 : 12,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: isTablet ? 8 : 6),
              SizedBox(
                width: isTablet ? 120 : 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: isTablet ? 12 : 8,
                    ),
                  ),
                  onPressed: () {
                    showSelectDepartureAndReturnFlightWithDifferentPrice(
                        context,
                        departureFlight,
                        returnFlight,
                        0,
                        travellerDetail.travellerAndCabinClass);
                  },
                  child: Text(
                    "BOOK",
                    style: TextStyle(fontSize: isTablet ? 14 : 12),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class FlightController extends GetxController {
  var departureSelectedFlight = <ResultModel>[].obs;
  var returnSelectedFlight = <ResultModel>[].obs;

  void replaceDepartureFlight(List<ResultModel> resultModel) {
    departureSelectedFlight.clear();
    departureSelectedFlight.addAll(resultModel);
  }

  void replaceReturnFlight(List<ResultModel> resultModel) {
    returnSelectedFlight.clear();
    returnSelectedFlight.addAll(resultModel);
  }
}

class SelectionController extends GetxController {
  var selectedIndex = (0).obs; // Default: nothing selected
}
