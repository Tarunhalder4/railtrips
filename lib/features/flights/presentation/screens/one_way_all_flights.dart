import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/features/flights/presentation/widgets/two_way_all_flights.dart';
import '../../../buses/presentation/controller/data_source_controller.dart';
import '../controller/sort_and_filter_controller.dart';
import '../../../../core/network/flight_api.dart';
import '../../../../core/utils/utills.dart';
import '../widgets/filter_screen.dart';
import '../../../../core/storage/shared_pref.dart';
import '../../data/models/RequestModel/new_flight_search_request.dart';
import '../../data/models/ResponseModel/response_model.dart';
import '../widgets/flight_helper.dart';
import '../widgets/flight_item.dart';
import 'one_two_way_search_page.dart';

class OneWayAllFlights extends StatelessWidget {
  final TravellerDetail travellerDetail;

  OneWayAllFlights({required this.travellerDetail});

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

  RxList<List<ResultModel>> data = <List<ResultModel>>[].obs;
  int totalFlightCount = 0;
  List<ResultModel> response = [];
  List<ResultModel> allFlights = [];
  RxBool isSelectedFilter = false.obs;

  final controllerDep = Get.put(SelectionController(), tag: "dep");
  final controllerReturn = Get.put(SelectionController(), tag: "return");
  final controller = Get.put(FlightController());
  final dataSourceController = Get.put(DataSourceController());

