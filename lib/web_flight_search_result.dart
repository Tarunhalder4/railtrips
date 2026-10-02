import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/FlightScreens/traveller_selection_page.dart';
import 'package:makeyourtripapp/ResponsiveUI/CommanWedget/comman_wedget.dart';
import 'package:makeyourtripapp/custom_container.dart';
import 'package:makeyourtripapp/user_profile_edit_page_web.dart';
import 'package:makeyourtripapp/web_widget.dart';
import 'Constants/images.dart';
import 'FlightScreens/flight_helper.dart';
import 'Model/RequestModel/flight_search_request.dart';
import 'Model/ResponseModel/response_model.dart';
import 'Screens/Utills/UtillsFunction/utills.dart';
import 'Utils/shared_pref.dart';
import 'flight_item.dart';

class WebFlightSearchResult extends StatelessWidget {
  RxDouble currentValue = 200.0.obs;
  RxList<List<ResultModel>> data = <List<ResultModel>>[].obs;
  int totalFlightCount = 0;
  List<ResultModel> response = [];

  List<FilterModelWeb> selectedFilters = [];

  String tripType = "One Way";
  String fromCity = "New Delhi, India";
  String toCity = "Bengaluru, India";
  String? departureDate = "Thu, Feb 6, 2025";
  String? returnDate;
  String passengerClass = "1 Adult, Economy/Premium";
  String fareType = "Regular";

  final ScrollController _scrollControllerMain = ScrollController();
  final ScrollController _scrollControllerFilter = ScrollController();
  final ScrollController _scrollControllerResult = ScrollController();
  final RxDouble _appBarHeight = 70.0.obs;

