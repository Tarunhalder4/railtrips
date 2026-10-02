import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/flight_search_controller.dart';
import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
import 'package:makeyourtripapp/FlightScreens/one_two_way_search_page.dart';

import '../../../../Utils/animated_page.dart';

class FlightSearchScreen extends StatelessWidget {
  FlightSearchScreen({Key? key}) : super(key: key);
  final FlightSearchTabController flightSearchTabController =
      Get.put(FlightSearchTabController());

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final height = screenHeight(context);
    final isTablet = width > 600;
    
    // Responsive header height
    final headerHeight = isTablet ? height * 0.28 : height * 0.25;
    // Responsive tab bar top position
    final tabBarTop = isTablet ? headerHeight * 0.95 : headerHeight * 0.87;
    // Responsive padding
    final horizontalPadding = isTablet ? 40.0 : 20.0;
    
    return Scaffold(
      body: Stack(
        children: [
          // Main Content Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section with Airplane Image
              Container(
                height: headerHeight,
                width: width,
                 decoration: BoxDecoration(
      image: DecorationImage(
      image: AssetImage(flightSearchTopImage),
      fit: BoxFit.cover,
      colorFilter: ColorFilter.mode(
        Theme.of(context).colorScheme.onPrimary
            .withOpacity(0.20),
        BlendMode.srcOver,
      ),
    ),
    ),
                child: Stack(
                  children: [
                    // Back Button
                    Positioned(
                      top: isTablet ? 50 : 40,
                      left: horizontalPadding,
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.all(isTablet ? 10 : 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: white,
                            size: isTablet ? 28 : 24,
                          ),
                        ),
                      ),
                    ),
                    // Title
                    Positioned(
                      top: isTablet ? 60 : 50,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Text(
                          "Flight Search",
                          style: TextStyle(
                            color: white,
                            fontSize: isTablet ? 36 : 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content Area with TabBarView
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(top: isTablet ? 60 : 50),
                  child: TabBarView(
                    controller: flightSearchTabController.controller,
                    children: [
                      AnimatedPage(
                         child: OneAndTwoWaySearchPage(1),
                      ),

                      AnimatedPage(
                        child: OneAndTwoWaySearchPage(2),
                      ),
                      // MultipleWaySearchPage(journeyType:3),
                    ],
                  ),
                ),
              ),

            ],
          ),
          
          // TabBar positioned over header
          Positioned(
            top: tabBarTop,
            left: horizontalPadding,
            right: horizontalPadding,
            child: Container(
              height: isTablet ? 55 : 50,
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(isTablet ? 12 : 8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TabBar(
                isScrollable: false,
                indicatorSize: TabBarIndicatorSize.label,
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 20 : 16,
                  vertical: isTablet ? 8 : 6,
                ),
                labelPadding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 24 : 16,
                ),
                tabs: flightSearchTabController.myTabs,
                unselectedLabelColor: Theme.of(context).primaryColor,
                labelStyle: TextStyle(
                  fontFamily: "PoppinsSemiBold",
                  fontSize: isTablet ? 16 : 14,
                ),
                unselectedLabelStyle: TextStyle(
                  fontFamily: "PoppinsMedium",
                  fontSize: isTablet ? 16 : 14,
                ),
                labelColor: Theme.of(context).colorScheme.secondary,
                controller: flightSearchTabController.controller,
                indicatorColor: Theme.of(context).colorScheme.secondary,
                indicatorWeight: 3,
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 3,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  insets: EdgeInsets.symmetric(
                    horizontal: isTablet ? 20 : 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
