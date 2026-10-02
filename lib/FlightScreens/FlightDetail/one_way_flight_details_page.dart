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
import 'package:makeyourtripapp/Model/ResponseModel/response_model.dart';
import '../../Constants/colors.dart';
import '../../Model/RequestModel/book_lcc_request.dart';
import '../../Model/ResponseModel/fare_quote_response.dart' as FareQuote;
import '../../Model/ResponseModel/ssr_response.dart' as SSR;
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/function.dart';
import '../../Controller/required_information_controller.dart';
import '../../Controller/data_source_controller.dart';
import '../../Controller/one_way_flight_controller.dart';
import '../../Utils/shared_pref.dart';
import '../one_two_way_search_page.dart';
import '../one_way_all_flights.dart';
import 'baggage_selection_screen.dart';
import 'section_card.dart';
import 'food_selection_screen.dart';
import 'seat_selection_screen.dart';
import 'utills.dart';

class FlightDetailsPage extends StatefulWidget {
  final ResultModel resultModel;
  final TravellerAndCabinClass travellerAndCabinClass;

  const FlightDetailsPage(
      {Key? key,
      required this.resultModel,
      required this.travellerAndCabinClass})
      : super(key: key);

  @override
  _FlightDetailsPageState createState() => _FlightDetailsPageState();
}

class _FlightDetailsPageState extends State<FlightDetailsPage> {
  late final DataSourceController dataSourceController;
  late final OneWayFlightController flightController;
  Future<Map<String, dynamic>>? _fareQuoteFuture;
  Future<Map<String, dynamic>>? _ssrFuture;
  Worker? _liveDataWorker;
  RxList<SSR.MealDynamicModel> selectedMeals = <SSR.MealDynamicModel>[].obs;
  RxList<SSR.BaggageModel> selectedBaggage = <SSR.BaggageModel>[].obs;
  final seatController = Get.put(SeatSelectionController());

  @override
  void initState() {
    super.initState();
    dataSourceController = Get.find<DataSourceController>();
    flightController = Get.put(OneWayFlightController());
    _initApiCalls();
    _liveDataWorker = ever(dataSourceController.useLiveData, (_) {
      _initApiCalls();
    });
  }

  void _initApiCalls() {
    final resultIndex = widget.resultModel.resultIndex;
    if (resultIndex == null || resultIndex.isEmpty) {
      setState(() {
        _fareQuoteFuture = null;
        _ssrFuture = null;
      });
      return;
    }

    final useLiveData = dataSourceController.useLiveData.value;
    final fareQuoteFuture = useLiveData
        ? FlightApi.fareQuote(OneAndTwoWaySearchPage.traceId, resultIndex)
        : readJsonQuoteFromAssets();

    setState(() {
      _fareQuoteFuture = fareQuoteFuture;
      _ssrFuture = null;
    });

    fareQuoteFuture.then((_) {
      final ssrFuture = useLiveData
          ? FlightApi.ssr(OneAndTwoWaySearchPage.traceId, resultIndex)
          : readJsonSsrFromAssets();
      if (mounted) {
        setState(() {
          _ssrFuture = ssrFuture;
        });
      }
    }).catchError((error) {
      // If fare quote fails, SSR should not be triggered
      if (mounted) {
        setState(() {
          _ssrFuture = Future.error(error);
        });
      }
    });
  }