  @override
  Widget build(BuildContext context) {
    _setupScrollListener();
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Web Page',
        home: Material(
          child: Scrollbar(
              thumbVisibility: true,
              controller: _scrollControllerMain,
              child: SingleChildScrollView(
                  controller: _scrollControllerMain,
                  child: LayoutBuilder(builder: (context, constraints) {
                    bool isMobile = constraints.maxWidth < 800;

                    return Column(
                      children: [
                        Obx(
                          () => AnimatedContainer(
                            duration: const Duration(milliseconds: 100),
                            height: _appBarHeight.value,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Left-side logo and menu
                                        Expanded(
                                          // Ensures the left side takes appropriate space
                                          flex: isMobile
                                              ? 2
                                              : 6, // Adjust flex dynamically
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  height: 40,
                                                  width: 100,
                                                  child: Image.asset(
                                                      makeMyTripLogo),
                                                ),
                                                if (!isMobile &&
                                                    !(_appBarHeight.value ==
                                                        0)) ...[
                                                  SizedBox(width: 20),
                                                  menuItemsWidget(), // Use a separate method for items
                                                ]
                                              ],
                                            ),
                                          ),
                                        ),

                                        // Right-side login/register or user info
                                        Expanded(
                                          // Ensures the right side takes appropriate space
                                          flex: 2,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: FutureBuilder<
                                                Map<String, dynamic>?>(
                                              future: SharedPref
                                                  .getUserData(), // Fetch user data
                                              builder: (context, snapshot) {
                                                if (snapshot.connectionState ==
                                                    ConnectionState.waiting) {
                                                  return CircularProgressIndicator(); // Show loader while fetching data
                                                } else if (snapshot.hasData &&
                                                    snapshot.data != null) {
                                                  // Extract email from the response
                                                  String? email =
                                                      snapshot.data!["email"];

                                                  return email != null
                                                      ? Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      8),
                                                          child: Row(
                                                            children: [
                                                              Flexible(
                                                                // Prevent text overflow
                                                                child: Text(
                                                                  "Hi $email",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .bodySmall,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  width: 12),
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  print(
                                                                      "press");
                                                                  Get.to(
                                                                      UserProfileEditPageWeb());
                                                                },
                                                                child: Text(
                                                                    "Update"),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      : Text("Email not found");
                                                } else {
                                                  return Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: loginButton(context),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        /////////////////////// search flight
                        Padding(
                          padding: EdgeInsets.all(1),
                          child: Container(
                            child: Wrap(
                              spacing: 10.0, // Horizontal space between items
                              runSpacing: 10.0, // Vertical space when wrapping
                              alignment: WrapAlignment.start,
                              children: [
                                FlightInputOneItem(
                                    150, "From", "New Delhi, India"),
                                SizedBox(
                                  width: 10,
                                ),
                                // Center(child: Icon(Icons.compare_arrows, size: 30, color: Colors.grey)),
                                FlightInputOneItem(150, "To", "Mumbai,India"),
                                SizedBox(
                                  width: 10,
                                ),
                                FlightInputOneItem(
                                    150, "Depart", "Thu,Feb6,2025"),
                                SizedBox(
                                  width: 10,
                                ),
                                FlightInputOneItem(
                                    150, "Return", "Select Return"),
                                SizedBox(
                                  width: 10,
                                ),
                                FlightInputOneItem(200, "Passenger&Class",
                                    "1Adult,Economy/permit"),
                                SizedBox(
                                  width: 10,
                                ),
                                FlightInputOneItem(80, "Tripe Type", "One Way"),
                                SizedBox(
                                  width: 10,
                                ),
                                searchButton(),
                                SizedBox(
                                  width: 10,
                                ),

                                if (isMobile) ...[
                                  InkWell(
                                    onTap: () {
                                      showCustomFilterDialog(context);
                                      //filterWidget();
                                    },
                                    child: Image.asset(
                                      filterIcon,
                                      height: 35,
                                      width: 35,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                ],

                                Image.asset(
                                  sortingIcon,
                                  height: 35,
                                  width: 35,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 980,
                          width: screenWidth(context) - 20,
                          child: Row(
                            children: [
                              ///////////////////// filter
                              if (!isMobile) ...[
                                filterWidget(),
                              ],

                              SizedBox(
                                width: 20,
                              ),

                              Expanded(
                                  child: CustomContainer(
                                height: 960,
                                color: Colors.blue,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      child: SelectFlight(),
                                    ),
                                    // Container(
                                    //   child:
                                    //       FutureBuilder<Map<String, dynamic>>(
                                    //     future:
                                    //     readJsonFromAssets(),
                                    //
                                    //     // ApiCalling.flightSearch(FlightSearchRequest(
                                    //     //   originCity: "DEL",
                                    //     //   destinationCity: "DXB",
                                    //     //   journeyDate: "2025-01-28 00:00:00",
                                    //     //   returnDate: "",
                                    //     //   flightTime: "00:00:00",
                                    //     //   journeyType: 1,
                                    //     //   directFlight: false,
                                    //     //   oneStopFlight: false,
                                    //     //   cabinClass: 1,
                                    //     //   adult: 1,
                                    //     //   child: 0,
                                    //     //   infant: 0,
                                    //     //   preferredAirline: null,
                                    //     //   sourcesAirline: null,
                                    //     //   fareType: 2,
                                    //     // )),
                                    //
                                    //     // ApiCalling.flightSearch(FlightSearchRequest(
                                    //     //   originCity: "${travellerDetail.depAirport.airportCode}",
                                    //     //   destinationCity: "${travellerDetail.arrAirport.airportCode}",
                                    //     //   // journeyDate: "2025-01-28 00:00:00",
                                    //     //   journeyDate: travellerDetail.dateTime.month < 10 ? "${travellerDetail.dateTime.year}-0${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00" : "${travellerDetail.dateTime.year}-${travellerDetail.dateTime.month}-${travellerDetail.dateTime.day} 00:00:00",
                                    //     //   returnDate: "",
                                    //     //   flightTime: "00:00:00",
                                    //     //   journeyType: 1,
                                    //     //   directFlight: false,
                                    //     //   oneStopFlight: false,
                                    //     //   cabinClass:  getCabinClassCode(travellerDetail.travellerAndCabinClass.cabinClass),
                                    //     //   adult: travellerDetail.travellerAndCabinClass.adult,
                                    //     //   child: travellerDetail.travellerAndCabinClass.child,
                                    //     //   infant: travellerDetail.travellerAndCabinClass.infant,
                                    //     //   preferredAirline: null,
                                    //     //   sourcesAirline: null,
                                    //     //   fareType: 2,
                                    //     // )),
                                    //
                                    //     builder: (context, snapshot) {
                                    //       if (snapshot.connectionState ==
                                    //           ConnectionState.waiting) {
                                    //         return Center(
                                    //             child:
                                    //                 CircularProgressIndicator());
                                    //       } else if (snapshot.hasError) {
                                    //         return Center(
                                    //             child: Text(
                                    //                 'Error: ${snapshot.error}'));
                                    //       } else if (snapshot.hasData) {
                                    //         // print("${snapshot.data?["Response"]}");
                                    //         ResponseModel responseModel =
                                    //             ResponseModel.fromJson(
                                    //                 snapshot.data?["Response"]);
                                    //         response =
                                    //             responseModel.results?[0] ?? [];
                                    //
                                    //         data.value = groupingFlight(
                                    //             shortByTime(response) ?? []);
                                    //         totalFlightCount = data.length;
                                    //
                                    //         // var data1 = groupingFlight(data);
                                    //
                                    //         return Obx(() => Expanded(
                                    //               child: ListView.builder(
                                    //                   controller:
                                    //                       _scrollControllerResult,
                                    //                   padding: EdgeInsets.only(
                                    //                       bottom: 200),
                                    //                   itemCount: data.length,
                                    //                   itemBuilder:
                                    //                       (context, index) {
                                    //                     return FlightItem(
                                    //                         data: data[index], travellerAndCabinClass:TravellerAndCabinClass(adult: 1, child: 0, infant: 0, cabinClass:""),);
                                    //                   }),
                                    //             ));
                                    //       } else {
                                    //         return Center(
                                    //             child:
                                    //                 Text('No data available'));
                                    //       }
                                    //     },
                                    //   ),
                                    // )
                                  ],
                                ),
                              )),
                            ],
                          ),
                        ),
                      ],
                    );
                  }))),
        ));
  }

  void showCustomFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(padding: EdgeInsets.all(16.0), child: filterWidget()),
        );
      },
    );
  }

  Widget filterWidget() {
    return CustomContainer(
      height: 960,
      width: 300,
      color: Colors.blue,
      child: SingleChildScrollView(
        controller: _scrollControllerFilter,
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              color: Colors.white,
              width: 500,
              child: Column(
                children: [
                  SizedBox(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(1.0),
                    child: Column(children: [
                      getHeader("Applied Filter"),
                      SizedBox(
                        height: 8,
                      ),
                      getCostumeCheckBox(FilterVariables.nonStop, false.obs),
                      getCostumeCheckBox(FilterVariables.oneStop, false.obs),
                      getCostumeCheckBox(
                          FilterVariables.refundableFares, false.obs),
                      getCostumeCheckBox(
                          FilterVariables.lateDepartures, false.obs),
                      getCostumeCheckBox(
                          FilterVariables.afternoonDepartures, false.obs),
                      getCostumeCheckBox(
                          FilterVariables.morningDepartures, false.obs),
                      getCostumeCheckBox(
                          FilterVariables.earlyMorningDepartures, false.obs),
                      SizedBox(
                        height: 8,
                      ),
                      getHeader("One Way price"),
                      SizedBox(
                        height: 8,
                      ),
                      priceRange(currentValue),
                      SizedBox(
                        height: 8,
                      ),
                      getHeader("AirLines"),
                      SizedBox(
                        height: 8,
                      ),
                      getCostumeCheckBox("Air India", false.obs),
                      getCostumeCheckBox("Air India Express", false.obs),
                      getCostumeCheckBox("Akasa Air", false.obs),
                      getCostumeCheckBox("IndiGo", false.obs),
                      getCostumeCheckBox("SpiceJet", false.obs),
                      SizedBox(
                        height: 8,
                      ),
                      getHeader("Departure Form Delhi"),
                      SizedBox(
                        height: 8,
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              visualTime(sunrise, "Before 6AM"),
                              visualTime(sunny, "6AM to 12PM"),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              visualTime(sunset, "12PM to 6PM"),
                              visualTime(night, "After 6PM")
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      getHeader("Arrival form Mumbai"),
                      SizedBox(
                        height: 8,
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              visualTime(sunrise, "Before 6AM"),
                              visualTime(sunny, "6AM to 12PM"),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              visualTime(sunset, "12PM to 6PM"),
                              visualTime(night, "After 6PM")
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8,
                      ),
                    ]),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget menuItemsWidget() {
    return Wrap(
      // Wrap helps make items responsive
      spacing: 20,
      children: [
        menuItem(airplane),
        menuItem(bus),
        menuItem(cabs),
        menuItem(holidays),
        menuItem(hotel),
        menuItem(insurance),
        menuItem(train),
      ],
    );
  }

  void _setupScrollListener() {
    _scrollControllerResult.addListener(() {
      if (_scrollControllerResult.position.userScrollDirection ==
          ScrollDirection.reverse) {
        _appBarHeight.value = 0;
      } else if (_scrollControllerResult.position.userScrollDirection ==
          ScrollDirection.forward) {
        _appBarHeight.value = 70.0;
      }
    });
  }

  Widget FlightInputAllItem() {
    return Row(
      children: [
        FlightInputOneItem(80, "Tripe Type", "One Way"),
        SizedBox(
          width: 20,
        ),
        FlightInputOneItem(150, "From", "New Delhi, India"),
        SizedBox(
          width: 10,
        ),
        Center(child: Icon(Icons.compare_arrows, size: 30, color: Colors.grey)),
        SizedBox(
          width: 10,
        ),
        FlightInputOneItem(150, "To", "Mumbai,India"),
        SizedBox(
          width: 20,
        ),
        FlightInputOneItem(150, "Depart", "Thu,Feb6,2025"),
        SizedBox(
          width: 20,
        ),
        FlightInputOneItem(150, "Return", "Select Return"),
        SizedBox(
          width: 20,
        ),
        FlightInputOneItem(200, "Passenger&Class", "1Adult,Economy/permit"),
        SizedBox(
          width: 20,
        ),
        searchButton()
      ],
    );
  }

  Widget searchButton() {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 50,
        width: 100,
        decoration: BoxDecoration(
            color: Colors.grey,
            gradient: LinearGradient(
              colors: [
                Color(0xFF52b1fe),
                Color(0xFF085cf3),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(20)),
        child: Center(
            child: TextWidget("Search",
                color: Colors.white, fontSize: 15, bold: true)),
      ),
    );
  }

  Widget FlightInputOneItem(double width, String title, String name) {
    return Container(
      height: 50,
      width: width,
      decoration: BoxDecoration(
        color: Color(0xff1e2c39),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget(title, color: Color(0xff008cff), fontSize: 12, bold: true),
          SizedBox(height: 4),
          TextWidget(name, color: Colors.white, fontSize: 14, bold: true)
        ],
      ),
    );
  }

  Widget menuItem(String icon) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: SizedBox(
          height: 35,
          width: 35,
          child: Image.asset(icon),
        ),
      ),
    );
  }

  void appliedFilter(FilterModelWeb filters) {
    bool isSelected = selectedFilters.any((item) => item.tag == filters.tag);
    if (isSelected) {
      selectedFilters.removeWhere((item) => item.tag == filters.tag);
    } else {
      selectedFilters.add(filters);
    }

    List<ResultModel> resultModel = [];
    if (selectedFilters.isNotEmpty) {
      resultModel = filter(response,
              // airlineCode :  selectedFilters.contains('Refundable'),
              isNonStop:
                  getFilterValue1(selectedFilters, FilterVariables.nonStop),
              isRefundable: getFilterValue1(
                  selectedFilters, FilterVariables.refundableFares),
              // airlineCode: getFilterValue(selectedFilters, filters[index].tag),
              lateDepartures: getFilterValue1(
                  selectedFilters, FilterVariables.lateDepartures),
              morningDepartures: getFilterValue1(
                  selectedFilters, FilterVariables.morningDepartures),
              afternoonDepartures: getFilterValue1(
                  selectedFilters, FilterVariables.afternoonDepartures),
              earlyMorningDepartures: getFilterValue1(
                  selectedFilters, FilterVariables.earlyMorningDepartures)) ??
          [];

      data.value = groupingFlight(shortByTime(resultModel) ?? []);
    } else {
      data.value = groupingFlight(shortByTime(response) ?? []);
    }

    Fluttertoast.showToast(
      msg: "Item count is ${data.length}/$totalFlightCount ",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP, // TOP, CENTER, BOTTOM
      backgroundColor: Colors.grey,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  Widget getCostumeCheckBox(String header, RxBool isChecked) {
    //RxBool isChecked = false.obs;

    return SizedBox(
      height: 30,
      width: 200,
      child: Row(
        children: [
          SizedBox(
              height: 20,
              width: 20,
              child: Material(
                  child: Obx(
                () => Checkbox(
                  value: isChecked.value,
                  activeColor: Colors.blue, // Background color when checked
                  checkColor: Colors.white, // Tick color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  onChanged: (bool? value1) {
                    isChecked.value = value1 ?? false;
                    var filterModel =
                        FilterModelWeb(tag: header, value: value1);
                    appliedFilter(filterModel);
                  },
                ),
              ))),
          SizedBox(
            width: 10,
          ),
          TextWidget(header, bold: true)
        ],
      ),
    );
  }
}

class FlightTabController extends GetxController {
  var selectedIndex = 0.obs; // Observable variable to track selected tab
}

class SelectFlight extends StatelessWidget {
  final FlightTabController controller = Get.put(FlightTabController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: flights.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => TabBar(
                isScrollable: true,
                indicator: UnderlineTabIndicator(
                  borderSide:
                      BorderSide(width: 2.0, color: Colors.blue.shade50),
                  insets: EdgeInsets.symmetric(horizontal: 16.0),
                ),
                labelPadding: EdgeInsets.symmetric(horizontal: 8.0),
                tabs: List.generate(flights.length, (index) {
                  return tabItem(
                    flights[index]['route']!,
                    flights[index]['date']!,
                    isSelected: controller.selectedIndex.value == index,
                  );
                }),
                onTap: (index) {
                  controller.selectedIndex.value = index; // Update selected tab
                },
              )),
        ],
      ),
    );
  }
}

Widget tabItem(String title, String date, {bool isSelected = false}) {
  return Tab(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.blue.shade50 : Colors.black,
          ),
        ),
        SizedBox(height: 2),
        Text(
          date,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    ),
  );
}