  Future<bool> _handlePop() async {
    if (Get.isRegistered<FilterController>(tag: "oneway")) {
      Get.find<FilterController>(tag: "oneway").clearAll();
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    final isLargeScreen = width > 900;

    return Scaffold(
      appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () async {
                final baseFlights = allFlights.isNotEmpty
                    ? allFlights
                    : (response.isNotEmpty
                        ? response
                        : data.expand((item) => item).toList());
                final result = await Get.to<FlightFilterResult>(
                  () => FilterScreen(
                    baseFlights: baseFlights,
                    stopsTitle:
                        "Stops From ${travellerDetail.depAirport.cityName}",
                    departureTitle:
                        "Departure From ${travellerDetail.depAirport.cityName}",
                    arrivalTitle:
                        "Arrival at ${travellerDetail.arrAirport.cityName}",
                    showApplyButton: true,
                    controllerTag: "oneway",
                  ),
                );
                if (result != null) {
                  response = result.departureFlights;
                  data.value =
                      groupingFlight(shortByPublishedFare(response) ?? []);
                  totalFlightCount = data.length;
                }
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
              Text(
                "Data ${travellerDetail.dateTime.day}-${travellerDetail.dateTime.month}-${travellerDetail.dateTime.year}",
                style: TextStyle(fontSize: isTablet ? 14 : 12),
              )
            ],
          ),
        ]),
      )),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future:
              //readJsonFromRoundedTripAssets(),
        
              // ApiCalling.flightSearch(FlightSearchRequest(
              //   originCity: "DEL",
              //   destinationCity: "DXB",
              //   journeyDate: "2025-01-28 00:00:00",
              //   returnDate: "",
              //   flightTime: "00:00:00",
              //   journeyType: 1,
              //   directFlight: false,
              //   oneStopFlight: false,
              //   cabinClass: 1,
              //   adult: 1,
              //   child: 0,
              //   infant: 0,
              //   preferredAirline: null,
              //   sourcesAirline: null,
              //   fareType: 2,
              // )),
        
              // FlightApi.flightSearch(FlightSearchRequest(
              //   originCity: "${travellerDetail.depAirport.airportCode}",
              //   destinationCity: "${travellerDetail.arrAirport.airportCode}",
              //   // journeyDate: "2025-01-28 00:00:00",
              //   journeyDate: travellerDetail.dateTime.month < 10 ? "${travellerDetail.dateTime.year}-0${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00" : "${travellerDetail.dateTime.year}-${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00",
              //   returnDate: "",
              //   flightTime: "00:00:00",
              //   journeyType: 1,
              //   directFlight: false,
              //   oneStopFlight: false,
              //   cabinClass:  getCabinClassCode(travellerDetail.travellerAndCabinClass.cabinClass),
              //   adult: travellerDetail.travellerAndCabinClass.adult,
              //   child: travellerDetail.travellerAndCabinClass.child,
              //   infant: travellerDetail.travellerAndCabinClass.infant,
              //   preferredAirline: null,
              //   sourcesAirline: null,
              //   fareType: 2,
              // )),
        
          dataSourceController.useLiveData.value
              ? FlightApi.flightSearch(FlightSearchRequest(
            agentId: SharedPref.agentId,
            adultCount: travellerDetail.travellerAndCabinClass.adult,
            childCount: travellerDetail.travellerAndCabinClass.child,
            infantCount: travellerDetail.travellerAndCabinClass.infant,
            journeyType: 1,
            domestic: true,
            directFlight: false,
            oneStopFlight: false,
            preferredAirlines: null,
            sources: null,
            segments: [
              FlightSegment(
                origin: "${travellerDetail.depAirport.airportCode}",
                destination: "${travellerDetail.arrAirport.airportCode}",
                  // origin: "DEl",
                  // destination: "BLR",
                  flightCabinClass: 1,
                  // preferredDepartureTime: DateTime.parse(travellerDetail.dateTime.month < 10 ? "${travellerDetail.dateTime.year}-0${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00" : "${travellerDetail.dateTime.year}-${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00"),
                  // preferredArrivalTime: DateTime.parse(travellerDetail.dateTime.month < 10 ? "${travellerDetail.dateTime.year}-0${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00" : "${travellerDetail.dateTime.year}-${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00"),
        
                  preferredDepartureTime:
                  "${travellerDetail.dateTime.year % 10000}-${travellerDetail.dateTime.month.toString().padLeft(2, '0')}-${travellerDetail.dateTime.day.toString().padLeft(2, '0')}",
                  preferredArrivalTime:
                  "${travellerDetail.dateTime.year % 10000}-${travellerDetail.dateTime.month.toString().padLeft(2, '0')}-${travellerDetail.dateTime.day.toString().padLeft(2, '0')}"
                // preferredDepartureTime: DateTime.parse("2025-08-05T00:00:00"),
                // preferredArrivalTime: DateTime.parse("2025-08-05T00:00:00"),
              ),
            ],
            resultFareType: 0,
          )): readJsonFromAssets(),
        
        
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}',textAlign: TextAlign.center,));
            } else if (snapshot.hasData) {
              ResponseModel responseModel =
                  ResponseModel.fromJson(snapshot.data?["Response"]);
              OneAndTwoWaySearchPage.traceId = responseModel.traceId!;
        
              response = responseModel.results?[0] ?? [];
              if (allFlights.isEmpty) {
                allFlights = responseModel.results?[0] ?? [];
              }
              data.value = groupingFlight(shortByPublishedFare(response) ?? []);
              totalFlightCount = data.length;
        
              return Stack(
                children: [
                  ///////////////// show list departure and return flight ////////////////////////
                  Obx(() {
                    if (data.isEmpty) {
                     return Center(child: Text('No data available'));
                      // response = responseModel.results?[0] ?? [];
                      // data.value = groupingFlight(shortByPublishedFare(response) ?? []);
                      // totalFlightCount = data.length;
                    }
                    return Obx(() {
                      return Padding(
                          padding: travellerDetail.journeyType == 2
                              ? EdgeInsets.only(top: isTablet ? 55 : 45)
                              : EdgeInsets.only(top: 0),
                          child: ListView.builder(
                              padding: EdgeInsets.only(
                                bottom: isTablet ? 100 : 200,
                                left: isLargeScreen ? width * 0.1 : 0,
                                right: isLargeScreen ? width * 0.1 : 0,
                              ),
                              itemCount: data.length,
                              itemBuilder: (context, index) {
                                return FlightItem(
                                  data: data[index],
                                  travellerAndCabinClass:
                                      travellerDetail.travellerAndCabinClass,
                                  selected: false,
                                  callBack: () {},
                                  oneWay: true,
                                );
                              }));
                    });
                  }),
        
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
                                              resultModel = filter(response,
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
        
                                              data.value = groupingFlight(
                                                  shortByPublishedFare(resultModel) ??
                                                      []);
                                            } else {
                                              data.value = groupingFlight(
                                                  shortByPublishedFare(response) ?? []);
                                            }
        
                                            Fluttertoast.showToast(
                                              msg:
                                                  "Item count is ${data.length}/$totalFlightCount ",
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