  @override
  void dispose() {
    flightController.clear();
    seatController.clearSeat();
    _liveDataWorker?.dispose();
    super.dispose();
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
            : (ssrResponse.Baggage != null &&
                    ssrResponse.Baggage!.isNotEmpty &&
                    ssrResponse.Baggage![0].isNotEmpty
                ? null
                : null),
        mealDynamic: selectedMeals.isNotEmpty
            ? (index < selectedMeals.length ? [selectedMeals[index]] : [])
            : (ssrResponse.MealDynamic != null &&
                    ssrResponse.MealDynamic!.isNotEmpty &&
                    ssrResponse.MealDynamic![0].isNotEmpty
                ? null
                : null),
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

  String _safeTime(List<String>? parts, int index) {
    if (parts == null || parts.length <= index) {
      return "";
    }
    return parts[index];
  }

  @override
  Widget build(BuildContext context) {
    print("tarun detail fragment1");
    final resultModel = widget.resultModel;
    final travellerAndCabinClass = widget.travellerAndCabinClass;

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
                'Trip to ${resultModel.segments[0].destination.airport.cityName ?? ""}',
            color: Colors.white,
            fontSize: 15),
        //Text('Trip to New Delhi',),
        backgroundColor: Colors.blue.shade900,
      ),
      body: _fareQuoteFuture == null
          ? const Center(child: Text("Flight data unavailable"))
          : FutureBuilder<Map<String, dynamic>>(
              future: _fareQuoteFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Error: ${snapshot.error}",
                      textAlign: TextAlign.center,
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(child: Text("No data available"));
                } else {
                  final response = snapshot.data;
                  var fareQuoteResponse =
                      FareQuote.FareQuoteResponse.fromJson(response!);

                  if (_ssrFuture == null) {
                    return const Center(child: Text("SSR data not available"));
                  }

                  // Check required fields from fare quote response
                  return FutureBuilder<Map<String, dynamic>>(
                    future: _ssrFuture,
                    builder: (context, ssrSnapshot) {
                      if (ssrSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (ssrSnapshot.hasError) {
                        return Center(
                            child: Text(
                          "SSR Error: ${ssrSnapshot.error}",
                          textAlign: TextAlign.center,
                        ));
                      } else if (!ssrSnapshot.hasData ||
                          ssrSnapshot.data == null) {
                        return const Center(
                            child: Text("SSR data not available"));
                      } else {
                        final ssrResponse = SSR.SsrResponse.fromJson(
                            ssrSnapshot.data?['Response']!);

                        print(
                            "DEBUG: SeatController initialized with ${seatController.selectedSeats.length} seats");
                        RxDouble totalMealsPrice = 0.0.obs;
                        final originTimes = getDataTimeSeparated(
                            resultModel.segments[0].origin.depTime ?? "");
                        final destinationTimes = getDataTimeSeparated(
                            resultModel.segments[0].destination.arrTime);
                        final departureTimelineText =
                            '${_safeTime(originTimes, 0)} | ${_safeTime(originTimes, 1)} - ${_safeTime(destinationTimes, 1)} | ${formatDuration(resultModel.segments[0].duration)}';

                        return Stack(children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 52.0),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  // // Dynamic Required Fields Form
                                  // _buildDynamicRequiredFieldsForm(context, results),

                                  // Flight Details Section
                                  Container(
                                    width: screenWidth(context),
                                    color: Colors.blue.shade900,
                                    padding: EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          // 'IDR - DEL',
                                          '${resultModel.segments[0].origin.airport.airportCode ?? ""} - ${resultModel.segments[0].destination.airport.airportCode ?? ""}',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          departureTimelineText,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14),
                                        ),
                                        SizedBox(height: 8),
                                        // Text(
                                        //   'Economy > SAVER',
                                        //   style: TextStyle(
                                        //       color: Colors.white70, fontSize: 14),
                                        // ),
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
                                        trailing: Text(resultModel.segments[0].cabinBaggage ?? ""),
                                      ),
                                      ListTile(
                                        leading: Icon(Icons.luggage),
                                        title: Text('Check-in bag'),
                                        trailing: Text(resultModel.segments[0].baggage ?? ""),
                                      ),
                                      Text("Extra Baggage"),
                                      Obx(() {
                                        if (selectedBaggage.isEmpty) {
                                          return Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Text(
                                                "No Extra Baggage selected"),
                                          );
                                        } else {
                                          return ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: selectedBaggage.length,
                                            itemBuilder: (context, index) {
                                              final baggage =
                                                  selectedBaggage[index];
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        "${baggage.weight} Kgs"),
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
                                                selectedBaggage:
                                                    selectedBaggage,
                                                totalNumberOfPerson:
                                                    travellerAndCabinClass
                                                            .adult +
                                                        travellerAndCabinClass
                                                            .child));
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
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
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: selectedMeals.length,
                                            itemBuilder: (context, index) {
                                              final meal = selectedMeals[index];
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "${meal.airlineDescription.split(" ").take(4).join("")}...",
                                                    ),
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
                                            await Get.to(() =>
                                                FoodSelectionScreen(
                                                  ssrResponse: ssrResponse,
                                                  selectedMeals: selectedMeals,
                                                  totalNumberOfPerson:
                                                      travellerAndCabinClass
                                                              .adult +
                                                          travellerAndCabinClass
                                                              .child,
                                                ));

                                            totalMealsPrice.value = 0.0;
                                            for (var meal in selectedMeals) {
                                              totalMealsPrice.value =
                                                  totalMealsPrice.value +
                                                      meal.price;
                                            }
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('ADD'),
                                              Obx(
                                                () => Text("$totalMealsPrice"),
                                              )
                                            ],
                                          )),
                                    ],
                                  ),

                                  // Seats Section
                                  SectionCard(
                                    title: 'Selects Seats',
                                    children: [
                                      Obx(() {
                                        if (seatController
                                            .selectedSeats.isEmpty) {
                                          return Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Text("No seat selected"),
                                          );
                                        } else {
                                          return ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: seatController
                                                .selectedSeats.length,
                                            itemBuilder: (context, index) {
                                              final seat = seatController
                                                  .selectedSeats[index];
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "${seat.code}",
                                                    ),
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
                                          final result = await Get.to(() =>
                                              SeatSelectionScreen(
                                                  ssrResponse: ssrResponse,
                                                  seatController:
                                                      seatController,
                                                  totalNumberOfPerson:
                                                      travellerAndCabinClass
                                                              .adult +
                                                          travellerAndCabinClass
                                                              .child));

                                          if (result != null) {
                                            // Update the seat controller with selected seats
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 16),
                                            if (travellerAndCabinClass.adult >
                                                0)
                                              ShowAdultChildInfantTravellerWidget(
                                                  //  users: users,
                                                  adults:
                                                      flightController.adults,
                                                  children:
                                                      flightController.children,
                                                  infants:
                                                      flightController.infants,
                                                  travellerCount:
                                                      travellerAndCabinClass
                                                          .adult,
                                                  travellerType: "adult",
                                                  fareQuoteResults:
                                                      fareQuoteResponse
                                                          .response.results),
                                            if (travellerAndCabinClass.child >
                                                0)
                                              ShowAdultChildInfantTravellerWidget(
                                                  //  users: users,
                                                  adults:
                                                      flightController.adults,
                                                  children:
                                                      flightController.children,
                                                  infants:
                                                      flightController.infants,
                                                  travellerCount:
                                                      travellerAndCabinClass
                                                          .child,
                                                  travellerType: "child",
                                                  fareQuoteResults:
                                                      fareQuoteResponse
                                                          .response.results),
                                            if (travellerAndCabinClass.infant >
                                                0)
                                              ShowAdultChildInfantTravellerWidget(
                                                  //  users: users,
                                                  adults:
                                                      flightController.adults,
                                                  children:
                                                      flightController.children,
                                                  infants:
                                                      flightController.infants,
                                                  travellerCount:
                                                      travellerAndCabinClass
                                                          .infant,
                                                  travellerType: "infant",
                                                  fareQuoteResults:
                                                      fareQuoteResponse
                                                          .response.results),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Price and Continue Button Section
                          Positioned(
                            bottom: 0.1,
                            child: Container(
                              width: screenWidth(context),
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 24),
                              color: Colors.grey.shade200,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() => Text(
                                        "₹ ${calculateOneWayTotalPrice(fareQuoteResponse, selectedMeals, selectedBaggage, seatController.totalSeatPrice()).toStringAsFixed(0)}",
                                        style: TextStyle(fontSize: 18),
                                        textAlign: TextAlign.center,
                                      )),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (travellerAndCabinClass.adult !=
                                          flightController.adults.length) {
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

                                      if (travellerAndCabinClass.child !=
                                          flightController.children.length) {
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

                                      if (travellerAndCabinClass.infant !=
                                          flightController.infants.length) {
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
                                      final controller = Get.put(
                                          RequiredInformationController());

                                      // Initialize controller with required fields
                                      controller.initializeWithRequiredFields(
                                        passportRequired: fareQuoteResponse
                                                .response
                                                .results
                                                .isPassportRequiredAtBook ||
                                            fareQuoteResponse
                                                .response
                                                .results
                                                .requiredFieldValidators
                                                .isPassportRequired,
                                        panRequired: fareQuoteResponse.response
                                                .results.isPanRequiredAtBook ||
                                            fareQuoteResponse
                                                .response
                                                .results
                                                .requiredFieldValidators
                                                .isPanRequired,
                                        gstRequired: fareQuoteResponse
                                            .response.results.isGstMandatory,
                                      );

                                      // Validate form fields directly
                                      if (!controller
                                          .validateFieldsDirectly()) {
                                        return;
                                      }

                                      print(
                                          "tarun check requiredFieldValidators ${fareQuoteResponse.response.results.requiredFieldValidators.toJson()}");
                                      // Comprehensive validation for all required fields
                                      if (!validateRequiredFields(
                                        fareQuoteResponse.response.results,
                                        selectedMeals,
                                        selectedBaggage,
                                        seatController.totalSeatPrice(),
                                        // Pass actual form values from controller
                                        panNumber: controller.panNumber.value,
                                        passportNumber:
                                            controller.passportNumber.value,
                                        passportExpiryDate:
                                            controller.passportExpiryDate.value,
                                        gstNumber: controller.gstNumber.value,
                                        dateOfBirth: null,
                                        // This would need to be added to controller if required
                                        gender:
                                            null, // This would need to be added to controller if required
                                      )) {
                                        return;
                                      }

                                      List<Passenger> passengerList = [
                                        ...flightController.adults,
                                        ...flightController.children,
                                        ...flightController.infants,
                                      ];

                                      // Use the same controller instance that was used for validation
                                      List<Passenger> passengers =
                                          _getPassengerList(
                                              passengerList,
                                              fareQuoteResponse,
                                              ssrResponse,
                                              controller,
                                              selectedMeals,
                                              selectedBaggage,
                                              seatController);

                                      final isLcc =
                                          fareQuoteResponse.response.results.isLCC;
                                      final bookingRequest = isLcc
                                          ? BookLCCRequest(
                                              agentId: SharedPref.agentId,
                                              traceId: OneAndTwoWaySearchPage.traceId,
                                              resultIndex: fareQuoteResponse
                                                  .response.results.resultIndex,
                                              airlineCode: resultModel.segments[0]
                                                      .airline.airlineCode ??
                                                  "",
                                              domestic: true,
                                              origin: resultModel.segments[0]
                                                      .origin.airport.airportCode ??
                                                  "",
                                              destination: resultModel
                                                      .segments[
                                                          resultModel.segments.length -
                                                              1]
                                                      .destination
                                                      .airport
                                                      .airportCode ??
                                                  "",
                                              journeyDate: convertToDateOnly(
                                                  resultModel
                                                          .segments[0]
                                                          .origin
                                                          .depTime ??
                                                      ""),
                                              isPriceChangeAccepted: true,
                                              passengers: passengers,
                                              isLCC: true,
                                              responseType:
                                                  SharedPref.RESPONSE_TYPE)
                                          : BookNonLCCRequest(
                                              agentId: SharedPref.agentId,
                                              traceId: OneAndTwoWaySearchPage.traceId,
                                              resultIndex: fareQuoteResponse
                                                  .response.results.resultIndex,
                                              airlineCode: resultModel.segments[0]
                                                      .airline.airlineCode ??
                                                  "",
                                              domestic: true,
                                              origin: resultModel.segments[0]
                                                      .origin.airport.airportCode ??
                                                  "",
                                              destination: resultModel
                                                      .segments[
                                                          resultModel.segments.length -
                                                              1]
                                                      .destination
                                                      .airport
                                                      .airportCode ??
                                                  "",
                                              journeyDate: convertToDateOnly(
                                                  resultModel
                                                          .segments[0]
                                                          .origin
                                                          .depTime ??
                                                      ""),
                                              isPriceChangeAccepted: true,
                                              passengers:
                                                  _mapToNonLccPassengers(passengers),
                                              responseType:
                                                  SharedPref.RESPONSE_TYPE);

                                      final totalPrice = calculateOneWayTotalPrice(
                                          fareQuoteResponse,
                                          selectedMeals,
                                          selectedBaggage,
                                          seatController.totalSeatPrice());
                                      
                                      // Check if user is logged in before navigating to payment
                                      final userProfileController = Get.find<UserProfileDataController>();
                                      if (userProfileController.userId.isNotEmpty) {
                                        // Navigate to Main Payment Screen
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  MainPaymentScreen(
                                                    bookingRequest: bookingRequest,
                                                    bookingType: BookingType.flight,
                                                    totalAmount: totalPrice,
                                                  )),
                                        );
                                      } else {
                                        // Navigate to login screen if user is not logged in
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  EmailPhoneVerifyScreen()),
                                        );
                                      }
                                      
                                      // Alternative: Use Razorpay (commented out)
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //       builder: (context) =>
                                      //           RazorpayIntegration(
                                      //             price: totalPrice,
                                      //             bookLccRequest: bookLCCRequest,
                                      //             lcc: resultModel.isLCC,
                                      //           )),
                                      // );
                                    },
                                    child: Text('CONTINUE'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ]);
                      }
                    },
                  );
                }
              },
            ),
    );
  }
}
