import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/FlightScreens/show_adult_child_infant_traveller_widget.dart';
import 'package:makeyourtripapp/FlightScreens/traveller_selection_page.dart';
import 'package:makeyourtripapp/NetWork/url.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/flight_api.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Utils/razorpay_integration.dart';
import 'package:makeyourtripapp/PaymentGetway/main_payment_screen.dart';
import 'package:makeyourtripapp/PaymentGetway/booking_type_enum.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/UserAccountScreens/email_phone_verify.dart';
import '../../Constants/colors.dart';
import '../../Controller/one_way_flight_controller.dart';
import '../../Model/RequestModel/book_lcc_request.dart';
import '../../Model/ResponseModel/fare_quote_response.dart' as FareQuote;
import '../../Model/ResponseModel/response_model.dart';
import '../../Model/ResponseModel/ssr_response.dart' as SSR;
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/function.dart';
import '../../Controller/required_information_controller.dart';
import '../../Controller/data_source_controller.dart';
import '../../Utils/shared_pref.dart';
import '../one_two_way_search_page.dart';
import 'baggage_selection_screen.dart';
import 'section_card.dart';
import 'food_selection_screen.dart';
import 'seat_selection_screen.dart';
import 'utills.dart';

// GetX Controller for Two Way Flight Details
class TwoWayFlightController extends GetxController {
  final RxBool isDepartureSelected = true.obs;

  // Fare Quote Responses
  final Rx<FareQuote.FareQuoteResponse?> departureFareQuote =
      Rx<FareQuote.FareQuoteResponse?>(null);
  final Rx<FareQuote.FareQuoteResponse?> returnFareQuote =
      Rx<FareQuote.FareQuoteResponse?>(null);

  // SSR Responses
  final Rx<SSR.SsrResponse?> departureSsr = Rx<SSR.SsrResponse?>(null);
  final Rx<SSR.SsrResponse?> returnSsr = Rx<SSR.SsrResponse?>(null);

  // Loading states
  final RxBool isLoadingDeparture = false.obs;
  final RxBool isLoadingReturn = false.obs;

  // Selected items for departure
  final RxList<SSR.MealDynamicModel> departureSelectedMeals =
      <SSR.MealDynamicModel>[].obs;
  final RxList<SSR.BaggageModel> departureSelectedBaggage =
      <SSR.BaggageModel>[].obs;
  final RxDouble departureTotalMealsPrice = 0.0.obs;

  // Selected items for return
  final RxList<SSR.MealDynamicModel> returnSelectedMeals =
      <SSR.MealDynamicModel>[].obs;
  final RxList<SSR.BaggageModel> returnSelectedBaggage =
      <SSR.BaggageModel>[].obs;
  final RxDouble returnTotalMealsPrice = 0.0.obs;

  // Seat controllers
  final Rx<SeatSelectionController?> departureSeatController =
      Rx<SeatSelectionController?>(null);
  final Rx<SeatSelectionController?> returnSeatController =
      Rx<SeatSelectionController?>(null);

  void selectDeparture() {
    isDepartureSelected.value = true;
  }

  void selectReturn() {
    isDepartureSelected.value = false;
  }

  void clear(){
    departureSelectedMeals.clear();
    departureSelectedBaggage.clear();
    returnSelectedMeals.clear();
    returnSelectedBaggage.clear();
    departureTotalMealsPrice.value = 0.0;
    returnTotalMealsPrice.value = 0.0;
  }

  // Load departure fare quote and SSR
  Future<void> loadDepartureData(ResultModel? departureResultModel,
      DataSourceController dataSourceController) async {
    if (departureResultModel == null) return;

    isLoadingDeparture.value = true;
    try {
      // Load Fare Quote
      final fareQuoteResponse = dataSourceController.useLiveData.value
          ? await FlightApi.fareQuote(
          OneAndTwoWaySearchPage.traceId, departureResultModel.resultIndex ?? "")
          : await readJsonQuoteFromAssets();
      departureFareQuote.value =
          FareQuote.FareQuoteResponse.fromJson(fareQuoteResponse);

      // Load SSR
      final ssrResponse = dataSourceController.useLiveData.value
          ? await FlightApi.ssr(
          OneAndTwoWaySearchPage.traceId, departureResultModel.resultIndex ?? "")
          : await readJsonSsrFromAssets();
      departureSsr.value = SSR.SsrResponse.fromJson(ssrResponse['Response']);

      // Initialize seat controller
      departureSeatController.value =
          Get.put(SeatSelectionController(), tag: 'departure');
    } catch (e) {
      print("Error loading departure data: $e");
    } finally {
      isLoadingDeparture.value = false;
    }
  }

