import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/FlightController/FilghtWebController/scrolbar_controller.dart';
import 'package:makeyourtripapp/web_widget.dart';
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../CommanWedget/comman_wedget.dart';

class WebFlightSearch extends StatelessWidget {
  WebFlightSearch({super.key});
  RxInt specialFareIndex = 0.obs;
  final RxString _selectedOption = "One Way".obs;
  final ScrollbarController _scrollController = Get.put(ScrollbarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: ScrollbarTheme(
          data: ScrollbarThemeData(
            thumbColor:
                MaterialStateProperty.all(Colors.blue), // Scrollbar color
            trackColor:
                MaterialStateProperty.all(Colors.grey.shade300), // Track color
            trackBorderColor: MaterialStateProperty.all(
                Colors.grey.shade500), // Optional: Track border color
          ),
          child: Scrollbar(
            controller: _scrollController.scrollController,
            thumbVisibility: true, // Always show scrollbar
            trackVisibility: true, // Show scrollbar track
            thickness: 8.0, // Adjust thickness
            radius: Radius.circular(10), // Round edges

            child: SingleChildScrollView(
              controller: _scrollController.scrollController,
              scrollDirection: Axis.horizontal,
              child: Container(
                width: Get.width,
                height: screenHeight(context),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(sortAndFilterTopImage),
                    fit: BoxFit
                        .cover, // Ensures the image covers the entire screen
                  ),
                ),
                child: Stack(
                  children: [
                    ///////////// login Btn
                    Positioned(top: 20, right: 20, child: loginButton(context)),

                    ////////// container background
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 95, horizontal: 50),
                      child: Center(
                        child: Container(
                          height: screenHeight(context),
                          width: Get.width,
                          // margin: EdgeInsets.all(10),
                          // Add margin for spacing
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(15), // Rounded corners
                            gradient: LinearGradient(
                                colors: [Color(0XffC9D6FF), Color(0XffE2E2E8)],
                                begin: Alignment.topRight,
                                end: Alignment.bottomRight),
                          ),
                        ),
                      ),
                    ),

                    ////////////// menu  widget
                    Positioned(
                      top: screenHeight(context) / 12,
                      child: Center(
                        child: SizedBox(
                          width: Get.width,
                          child: Menu(),
                        ),
                      ),
                    ),

                    // /////////////////////// flight type selection
                    Positioned(
                      top: screenHeight(context) / 3.5,
                      child: SizedBox(
                        width: Get.width,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildRadioButton("One Way", _selectedOption),
                                  _buildRadioButton(
                                      "Round Trip", _selectedOption),
                                  _buildRadioButton(
                                      "Multi City", _selectedOption),
                                ],
                              ),
                              SizedBox(),
                              TextWidget(
                                  "Booking Internation and Domestic Flight",
                                  color: Colors.blue,
                                  fontSize: 18),
                            ]),
                      ),
                    ),

                    // /////////////// flight search widget
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 0, horizontal: 50),
                      child: Center(
                        child: SizedBox(
                            width: Get.width.w, child: FlightSearchCard()),
                      ),
                    ),

                    ///////////////// special fare flight
                    Positioned(
                        top: screenHeight(context) / 1.5,
                        left: 100,
                        child: SpecialFareWidget(specialFareIndex)),

                    ////////////////// search button
                    Positioned(
                        top: screenHeight(context) / 1.28,
                        right: (Get.width - 250) / 2,
                        child: searchButton()),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioButton(String value, RxString selectedOption) {
    return Row(
      children: [
        Obx(
          () => Radio(
            value: value,
            groupValue: selectedOption.value,
            onChanged: (Object? newValue) {
              selectedOption.value = newValue as String;
            },
            activeColor: Colors.blue,
          ),
        ),
        Obx(
          () => Text(
            value,
            style: TextStyle(
              fontWeight:
                  selectedOption == value ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        )
      ],
    );
  }


}

class MenuController1 extends GetxController {
  var selectedIndex = 0.obs;
}

class Menu extends StatelessWidget {
  late final MenuController1 controller;

  final List<Map<String, dynamic>> tabs = [
    {'icon': airplane, 'label': 'Flights'},
    {'icon': hotel, 'label': 'Hotels'},
    {'icon': holidays, 'label': 'Holiday\nPackages'},
    {'icon': train, 'label': 'Trains'},
    {'icon': bus, 'label': 'Buses'},
    {'icon': cabs, 'label': 'Cabs'},
    {'icon': insurance, 'label': 'Travel\nInsurance'},
  ];

  @override
  Widget build(BuildContext context) {
    if (Get.isRegistered<MenuController1>()) {
      controller = Get.find<MenuController1>();
    } else {
      controller = Get.put(MenuController1());
    }

    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 5,
                spreadRadius: 2,
                offset: Offset(4, 4)),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(tabs.length, (index) {
              return GestureDetector(
                onTap: () {
                  controller.selectedIndex.value = index;
                },
                child: Obx(() => Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: SizedBox(
                        child: Column(
                          children: [
                            SizedBox(
                              height: 40,
                              width: 40,
                              child: Image.asset(tabs[index]['icon']),
                            ),
                            SizedBox(height: 8),
                            Text(
                              textAlign: TextAlign.center,
                              tabs[index]['label'],
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  // Removes underline
                                  color: controller.selectedIndex.value == index
                                      ? Colors.blueAccent
                                      : Colors.black,
                                  fontWeight:
                                      controller.selectedIndex.value == index
                                          ? FontWeight.bold
                                          : FontWeight.bold,
                                  fontSize: 12),
                            ),
                            if (controller.selectedIndex.value == index)
                              Container(
                                margin: EdgeInsets.only(top: 5),
                                height: 3,
                                width: 30,
                                color: Colors.blueAccent,
                              ),
                          ],
                        ),
                      ),
                    )),
              );
            }),
          ),
        ),
      ),
    );
  }
}

Widget SpecialFareWidget(RxInt selectedIndex) {
  final List<Map<String, String>> fareOptions = [
    {"title": "Regular", "subtitle": "Regular fares"},
    {"title": "Student", "subtitle": "Extra discounts/baggage"},
    {"title": "Senior Citizen", "subtitle": "Up to ₹600 off"},
    {"title": "Armed Forces", "subtitle": "Up to ₹600 off"},
    {"title": "Doctor and Nurses", "subtitle": "Up to ₹600 off"},
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Column(
                children: [
                  Text("Select a special fare",
                      style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 12,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.green.shade400,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 5,
                              spreadRadius: 1,
                              offset: Offset(2, 2)),
                        ]),
                    child: Text("EXTRA SAVINGS",
                        style: TextStyle(
                            decoration: TextDecoration.none,
                            color: Colors.white,
                            fontSize: 8)),
                  ),
                ],
              ),
              SizedBox(
                width: 8,
              ),
              Row(
                children: List.generate(fareOptions.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      // setState(() {
                      selectedIndex.value = index;
                      // });
                    },
                    child: Obx(
                      () => Container(
                        margin: EdgeInsets.only(right: 10),
                        padding:
                            EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: selectedIndex == index
                                  ? Colors.blue
                                  : Colors.grey.shade300,
                              width: 0.5,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            color: selectedIndex == index
                                ? Colors.blue.shade50
                                : Colors.white,
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.4),
                                  blurRadius: 5,
                                  spreadRadius: 1,
                                  offset: Offset(2, 2)),
                            ]),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  size: 15,
                                  selectedIndex == index
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  color: selectedIndex == index
                                      ? Colors.blue
                                      : Colors.grey,
                                ),
                                SizedBox(width: 3),
                                Text(
                                  fareOptions[index]["title"]!,
                                  style: TextStyle(
                                    decoration: TextDecoration.none,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: selectedIndex == index
                                        ? Colors.blue
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2),
                            Text(
                              fareOptions[index]["subtitle"]!,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  fontSize: 10,
                                  color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          )),
    ],
  );
}

class FlightSearchCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                spreadRadius: 2,
                blurRadius: 10,
                offset: Offset(4, 4),
              ),
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            flightInfo(context, 'From', 'Delhi', 'DEL, Delhi Airport India'),
            SizedBox(
                width: 24.w,
                height: 24.h,
                child:
                    Icon(Icons.compare_arrows, size: 30, color: Colors.grey)),
            flightInfo(context, 'To', 'Bengaluru',
                'BLR, Bengaluru International Airport'),
            dateInfo(context, 'Departure', '1 Feb 25', 'Saturday'),
            returnInfo(context),
            passengerInfo(context, 'Travellers & Class', '1 Traveller',
                'Economy/Premium Economy'),
          ],
        ),
      ),
    );
  }

  Widget divider() {
    return Center(
      child: Container(
        width: 1,
        color: Colors.grey,
      ),
    );
  }

  Widget flightInfo(
      BuildContext context, String title, String city, String airport) {
    RxBool isHover = false.obs;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      //flex: 2,
      child: InkWell(
        onTap: () {},
        onHover: (val) {
          isHover.value = val;
        },
        child: Obx(
          () => Container(
            decoration: BoxDecoration(
                color: isHover.value ? Colors.blue.shade50 : Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20))),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // Shrink-wrap the Column
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium,
                  ),
                  SizedBox(height: 8),
                  Text(
                    city,
                    style: textTheme.headlineMedium,
                  ),
                  SizedBox(height: 6),
                  Text(
                    airport,
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget dateInfo(BuildContext context, String title, String date, String day) {
    RxBool isHover = false.obs;
    var textTheme = Theme.of(context).textTheme;
    return Expanded(
        flex: 1,
        child: InkWell(
            onTap: () {},
            onHover: (val) {
              isHover.value = val;
            },
            child: Obx(
              () => Container(
                color: isHover.value ? Colors.blue.shade50 : Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min, // Shrink-wrap the Column
                  children: [
                    Text(title, style: textTheme.bodyMedium),
                    SizedBox(height: 4),
                    Text(
                      date,
                      style: textTheme.headlineSmall,
                    ),
                    SizedBox(height: 4),
                    Text(
                      day,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            )));
  }

  Widget returnInfo(BuildContext context) {
    RxBool isHover = false.obs;
    var textTheme = Theme.of(context).textTheme;
    return Expanded(
      flex: 1,
      child: InkWell(
          onTap: () {},
          onHover: (val) {
            isHover.value = val;
          },
          child: Obx(
            () => Container(
              decoration: BoxDecoration(
                color: isHover.value ? Colors.blue.shade50 : Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // Shrink-wrap the Column
                children: [
                  Text(
                    "Return",
                    style: textTheme.bodyMedium,
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Tab to add",
                    style: textTheme.bodyMedium,
                  ),
                  Text(
                    "for bigger discount",
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          )),
    );
  }

  Widget passengerInfo(
      BuildContext context, String title, String count, String classType) {
    RxBool isHover = false.obs;
    var textTheme = Theme.of(context).textTheme;
    return Expanded(
      flex: 2,
      child: InkWell(
          onTap: () {},
          onHover: (val) {
            isHover.value = val;
          },
          child: Obx(
            () => Container(
              decoration: BoxDecoration(
                  color: isHover.value ? Colors.blue.shade50 : Colors.white,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20))),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min, // Shrink-wrap the Column
                  children: [
                    Text(title, style: textTheme.bodyMedium),
                    SizedBox(height: 6),
                    Text(
                      count,
                      style: textTheme.headlineSmall,
                    ),
                    SizedBox(height: 4),
                    Text(classType, style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
