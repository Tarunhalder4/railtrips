import 'package:flutter/material.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import '../../BusScreens/bus_search_screen2.dart';
import '../../FlightScreens/flight_search_screen2.dart';
import '../../HotelScreen/hotel_search_screen2.dart';
import '../../TrainScreens/train_search_screen.dart';

class TabScreen extends StatelessWidget {
  const TabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: CommonTextWidget.PoppinsSemiBold(
              text: "Home",
              color: black2E2,
              fontSize: 18,
            ),
          ),
          bottom: TabBar(
            tabs: [
              Tab(
                  text: "Train",
                  icon: Image.asset(
                    STrains,
                    width: 35,
                    height: 35,
                  )),
              Tab(
                  text: "Flights",
                  icon: Image.asset(
                    SFlights,
                    width: 35,
                    height: 35,
                  )),
              Tab(
                  text: "Hotels",
                  icon: Image.asset(
                    SHotels,
                    width: 35,
                    height: 35,
                  )),
              Tab(
                  text: "Buses",
                  icon: Image.asset(
                    SBuses,
                    width: 35,
                    height: 35,
                  )),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: TrainSearchScreen()),
            Center(child: FlightSearchScreen()),
            Center(child: HotelSearchScreen()),
            Center(child: BusSearchScreen()),
          ],
        ),
      ),
    );
  }
}