  // Load return fare quote and SSR
  Future<void> loadReturnData(ResultModel? returnResultModel,
      DataSourceController dataSourceController) async {
    if (returnResultModel == null) return;

    isLoadingReturn.value = true;
    try {
      // Load Fare Quote
      final fareQuoteResponse = dataSourceController.useLiveData.value
          ? await FlightApi.fareQuote(
          OneAndTwoWaySearchPage.traceId, returnResultModel.resultIndex ?? "")
          : await readJsonQuoteFromAssets();
      returnFareQuote.value =
          FareQuote.FareQuoteResponse.fromJson(fareQuoteResponse);

      // Load SSR
      final ssrResponse = dataSourceController.useLiveData.value
          ? await FlightApi.ssr(
          OneAndTwoWaySearchPage.traceId, returnResultModel.resultIndex ?? "")
          : await readJsonSsrFromAssets();
      returnSsr.value = SSR.SsrResponse.fromJson(ssrResponse['Response']);

      // Initialize seat controller
      returnSeatController.value =
          Get.put(SeatSelectionController(), tag: 'return');
    } catch (e) {
      print("Error loading return data: $e");
    } finally {
      isLoadingReturn.value = false;
    }
  }

  // Calculate total price for both flights
  double calculateTotalPrice() {
    double total = 0.0;

    // Departure flight price
    if (departureFareQuote.value != null) {
      total += calculateOneWayTotalPrice(
        departureFareQuote.value!,
        departureSelectedMeals,
        departureSelectedBaggage,
        departureSeatController.value?.totalSeatPrice() ?? 0.0,
      );
    }

    // Return flight price
    if (returnFareQuote.value != null) {
      total += calculateOneWayTotalPrice(
        returnFareQuote.value!,
        returnSelectedMeals,
        returnSelectedBaggage,
        returnSeatController.value?.totalSeatPrice() ?? 0.0,
      );
    }

    return total;
  }
}

class TwoWayFlightDetailsPage extends StatefulWidget {
  final ResultModel? departureResultModel;
  final ResultModel? returnResultModel;
  final TravellerAndCabinClass travellerAndCabinClass;

  const TwoWayFlightDetailsPage(
      {Key? key,
      required this.departureResultModel,
      required this.returnResultModel,
      required this.travellerAndCabinClass})
      : super(key: key);

  @override
  State<TwoWayFlightDetailsPage> createState() =>
      _TwoWayFlightDetailsPageState();
}

class _TwoWayFlightDetailsPageState extends State<TwoWayFlightDetailsPage> {
  late final DataSourceController dataSourceController;
  late final TwoWayFlightController twoWayController;
  late final OneWayFlightController flightController;
  Worker? _liveDataWorker;

  TravellerAndCabinClass get travellerAndCabinClass =>
      widget.travellerAndCabinClass;
  ResultModel? get departureResultModel => widget.departureResultModel;
  ResultModel? get returnResultModel => widget.returnResultModel;

  @override
  void initState() {
    super.initState();
    dataSourceController = Get.find<DataSourceController>();
    twoWayController = Get.put(TwoWayFlightController());
    flightController = Get.put(OneWayFlightController());
    _loadInitialData();
    _liveDataWorker = ever(dataSourceController.useLiveData, (_) {
      _loadInitialData();
    });
  }

  void _loadInitialData() {
    if (departureResultModel != null) {
      twoWayController.loadDepartureData(
          departureResultModel, dataSourceController);
    }
    if (returnResultModel != null) {
      twoWayController.loadReturnData(returnResultModel, dataSourceController);
    }
  }