// Flight Data
List<Map<String, String>> flights = [
  {"route": "DEL - CCU", "date": "03/03/2025"},
  {"route": "DEL - CCU", "date": "03/03/2025"},
  {"route": "BOM - IXB", "date": "03/03/2025"},
];

Widget visualTime(String image, String data) {
  return Container(
    height: 70,
    width: 70,
    margin: EdgeInsets.all(10), // Add margin for spacing
    padding: EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      gradient: LinearGradient(
        colors: [Color(0xFF4FA4EE), Color(0xFF1F79DC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomLeft,
      ),
      borderRadius: BorderRadius.circular(15), // Rounded corners
      boxShadow: [
        BoxShadow(
          color: Colors.black12, // Shadow color
          blurRadius: 8, // Softness of the shadow
          spreadRadius: 2, // How much the shadow spreads
          offset: Offset(0, 4), // Position of the shadow
        ),
      ],
    ),

    child: Padding(
      padding: EdgeInsets.all(2),
      child: Column(
        children: [
          SizedBox(
            height: 24,
            width: 24,
            child: Image.asset(image),
          ),
          SizedBox(
            height: 8,
          ),
          TextWidget(data, fontSize: 8, color: Colors.white)
        ],
      ),
    ),
  );
}

Widget priceRange(RxDouble currentValue) {
  return Material(
    child: SizedBox(
        height: 45,
        width: 200,
        child: Obx(
          () => Slider(
            value: currentValue.value,
            min: 200,
            max: 500,
            divisions: 100,
            label: currentValue.round().toString(),
            onChanged: (double value) {
              currentValue.value = value;
            },
          ),
        )),
  );
}

Widget getHeader(String header) {
  return Text(header,
      style: TextStyle(
          decoration: TextDecoration.none,
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold));
}
