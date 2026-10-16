// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:makeyourtripapp/Constants/colors.dart';
// import 'package:makeyourtripapp/Constants/images.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/AirportCabsScreens/cab_search_screen.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/DrawerScreen/drawer_screen.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/FlightBookScreen/FlightSearchScreen/flight_search_screen.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/HolidayPackagesScreen/holiday_packages_screen.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/OutStationCabsScreen/out_station_cab_screen.dart';
// import 'package:makeyourtripapp/Screens/HomeScreen/home_search_screen.dart';
// import 'package:makeyourtripapp/Screens/NotificationScreen/notification_screen.dart';
// import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
// import 'package:makeyourtripapp/Screens/Utills/lists_widget.dart';
// import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
// import 'package:makeyourtripapp/main.dart';
//
// import '../../BusScreens/bus_search_screen.dart';
// import '../../HotelScreen/hotel_search_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//   HomeScreen({Key? key}) : super(key: key);
//   final GlobalKey<ScaffoldState> _key = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     final width = screenWidth(context);
//     final height = screenHeight(context);
//     final isTablet = width > 600;
//     final isLargeScreen = width > 900;
//
//     // Responsive sizing
//     final headerHeight = isTablet ? height * 0.3 : 250.0;
//     final horizontalPadding = isTablet ? (isLargeScreen ? width * 0.1 : 40.0) : 24.0;
//     final topPadding = isTablet ? 80.0 : 60.0;
//     final bottomPadding = isTablet ? 100.0 : 75.0;
//
//     return Scaffold(
//       backgroundColor: white,
//       key: _key,
//       drawer: Drawer(
//         backgroundColor: white,
//         child: DrawerScreen(),
//       ),
//       body: ScrollConfiguration(
//         behavior: MyBehavior(),
//         child: SingleChildScrollView(
//           child: Stack(
//             alignment: Alignment.topCenter,
//             children: [
//               Container(
//                 height: headerHeight,
//                 width: width,
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage(homeTopBgImage),
//                     fit: BoxFit.fill,
//                   ),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.only(
//                     left: horizontalPadding,
//                     right: horizontalPadding,
//                     top: topPadding,
//                     bottom: bottomPadding,
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(),
//                           Column(
//                             children: [
//                               CommonTextWidget.PoppinsRegular(
//                                 text: "Good Morning",
//                                 color: white,
//                                 fontSize: isTablet ? 18 : 14,
//                               ),
//                               CommonTextWidget.PoppinsMedium(
//                                 text: "Andrew Smith",
//                                 color: white,
//                                 fontSize: isTablet ? 20 : 16,
//                               ),
//                             ],
//                           ),
//                           InkWell(
//                             onTap: () {
//                               Get.to(() => NotificationScreen());
//                             },
//                             child: Image.asset(
//                               notificationIcon,
//                               height: isTablet ? 52 : 42,
//                               width: isTablet ? 52 : 42,
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: isTablet ? 30 : 20),
//                       InkWell(
//                         onTap: () {
//                          // Get.to(() => HomeSearchSCreen());
//                         },
//                         child: Container(
//                           height: isTablet ? 56 : 44,
//                           width: width,
//                           decoration: BoxDecoration(
//                             color: white,
//                             borderRadius: BorderRadius.circular(isTablet ? 18 : 15),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.1),
//                                 blurRadius: 8,
//                                 offset: Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: isTablet ? 20 : 15,
//                               vertical: isTablet ? 14 : 10,
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   CupertinoIcons.search,
//                                   color: grey717,
//                                   size: isTablet ? 24 : 20,
//                                 ),
//                                 SizedBox(width: isTablet ? 18 : 15),
//                                 CommonTextWidget.PoppinsRegular(
//                                   text: "Try Mumbai to Pune Bus....  ",
//                                   color: grey717,
//                                   fontSize: isTablet ? 18 : 15,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.only(top: headerHeight),
//                 child: Container(
//                   width: width,
//                   color: white,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Padding(
//                       //   padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                       //   child: Row(
//                       //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       //     crossAxisAlignment: CrossAxisAlignment.start,
//                       //     children: [
//                       //       _buildServiceIcon(
//                       //         context: context,
//                       //         image: airportAndCabs,
//                       //         text: "Airport & \nCabs",
//                       //         onTap: () => Get.to(() => CabSearchScreen()),
//                       //         isTablet: isTablet,
//                       //       ),
//                       //       _buildServiceIcon(
//                       //         context: context,
//                       //         image: homeStays,
//                       //         text: "Home\nStays",
//                       //         onTap: () => Get.to(() => const HotelSearchScreen()),
//                       //         isTablet: isTablet,
//                       //       ),
//                       //       _buildServiceIcon(
//                       //         context: context,
//                       //         image: outstationCabs,
//                       //         text: "Outstation\nCabs",
//                       //         onTap: () => Get.to(() => OutStationCabScreen()),
//                       //         isTablet: isTablet,
//                       //       ),
//                       //       _buildServiceIcon(
//                       //         context: context,
//                       //         image: hourlyStays,
//                       //         text: "Hourly\nStays",
//                       //         onTap: () => Get.to(() => OutStationCabScreen()),
//                       //         isTablet: isTablet,
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                       SizedBox(height: isTablet ? 100 : 70),
//                       Container(
//                         height: isTablet ? 65 : 50,
//                         width: width,
//                         decoration: BoxDecoration(
//                           color: white,
//                           boxShadow: [
//                             BoxShadow(
//                               color: grey656.withOpacity(0.25),
//                               blurRadius: 5,
//                             ),
//                           ],
//                         ),
//                         child: ScrollConfiguration(
//                           behavior: MyBehavior(),
//                           child: ListView.builder(
//                             padding: EdgeInsets.only(
//                               left: isTablet ? 45 : 35,
//                               right: isTablet ? 20 : 15,
//                             ),
//                             shrinkWrap: true,
//                             scrollDirection: Axis.horizontal,
//                             itemCount: Lists.homeList1.length,
//                             itemBuilder: (context, index) => Padding(
//                               padding: EdgeInsets.only(right: isTablet ? 15 : 9),
//                               child: InkWell(
//                                 onTap: Lists.homeList1[index]["onTap"],
//                                 child: Row(
//                                   children: [
//                                     SvgPicture.asset(
//                                       Lists.homeList1[index]["image"],
//                                       width: isTablet ? 28 : 20,
//                                       height: isTablet ? 28 : 20,
//                                     ),
//                                     SizedBox(width: isTablet ? 10 : 6),
//                                     CommonTextWidget.PoppinsMedium(
//                                       text: Lists.homeList1[index]["text"],
//                                       color: black2E2,
//                                       fontSize: isTablet ? 16 : 12,
//                                     ),
//                                     SizedBox(width: isTablet ? 15 : 9),
//                                     index == 3
//                                         ? SizedBox.shrink()
//                                         : SizedBox(
//                                             height: isTablet ? 40 : 30,
//                                             child: VerticalDivider(
//                                               color: greyD9D,
//                                               thickness: 1,
//                                             ),
//                                           ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 25 : 18),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         child: CommonTextWidget.PoppinsSemiBold(
//                           text: "Welcome Offers for you!",
//                           color: black2E2,
//                           fontSize: isTablet ? 22 : 16,
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 15 : 10),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         child: Container(
//                           height: isTablet ? 220 : 170,
//                           width: width,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(isTablet ? 20 : 16),
//                             image: DecorationImage(
//                               image: AssetImage(welcomeOfferImage),
//                               fit: BoxFit.fill,
//                             ),
//                           ),
//                           child: Align(
//                             alignment: Alignment.bottomRight,
//                             child: Padding(
//                               padding: EdgeInsets.all(isTablet ? 15 : 10),
//                               child: Image.asset(
//                                 arrowButtonImage,
//                                 height: isTablet ? 42 : 32,
//                                 width: isTablet ? 42 : 32,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 25 : 15),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         child: CommonTextWidget.PoppinsSemiBold(
//                           text: "Tourism Flagship stores",
//                           color: black2E2,
//                           fontSize: isTablet ? 22 : 16,
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 15 : 10),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         child: Container(
//                           height: isTablet ? 200 : 160,
//                           width: width,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(isTablet ? 10 : 5),
//                             color: white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: grey656.withOpacity(0.25),
//                                 blurRadius: 5,
//                               ),
//                             ],
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 height: isTablet ? 200 : 160,
//                                 width: isTablet ? 180 : 140,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.only(
//                                     topLeft: Radius.circular(isTablet ? 10 : 5),
//                                     bottomLeft: Radius.circular(isTablet ? 10 : 5),
//                                   ),
//                                   image: DecorationImage(
//                                     image: AssetImage(tourismFlagshipStoreImage),
//                                     fit: BoxFit.fill,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(width: isTablet ? 24 : 18),
//                               Expanded(
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(vertical: isTablet ? 12 : 8),
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Image.asset(
//                                         saudiaImage,
//                                         height: isTablet ? 55 : 45,
//                                         width: isTablet ? 100 : 80,
//                                       ),
//                                       SizedBox(height: isTablet ? 8 : 6),
//                                       Flexible(
//                                         child: CommonTextWidget.PoppinsBold(
//                                           text: "Saudi Arabia, \nHere We Come!",
//                                           color: black2E2,
//                                           fontSize: isTablet ? 18 : 14,
//                                         ),
//                                       ),
//                                       SizedBox(height: isTablet ? 8 : 6),
//                                       Container(
//                                         height: isTablet ? 36 : 28,
//                                         width: isTablet ? 110 : 90,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(isTablet ? 8 : 5),
//                                           color: redCA0,
//                                         ),
//                                         child: Center(
//                                           child: CommonTextWidget.PoppinsMedium(
//                                             text: "Explore Now!",
//                                             color: white,
//                                             fontSize: isTablet ? 14 : 12,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 25 : 15),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             CommonTextWidget.PoppinsSemiBold(
//                               text: "Latest Collections for you",
//                               color: black2E2,
//                               fontSize: isTablet ? 22 : 16,
//                             ),
//                             Row(
//                               children: [
//                                 CommonTextWidget.PoppinsRegular(
//                                   text: "View All",
//                                   color: redCA0,
//                                   fontSize: isTablet ? 18 : 14,
//                                 ),
//                                 SizedBox(width: isTablet ? 10 : 8),
//                                 Icon(
//                                   Icons.arrow_forward_ios,
//                                   color: redCA0,
//                                   size: isTablet ? 22 : 18,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 15 : 10),
//                       ListView.builder(
//                         shrinkWrap: true,
//                         padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//                         physics: NeverScrollableScrollPhysics(),
//                         itemCount: Lists.homeList2.length,
//                         itemBuilder: (context, index) => Padding(
//                           padding: EdgeInsets.only(bottom: isTablet ? 20 : 15),
//                           child: Container(
//                             height: isTablet ? 150 : 120,
//                             width: width,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(isTablet ? 10 : 5),
//                               color: white,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: grey656.withOpacity(0.25),
//                                   blurRadius: 5,
//                                 ),
//                               ],
//                             ),
//                             child: Row(
//                               children: [
//                                 Container(
//                                   height: isTablet ? 150 : 120,
//                                   width: isTablet ? 180 : 150,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.only(
//                                       topLeft: Radius.circular(isTablet ? 10 : 5),
//                                       bottomLeft: Radius.circular(isTablet ? 10 : 5),
//                                     ),
//                                     image: DecorationImage(
//                                       image: AssetImage(
//                                         Lists.homeList2[index]["image"],
//                                       ),
//                                       fit: BoxFit.fill,
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(width: isTablet ? 20 : 15),
//                                 Expanded(
//                                   child: Padding(
//                                     padding: EdgeInsets.symmetric(vertical: isTablet ? 15 : 10),
//                                     child: Column(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             Icon(
//                                               Icons.location_on,
//                                               color: redCA0,
//                                               size: isTablet ? 22 : 18,
//                                             ),
//                                             SizedBox(width: isTablet ? 10 : 7),
//                                             CommonTextWidget.PoppinsSemiBold(
//                                               text: Lists.homeList2[index]["text1"],
//                                               color: redCA0,
//                                               fontSize: isTablet ? 14 : 10,
//                                             ),
//                                           ],
//                                         ),
//                                         CommonTextWidget.PoppinsMedium(
//                                           text: Lists.homeList2[index]["text2"],
//                                           color: black2E2,
//                                           fontSize: isTablet ? 14 : 10,
//                                         ),
//                                         CommonTextWidget.PoppinsMedium(
//                                           text: "5-8 Working Days",
//                                           color: blue1F9,
//                                           fontSize: isTablet ? 16 : 12,
//                                         ),
//                                         Row(
//                                           children: [
//                                             CommonTextWidget.PoppinsMedium(
//                                               text: Lists.homeList2[index]["text3"],
//                                               color: black2E2,
//                                               fontSize: isTablet ? 16 : 12,
//                                             ),
//                                             SizedBox(width: isTablet ? 12 : 10),
//                                             CommonTextWidget.PoppinsRegular(
//                                               text: "Per Person",
//                                               color: grey717,
//                                               fontSize: isTablet ? 14 : 10,
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: isTablet ? 120 : 100),
//                     ],
//                   ),
//                 ),
//               ),
//
//               Stack(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(
//                       left: horizontalPadding,
//                       right: horizontalPadding,
//                       top: (headerHeight - (isTablet ? 150 : 70)).clamp(0.0, double.infinity),
//                     ),
//                     child: Container(
//                       height: isTablet ? 200 : 120,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: white,
//                         borderRadius: BorderRadius.circular(isTablet ? 20 : 15),
//                         boxShadow: [
//                           BoxShadow(
//                             color: grey757.withOpacity(0.25),
//                             blurRadius: 8,
//                             offset: Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   Padding(
//                     padding: EdgeInsets.only(
//                       left: horizontalPadding + (isTablet ? 40 : 15),
//                       right: horizontalPadding + (isTablet ? 40 : 15),
//                       top: (headerHeight - (isTablet ? 110 : 60)).clamp(0.0, double.infinity),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildServiceIcon(
//                           context: context,
//                           image: flight,
//                           text: "Flight",
//                           onTap: () => Get.to(() => FlightSearchScreen()),
//                           isTablet: isTablet,
//                         ),
//                         _buildServiceIcon(
//                           context: context,
//                           image: trainsAndBus,
//                           text: "Bus",
//                           onTap: () => Get.to(() => BusSearchScreen()),
//                           isTablet: isTablet,
//                         ),
//                         _buildServiceIcon(
//                           context: context,
//                           image: hotel,
//                           text: "Hotel",
//                           onTap: () => Get.to(() => const HotelSearchScreen()),
//                           isTablet: isTablet,
//                         ),
//                         _buildServiceIcon(
//                           context: context,
//                           image: holidayPakages,
//                           text: "Holiday\nPackages",
//                           onTap: () => Get.to(() => HolidayPackagesScreen()),
//                           isTablet: isTablet,
//                         ),
//                       ],
//                     ),
//                   ),
//
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildServiceIcon({
//     required BuildContext context,
//     required String image,
//     required String text,
//     required VoidCallback onTap,
//     required bool isTablet,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         children: [
//           SizedBox(height: isTablet ? 10 : 0),
//           Image.asset(
//             image,
//             height: isTablet ? 70 : 55,
//             width: isTablet ? 70 : 55,
//           ),
//           SizedBox(height: isTablet ? 12 : 8),
//           CommonTextWidget.PoppinsMedium(
//             text: text,
//             color: black2E2,
//             fontSize: isTablet ? 16 : 12,
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }
