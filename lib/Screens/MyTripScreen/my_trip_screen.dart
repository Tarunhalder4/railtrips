import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/my_trip_controller.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import '../../BusScreens/MyTrips/bus_booking_report.dart';
import '../../FlightScreens/MyTrips/flight_booking_report.dart';
import '../../HotelScreens/MyTrips/hotel_booking_report.dart';

class MyTripScreen extends StatelessWidget {
  MyTripScreen({Key? key}) : super(key: key);

  static final String MY_BOOKING = "MY_BOOKING";
  static final String CONFIRMED = "Confirm";
  static final String UPCOMING = "UPCOMING";
  static final String CANCELLED = "Cancel";
  static final String COMPLETED = "COMPLETED";
  static final String UNSUCCESSFUL = "Failed";

  final MyTripTabController myTripTabController =
      Get.put(MyTripTabController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: black2E2, size: 24),
          padding: EdgeInsets.all(8),
        ),
        title: CommonTextWidget.PoppinsSemiBold(
          text: "My Trips",
          color: black2E2,
          fontSize: 18,
        ),
        // actions: [
        //   Padding(
        //     padding: EdgeInsets.only(bottom: 16, right: 24),
        //     child: SvgPicture.asset(arrowCounterClockwise),
        //   ),
        // ],
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          // Top TabBar for Bus/Flight selection
          Container(
            height: 50,
            width: Get.width,
            decoration: BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(
                  color: grey363.withOpacity(0.15),
                  blurRadius: 2,
                ),
              ],
            ),
            child: TabBar(
              padding: EdgeInsets.only(left: 24, right: 24),
              tabs: myTripTabController.vehicleTabs,
              unselectedLabelColor: grey5F5,
              labelStyle:
                  TextStyle(fontFamily: "PoppinsSemiBold", fontSize: 16),
              unselectedLabelStyle:
                  TextStyle(fontFamily: "PoppinsMedium", fontSize: 16),
              labelColor: redCA0,
              controller: myTripTabController.vehicleController,
              indicatorColor: redCA0,
              indicatorWeight: 3,
            ),
          ),
          SizedBox(height: 5),
          // Second TabBar for booking status
          Container(
            height: 45,
            width: Get.width,
            decoration: BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(
                  color: grey363.withOpacity(0.25),
                  blurRadius: 4,
                ),
              ],
            ),
            child: TabBar(
              isScrollable: true,
              padding: EdgeInsets.only(left: 24, bottom: 7, right: 10),
              tabs: myTripTabController.myTabs,
              unselectedLabelColor: grey5F5,
              labelStyle:
                  TextStyle(fontFamily: "PoppinsSemiBold", fontSize: 14),
              unselectedLabelStyle:
                  TextStyle(fontFamily: "PoppinsMedium", fontSize: 14),
              labelColor: redCA0,
              controller: myTripTabController.controller,
              indicatorColor: redCA0,
              indicatorWeight: 2.5,
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: myTripTabController.vehicleController,
              builder: (context, _) {
                final int vehicleIndex = myTripTabController.vehicleController.index;
                final bool isFlightTab = vehicleIndex == 0;
                final bool isBusTab = vehicleIndex == 1;
                final bool isHotelTab = vehicleIndex == 2;
                final filters = [
                  MyTripScreen.MY_BOOKING,
                  MyTripScreen.CONFIRMED,
                  MyTripScreen.UPCOMING,
                  MyTripScreen.CANCELLED,
                  MyTripScreen.COMPLETED,
                  MyTripScreen.UNSUCCESSFUL,
                ];

                String tabKey = 'flight';
                if (isBusTab) {
                  tabKey = 'bus';
                } else if (isHotelTab) {
                  tabKey = 'hotel';
                }

                return TabBarView(
                  key: ValueKey(tabKey),
                  controller: myTripTabController.controller,
                  children: filters
                      .map(
                        (status) {
                          if (isFlightTab) {
                            return FlightBookingReport(statusFilter: status);
                          } else if (isBusTab) {
                            return BusBookingReport(statusFilter: status);
                          } else {
                            return HotelBookingReport(statusFilter: status);
                          }
                        },
                      )
                      .toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
