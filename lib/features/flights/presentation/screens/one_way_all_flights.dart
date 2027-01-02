import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/features/flights/presentation/widgets/two_way_all_flights.dart';
import '../../../../core/widgets/utils/common_date_selector.dart';
import '../../../buses/presentation/controller/data_source_controller.dart';
import '../../../railways/presentation/demo_data.dart';
import '../../../../core/network/flight_api.dart';
import '../../../../core/utils/utills.dart';
import '../widgets/filter_screen.dart';
import '../../../../core/storage/shared_pref.dart';
import '../../data/models/RequestModel/new_flight_search_request.dart';
import '../../data/models/ResponseModel/response_model.dart';
import '../widgets/flight_helper.dart';
import '../widgets/flight_item.dart';
import 'one_two_way_search_page.dart';

class OneWayAllFlights extends StatefulWidget {
  final TravellerDetail travellerDetail;

  const OneWayAllFlights({
    super.key,
    required this.travellerDetail,
  });

  @override
  State<OneWayAllFlights> createState() => _OneWayAllFlightsState();
}

class _OneWayAllFlightsState extends State<OneWayAllFlights> {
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

  late CommonDateSelector dateSelector;
  RxInt showMonth = DateTime.now().month.obs;
  final RxInt selectedIndex = 0.obs;
  RxBool isLoading = false.obs;

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    final isLargeScreen = width > 900;