  @override
  void dispose() {
    flightController.clear();
    twoWayController.clear();
    twoWayController.departureSeatController.value?.clearSeat();
    twoWayController.returnSeatController.value?.clearSeat();
    _liveDataWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: white, size: 20),
        ),
        centerTitle: true,
        title: CommonTextWidget.PoppinsBold(
            text:
                'Round Trip to ${widget.departureResultModel?.segments.last.destination.airport.cityName ?? ""}',
            color: Colors.white,
            fontSize: 15),
        backgroundColor: Colors.blue.shade900,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Button Row for Departure and Return
            Container(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(() => ElevatedButton(
                          onPressed: () {
                            twoWayController.selectDeparture();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                twoWayController.isDepartureSelected.value
                                    ? Colors.blue.shade600
                                    : Colors.grey.shade400,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Departure',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Obx(() => ElevatedButton(
                          onPressed: () {
                            twoWayController.selectReturn();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                !twoWayController.isDepartureSelected.value
                                    ? Colors.blue.shade600
                                    : Colors.grey.shade400,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Return',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
            // Flight Details Content
            Expanded(
              child: Obx(() {
                final isDeparture = twoWayController.isDepartureSelected.value;
                final resultModel =
                    isDeparture ? widget.departureResultModel : widget.returnResultModel;
        
                if (resultModel == null) {
                  return Center(child: Text("No flight data available"));
                }
        
                if (isDeparture &&
                    twoWayController.departureFareQuote.value == null &&
                    !twoWayController.isLoadingDeparture.value) {
                  twoWayController.loadDepartureData(
                      resultModel, dataSourceController);
                }
        
                if (!isDeparture &&
                    twoWayController.returnFareQuote.value == null &&
                    !twoWayController.isLoadingReturn.value) {
                  twoWayController.loadReturnData(
                      resultModel, dataSourceController);
                }
        
                return _buildFlightDetailsContent(
                  context,
                  resultModel,
                  twoWayController,
                  isDeparture: isDeparture,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlightDetailsContent(
      BuildContext context,
      ResultModel resultModel,
      TwoWayFlightController twoWayController,
      {required bool isDeparture}) {
    return Obx(() {
      final fareQuote = isDeparture
          ? twoWayController.departureFareQuote.value
          : twoWayController.returnFareQuote.value;
      final ssrResponse = isDeparture
          ? twoWayController.departureSsr.value
          : twoWayController.returnSsr.value;
      final isLoading = isDeparture
          ? twoWayController.isLoadingDeparture.value
          : twoWayController.isLoadingReturn.value;
      final selectedMeals = isDeparture
          ? twoWayController.departureSelectedMeals
          : twoWayController.returnSelectedMeals;
      final selectedBaggage = isDeparture
          ? twoWayController.departureSelectedBaggage
          : twoWayController.returnSelectedBaggage;
      final totalMealsPrice = isDeparture
          ? twoWayController.departureTotalMealsPrice
          : twoWayController.returnTotalMealsPrice;
      final seatController = isDeparture
          ? twoWayController.departureSeatController.value
          : twoWayController.returnSeatController.value;

      if (isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (fareQuote == null || ssrResponse == null) {
        return Center(child: Text("Loading flight data..."));
      }

      String safeTime(List<String>? parts, int index) {
        if (parts == null || parts.length <= index) {
          return "";
        }
        return parts[index];
      }

      final String originDepTime =
          resultModel.segments[0].origin.depTime ?? "";
      final String destinationArrTime =
          resultModel.segments[0].destination.arrTime;

      final originTimes = getDataTimeSeparated(originDepTime);
      final destinationTimes = getDataTimeSeparated(destinationArrTime);

      final departureTimelineText =
          '${safeTime(originTimes, 0)} | ${safeTime(originTimes, 1)} - ${safeTime(destinationTimes, 1)} | ${formatDuration(resultModel.segments[0].duration)}';

      return Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 48),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Flight Details Section
                  Container(
                    width: screenWidth(context),
                    color: Colors.blue.shade900,
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${resultModel.segments.first.origin.airport.airportCode ?? ""} - ${resultModel.segments.last.destination.airport.airportCode ?? ""}',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          departureTimelineText,
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  // Baggage Policy Section
                  SectionCard(
                    title: 'Selects Baggage',
                    children: [
                      ListTile(
                        leading: Icon(Icons.work_outline),
                        title: Text('Cabin bag'),
                        trailing: Text(resultModel.segments.first.cabinBaggage?? ""),
                      ),
                      ListTile(
                        leading: Icon(Icons.luggage),
                        title: Text('Check-in bag'),
                        trailing: Text(resultModel.segments.first.baggage?? ""),
                      ),
                      Text("Extra Baggage"),
                      Obx(() {
                        if (selectedBaggage.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text("No Extra Baggage selected"),
                          );
                        } else {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: selectedBaggage.length,
                            itemBuilder: (context, index) {
                              final baggage = selectedBaggage[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("${baggage.weight} Kgs"),
                                    Text("${baggage.price}")
                                  ],
                                ),
                              );
                            },
                          );
                        }
                      }),
                      TextButton(
                          onPressed: () {
                            Get.to(() => BaggageSelectionScreen(
                                  ssrResponse: ssrResponse,
                                  selectedBaggage: selectedBaggage,
                                  totalNumberOfPerson:
                                      travellerAndCabinClass.adult +
                                          travellerAndCabinClass.child,
                                ));
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('ADD'),
                            ],
                          )),
                    ],
                  ),

                  // Foods Section
                  SectionCard(
                    title: 'Selects Foods',
                    children: [
                      Obx(() {
                        if (selectedMeals.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text("No meal selected"),
                          );
                        } else {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: selectedMeals.length,
                            itemBuilder: (context, index) {
                              final meal = selectedMeals[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "${meal.airlineDescription.split(" ").take(4).join("")}..."),
                                    Text("${meal.price}")
                                  ],
                                ),
                              );
                            },
                          );
                        }
                      }),
                      TextButton(
                          onPressed: () async {
                            await Get.to(() => FoodSelectionScreen(
                                ssrResponse: ssrResponse,
                                selectedMeals: selectedMeals,
                                totalNumberOfPerson:
                                    travellerAndCabinClass.adult +
                                        travellerAndCabinClass.child));

                            totalMealsPrice.value = 0.0;
                            for (var meal in selectedMeals) {
                              totalMealsPrice.value =
                                  totalMealsPrice.value + meal.price;
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('ADD'),
                              Obx(() => Text("$totalMealsPrice"))
                            ],
                          )),
                    ],
                  ),

                  // Seats Section
                  SectionCard(
                    title: 'Selects Seats',
                    children: [
                      Obx(() {
                        if (seatController == null ||
                            seatController.selectedSeats.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text("No seat selected"),
                          );
                        } else {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: seatController.selectedSeats.length,
                            itemBuilder: (context, index) {
                              final seat = seatController.selectedSeats[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("${seat.code}"),
                                    Text("${seat.price}")
                                  ],
                                ),
                              );
                            },
                          );
                        }
                      }),
                      TextButton(
                        onPressed: () async {
                          if (seatController == null) return;

                          final result = await Get.to(() => SeatSelectionScreen(
                              ssrResponse: ssrResponse,
                              seatController: seatController,
                              totalNumberOfPerson:
                                  travellerAndCabinClass.adult +
                                      travellerAndCabinClass.child));

                          if (result != null) {
                            seatController.selectedSeats
                                .assignAll(result.toList());
                          }
                        },
                        child: Text('ADD'),
                      ),
                    ],
                  ),

                  Container(
                    width: screenWidth(context),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 16),

                            if (travellerAndCabinClass.adult > 0)
                              ShowAdultChildInfantTravellerWidget(
                                  adults: flightController.adults,
                                  children: flightController.children,
                                  infants: flightController.infants,
                                  travellerCount: travellerAndCabinClass.adult,
                                  travellerType: "adult",
                                  fareQuoteResults:
                                      fareQuote.response.results),

                            if (travellerAndCabinClass.child > 0)
                              ShowAdultChildInfantTravellerWidget(
                                  adults: flightController.adults,
                                  children: flightController.children,
                                  infants: flightController.infants,
                                  travellerCount: travellerAndCabinClass.child,
                                  travellerType: "child",
                                  fareQuoteResults:
                                      fareQuote.response.results),

                            if (travellerAndCabinClass.infant > 0)
                              ShowAdultChildInfantTravellerWidget(
                                  adults: flightController.adults,
                                  children: flightController.children,
                                  infants: flightController.infants,
                                  travellerCount: travellerAndCabinClass.infant,
                                  travellerType: "infant",
                                  fareQuoteResults:
                                      fareQuote.response.results),
                            
                            SizedBox(height: 16),
                            Divider(height: 32, color: Colors.grey.shade300),
                            
                          ],
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 24),
              color: Colors.grey.shade200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    return Text(
                      "Total Price ₹${twoWayController.calculateTotalPrice().toStringAsFixed(0)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    );
                  }),
                  ElevatedButton(
                    onPressed: () {
                      _processBooking(context, twoWayController, resultModel);
                    },
                    child: Text('CONTINUE'),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  void _processBooking(BuildContext context,
      TwoWayFlightController twoWayController, ResultModel resultModel) {
    // Validation logic
    if (travellerAndCabinClass.adult != flightController.adults.length) {
      Get.snackbar(
        'Validation Error',
        'Please add all adults',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return;
    }

    if (travellerAndCabinClass.child != flightController.children.length) {
      Get.snackbar(
        'Validation Error',
        'Please add all children',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return;
    }

    if (travellerAndCabinClass.infant != flightController.infants.length) {
      Get.snackbar(
        'Validation Error',
        'Please add all adult infants',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 8,
      );
      return;
    }

    // Get the controller instance for form validation
    final controller = Get.put(RequiredInformationController());

    // Initialize controller with required fields (use departure fare quote for validation)
    final departureModel = departureResultModel;
    if (twoWayController.departureFareQuote.value != null &&
        departureModel != null) {
      controller.initializeWithRequiredFields(
        passportRequired: twoWayController.departureFareQuote.value!.response
                .results.isPassportRequiredAtBook ||
            twoWayController.departureFareQuote.value!.response.results
                .requiredFieldValidators.isPassportRequired,
        panRequired: twoWayController.departureFareQuote.value!.response.results
                .isPanRequiredAtBook ||
            twoWayController.departureFareQuote.value!.response.results
                .requiredFieldValidators.isPanRequired,
        gstRequired: twoWayController
            .departureFareQuote.value!.response.results.isGstMandatory,
      );
    }

    // Validate form fields directly
    if (!controller.validateFieldsDirectly()) {
      return;
    }

    List<Passenger> passengerList = [
      ...flightController.adults,
      ...flightController.children,
      ...flightController.infants,
    ];

    // Create passenger list for departure flight
    List<Passenger> departurePassengers = _getPassengerList(
        passengerList,
        twoWayController.departureFareQuote.value!,
        twoWayController.departureSsr.value!,
        controller,
        twoWayController.departureSelectedMeals,
        twoWayController.departureSelectedBaggage,
        twoWayController.departureSeatController.value);

    // Note: Return flight passenger list can be created if needed for separate booking

    // Create booking request for departure flight
    if (twoWayController.departureFareQuote.value == null ||
        twoWayController.departureSsr.value == null ||
        departureModel == null) {
      Get.snackbar('Validation Error', 'Flight details missing');
      return;
    }

    final isDepartureLcc =
        twoWayController.departureFareQuote.value!.response.results.isLCC;
    final departureBookRequest = isDepartureLcc
        ? BookLCCRequest(
            agentId: SharedPref.agentId,
            traceId: OneAndTwoWaySearchPage.traceId,
            resultIndex: twoWayController
                .departureFareQuote.value!.response.results.resultIndex,
            airlineCode: departureModel.segments[0].airline.airlineCode!,
            domestic: true,
            origin: departureModel.segments[0].origin.airport.airportCode!,
            destination: departureModel
                .segments[departureModel.segments.length - 1]
                .destination
                .airport
                .airportCode!,
            journeyDate: convertToDateOnly(
                departureModel.segments[0].origin.depTime ?? ""),
            isPriceChangeAccepted: true,
            passengers: departurePassengers,
            isLCC: true,
            responseType: SharedPref.RESPONSE_TYPE)
        : BookNonLCCRequest(
            agentId: SharedPref.agentId,
            traceId: OneAndTwoWaySearchPage.traceId,
            resultIndex: twoWayController
                .departureFareQuote.value!.response.results.resultIndex,
            airlineCode: departureModel.segments[0].airline.airlineCode!,
            domestic: true,
            origin: departureModel.segments[0].origin.airport.airportCode!,
            destination: departureModel
                .segments[departureModel.segments.length - 1]
                .destination
                .airport
                .airportCode!,
            journeyDate: convertToDateOnly(
                departureModel.segments[0].origin.depTime ?? ""),
            isPriceChangeAccepted: true,
            passengers: _mapToNonLccPassengers(departurePassengers),
            responseType: SharedPref.RESPONSE_TYPE);

    // Create booking request for return flight
    BookLCCRequest? returnBookRequest;
    BookNonLCCRequest? returnBookNonLccRequest;
    final returnModel = returnResultModel;
    if (twoWayController.returnFareQuote.value != null &&
        returnModel != null) {
      // Create passenger list for return flight
      List<Passenger> returnPassengers = _getPassengerList(
          passengerList,
          twoWayController.returnFareQuote.value!,
          twoWayController.returnSsr.value!,
          controller,
          twoWayController.returnSelectedMeals,
          twoWayController.returnSelectedBaggage,
          twoWayController.returnSeatController.value);

      final isReturnLcc =
          twoWayController.returnFareQuote.value!.response.results.isLCC;
      if (isReturnLcc) {
        returnBookRequest = BookLCCRequest(
          agentId: SharedPref.agentId,
          traceId: OneAndTwoWaySearchPage.traceId,
          resultIndex: twoWayController
              .returnFareQuote.value!.response.results.resultIndex,
          airlineCode: returnModel.segments[0].airline.airlineCode!,
          domestic: true,
          origin: returnModel.segments[0].origin.airport.airportCode!,
          destination: returnModel
              .segments[returnModel.segments.length - 1]
              .destination
              .airport
              .airportCode!,
          journeyDate: convertToDateOnly(
              returnModel.segments[0].origin.depTime ?? ""),
          isPriceChangeAccepted: true,
          passengers: returnPassengers,
          isLCC: true,
          responseType: SharedPref.RESPONSE_TYPE,
        );
      } else {
        returnBookNonLccRequest = BookNonLCCRequest(
          agentId: SharedPref.agentId,
          traceId: OneAndTwoWaySearchPage.traceId,
          resultIndex: twoWayController
              .returnFareQuote.value!.response.results.resultIndex,
          airlineCode: returnModel.segments[0].airline.airlineCode!,
          domestic: true,
          origin: returnModel.segments[0].origin.airport.airportCode!,
          destination: returnModel
              .segments[returnModel.segments.length - 1]
              .destination
              .airport
              .airportCode!,
          journeyDate: convertToDateOnly(
              returnModel.segments[0].origin.depTime ?? ""),
          isPriceChangeAccepted: true,
          passengers: _mapToNonLccPassengers(returnPassengers),
          responseType: SharedPref.RESPONSE_TYPE,
        );
      }
    }

    // Navigate to payment with total price
    final totalPrice = twoWayController.calculateTotalPrice();
    final bool? returnLcc = returnBookRequest != null
        ? true
        : (returnBookNonLccRequest != null ? false : null);

    // Check if user is logged in before navigating to payment
    final userProfileController = Get.find<UserProfileDataController>();
    if (userProfileController.userId.isNotEmpty) {
      // Navigate to Main Payment Screen
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => MainPaymentScreen(
                  bookingRequest: departureBookRequest,
                  bookingType: BookingType.flight,
                  totalAmount: totalPrice,
                  returnBookLccRequest: returnBookRequest,
                  returnBookNonLccRequest: returnBookNonLccRequest,
                  returnLcc: returnLcc,
                )),
      );
    } else {
      // Navigate to login screen if user is not logged in
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => EmailPhoneVerifyScreen()),
      );
    }
    
    // Alternative: Use Razorpay (commented out)
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //       builder: (context) => RazorpayIntegration(
    //             price: totalPrice,
    //             bookLccRequest: departureBookRequest,
    //             // Use departure as primary
    //             lcc: departureModel.isLCC,
    //             returnBookLccRequest: returnBookRequest,
    //             // Optional return flight
    //             returnLcc: returnModel?.isLCC,
    //           )),
    // );
  }






  List<SimpleSsr>? _simpleSsrList(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return [SimpleSsr(code: value, description: value)];
  }

  List<NonLccPassenger> _mapToNonLccPassengers(List<Passenger> passengers) {
    return passengers
        .map((p) => NonLccPassenger(
              paxType: p.paxType,
              title: p.title,
              firstName: p.firstName,
              lastName: p.lastName,
              dateOfBirth: p.dateOfBirth,
              gender: p.gender,
              fare: p.fare,
              meal: _simpleSsrList(p.mealPreference),
              seat: _simpleSsrList(p.seatPreference),
              passportNo: p.passportNo ?? p.passportNumber,
              passportExpiry: p.passportExpiry ?? p.passportExpiryDate,
              addressLine1: p.addressLine1,
              addressLine2: p.addressLine2,
              city: p.city,
              countryCode: p.countryCode,
              nationality: p.nationality,
              cellCountryCode: p.cellCountryCode,
              contactNo: p.contactNo,
              email: p.email,
              isLeadPax: p.isLeadPax,
              ffAirlineCode: p.frequentFlyerAirline,
              ffNumber: p.frequentFlyerNumber,
              gstNumber: p.gstNumber,
              gstCompanyName: p.gstCompanyName,
              gstCompanyEmail: p.gstCompanyEmail,
              gstCompanyContactNumber: p.gstCompanyContactNumber,
              gstCompanyAddress: p.gstCompanyAddress,
            ))
        .toList();
  }

  List<Passenger> _getPassengerList(
      List<Passenger> passengerList,
      FareQuote.FareQuoteResponse fareQuoteResponse,
      SSR.SsrResponse ssrResponse,
      RequiredInformationController controller,
      RxList<SSR.MealDynamicModel> selectedMeals,
      RxList<SSR.BaggageModel> selectedBaggage,
      SeatSelectionController? seatController) {
    return passengerList.asMap().entries.map((entry) {
      final index = entry.key;
      final passenger = entry.value;
      final bool isLeadPax = index == 0;

      final basePassenger = Passenger(
        paxType: passenger.paxType,
        title: passenger.title,
        firstName: passenger.firstName,
        lastName: passenger.lastName,
        dateOfBirth: passenger.dateOfBirth,
        gender: passenger.gender,
        fare: Fare(
          baseFare: calculatePassengerFare(
              fareQuoteResponse, passenger.paxType, 'baseFare'),
          tax: calculatePassengerFare(
              fareQuoteResponse, passenger.paxType, 'tax'),
          yqTax: calculatePassengerFare(
              fareQuoteResponse, passenger.paxType, 'yqTax'),
          additionalTxnFeeOfrd: 0,
          additionalTxnFeePub: 0,
          airTransFee: 0,
          transactionFee: 0,
        ),
        baggage: selectedBaggage.isNotEmpty
            ? (index < selectedBaggage.length ? [selectedBaggage[index]] : [])
            : null,
        mealDynamic: selectedMeals.isNotEmpty
            ? (index < selectedMeals.length ? [selectedMeals[index]] : [])
            : null,
        seatDynamic: (seatController != null &&
            seatController.selectedSeats.isNotEmpty &&
            index < seatController.selectedSeats.length)
            ? [
          SeatDynamicRequest.fromSeat(
              seatController.selectedSeats[index])
        ]
            : passenger.seatDynamic,
        addressLine1: "New Delhi",
        addressLine2: passenger.addressLine2,
        city: passenger.city,
        countryCode: "IN",
        nationality: "India",
        cellCountryCode: "+91",
        contactNo: passenger.contactNo,
        email: passenger.email,
        isLeadPax: isLeadPax,
        passportNo: passenger.passportNo ?? passenger.passportNumber,
        passportIssue:
            passenger.passportIssue ?? passenger.passportIssuingCountry,
        passportExpiry:
            passenger.passportExpiry ?? passenger.passportExpiryDate,
        gstCompanyEmail: passenger.gstCompanyEmail,
        gstCompanyContactNumber: passenger.gstCompanyContactNumber,
        mealPreference: passenger.mealPreference,
        seatPreference: passenger.seatPreference,
        specialRequest: passenger.specialRequest,
        frequentFlyerNumber: passenger.frequentFlyerNumber,
        frequentFlyerAirline: passenger.frequentFlyerAirline,
      );

      if (isLeadPax) {
        return controller.updatePassengerWithFormData(basePassenger);
      }
      return basePassenger;
    }).toList();
  }

}