    dateSelector = CommonDateSelector(
      dates: DemoData.dates,
      selectedIndex: selectedIndex,
      selectedDate: widget.travellerDetail.dateTime,
      showMonth: showMonth,
      selectedText: 'Selected',
      unselectedText: 'View trains',
      onDateSelected: (date) async {
        widget.travellerDetail.dateTime.value = date;

        isLoading.value = true;
        Map<String, dynamic> response1 = await searchFlightData(
          travellerDetail: widget.travellerDetail,
          useLiveData: dataSourceController.useLiveData.value,
        );

        ResponseModel responseModel =
            ResponseModel.fromJson(response1["Response"]);
        OneAndTwoWaySearchPage.traceId = responseModel.traceId!;

        response = responseModel.results?[0] ?? [];
        if (allFlights.isEmpty) {
          allFlights = responseModel.results?[0] ?? [];
        }

        data.value = groupingFlight(shortByPublishedFare(response) ?? []);
        totalFlightCount = data.length;
        isLoading.value = false;
      },
    );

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
                        "Stops From ${widget.travellerDetail.depAirport.cityName}",
                    departureTitle:
                        "Departure From ${widget.travellerDetail.depAirport.cityName}",
                    arrivalTitle:
                        "Arrival at ${widget.travellerDetail.arrAirport.cityName}",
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
                  Obx(() {
                    return Text(
                      "Data ${widget.travellerDetail.dateTime.value.day}-${widget.travellerDetail.dateTime.value.month}-${widget.travellerDetail.dateTime.value.year}",
                      style: TextStyle(fontSize: isTablet ? 14 : 12),
                    );
                  })
                ],
              ),
            ]),
          )),
      body: SafeArea(
        child: Stack(
          children: [
            FutureBuilder<Map<String, dynamic>>(
              future: searchFlightData(
                travellerDetail: widget.travellerDetail,
                useLiveData: dataSourceController.useLiveData.value,
              ),
              builder: (context, snapshot) {
                // Initial API loading only
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: Text('No data available'),
                  );
                }

                final responseModel = ResponseModel.fromJson(
                  snapshot.data!["Response"],
                );

                OneAndTwoWaySearchPage.traceId = responseModel.traceId ?? '';

                response = responseModel.results?.isNotEmpty == true
                    ? responseModel.results![0]
                    : [];

                if (allFlights.isEmpty) {
                  allFlights = List.from(response);
                }

                data.value = groupingFlight(
                  shortByPublishedFare(response) ?? [],
                );

                totalFlightCount = data.length;

                return Column(
                  children: [
                    dateSelector.build(),
                    Expanded(
                      child: Stack(
                        children: [
                          // Flight list
                          Obx(() {
                            if (data.isEmpty) {
                              return const Center(
                                child: Text('No data available'),
                              );
                            }

                            return Padding(
                              padding: widget.travellerDetail.journeyType == 2
                                  ? EdgeInsets.only(
                                      top: isTablet ? 55 : 45,
                                    )
                                  : EdgeInsets.zero,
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
                                    travellerAndCabinClass: widget
                                        .travellerDetail.travellerAndCabinClass,
                                    selected: false,
                                    callBack: () {},
                                    oneWay: true,
                                  );
                                },
                              ),
                            );
                          }),

                          // Filter buttons
                          Positioned(
                            bottom: isTablet ? 10 : 5,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: isTablet ? 85 : 75,
                              width: width,
                              padding: EdgeInsets.symmetric(
                                horizontal: isLargeScreen
                                    ? width * 0.1
                                    : (isTablet ? 16 : 0),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                children: [
                                  SizedBox(
                                    height: isTablet ? 60 : 50,
                                    width: width -
                                        (isLargeScreen
                                            ? width * 0.2
                                            : (isTablet ? 32 : 0)),
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: isTablet ? 8 : 4,
                                      ),
                                      itemCount: filters.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: isTablet ? 6 : 4,
                                          ),
                                          child: InkWell(
                                            onTap: () {
                                              isSelectedFilter.value =
                                                  selectedFilters.contains(
                                                filters[index],
                                              );

                                              if (isSelectedFilter.value) {
                                                filters[index]
                                                    .isSelected
                                                    .value = false;
                                                selectedFilters.remove(
                                                  filters[index],
                                                );
                                              } else {
                                                filters[index]
                                                    .isSelected
                                                    .value = true;
                                                selectedFilters.add(
                                                  filters[index],
                                                );
                                              }

                                              List<ResultModel> resultModel =
                                                  [];

                                              if (selectedFilters.isNotEmpty) {
                                                resultModel = filter(
                                                      response,
                                                      isNonStop: getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables.nonStop,
                                                      ),
                                                      isRefundable:
                                                          getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables
                                                            .refundableFares,
                                                      ),
                                                      lateDepartures:
                                                          getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables
                                                            .lateDepartures,
                                                      ),
                                                      morningDepartures:
                                                          getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables
                                                            .morningDepartures,
                                                      ),
                                                      afternoonDepartures:
                                                          getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables
                                                            .afternoonDepartures,
                                                      ),
                                                      earlyMorningDepartures:
                                                          getFilterValue(
                                                        selectedFilters,
                                                        FilterVariables
                                                            .earlyMorningDepartures,
                                                      ),
                                                    ) ??
                                                    [];

                                                data.value = groupingFlight(
                                                  shortByPublishedFare(
                                                        resultModel,
                                                      ) ??
                                                      [],
                                                );
                                              } else {
                                                data.value = groupingFlight(
                                                  shortByPublishedFare(
                                                        response,
                                                      ) ??
                                                      [],
                                                );
                                              }

                                              Fluttertoast.showToast(
                                                msg:
                                                    "Item count is ${data.length}/$totalFlightCount",
                                                toastLength: Toast.LENGTH_SHORT,
                                                gravity: ToastGravity.TOP,
                                                backgroundColor: Colors.grey,
                                                textColor: Colors.white,
                                                fontSize: 14,
                                              );
                                            },
                                            child: FilterChipWidget(
                                              filterModel: filters[index],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),

            // Reactive loading overlay
            Obx(() {
              if (!isLoading.value) {
                return const SizedBox.shrink();
              }

              return Positioned.fill(
                child: Container(
                  color: Colors.black.withOpacity(0.25),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Future<Map<String, dynamic>> searchFlightData({
    required TravellerDetail travellerDetail,
    required bool useLiveData,
  }) {
    if (useLiveData) {
      final date = travellerDetail.dateTime.value;

      final formattedDate =
          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

      return FlightApi.flightSearch(
        FlightSearchRequest(
          agentId: SharedPref.agentId,
          adultCount: travellerDetail.travellerAndCabinClass.adult,
          childCount: travellerDetail.travellerAndCabinClass.child,
          infantCount: travellerDetail.travellerAndCabinClass.infant,
          journeyType: travellerDetail.journeyType,
          domestic: true,
          directFlight: false,
          oneStopFlight: false,
          preferredAirlines: null,
          sources: null,
          segments: [
            FlightSegment(
              origin: travellerDetail.depAirport.airportCode ?? "DEL",
              destination: travellerDetail.arrAirport.airportCode ?? "BOM",
              flightCabinClass: 1,
              preferredDepartureTime: formattedDate,
              preferredArrivalTime: formattedDate,
            ),
          ],
          resultFareType: 0,
        ),
      );
    } else {
      return readJsonFromAssets();
    }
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
