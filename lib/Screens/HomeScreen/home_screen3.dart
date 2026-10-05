import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

import '../../BusScreens/bus_search_screen2.dart';
import '../../FlightScreens/flight_search_screen2.dart';
import '../../HotelScreen/hotel_search_screen2.dart';
//import 'FlightBookScreen/FlightSearchScreen/flight_search_screen2.dart';
import '../../TrainScreens/train_search_result_screen.dart';
import '../../TrainScreens/train_search_screen.dart';
import 'home_screen2.dart';
import 'home_search_screen.dart';

// class HomeScreen3 extends StatefulWidget {
//   const HomeScreen3({Key? key}) : super(key: key);
//
//   @override
//   State<HomeScreen3> createState() => _HomeScreen2State();
// }
//
// class _HomeScreen2State extends State<HomeScreen3> {
//   int selectedTab = 0; // 0: Trains, 1: Flights, 2: Buses, 3: Hotels
//   bool alternatePlanChecked = false;
//   DateTime selectedDate = DateTime.now().add(Duration(days: 1));
//   TextEditingController fromController = TextEditingController();
//   TextEditingController toController = TextEditingController();
//
//   String _getFormattedDate(DateTime date) {
//     List<String> weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//     List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
//     return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]}';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Navigation Menu (Trains, Flights, Buses, Hotels)
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Expanded(child: _buildNavItem(0, STrains, 'Trains')),
//                   Expanded(child: _buildNavItem(1, SFlights, 'Flights')),
//                   Expanded(child: _buildNavItem(2, SBuses, 'Buses')),
//                   Expanded(child: _buildNavItem(3, SHotels, 'Hotels')),
//                 ],
//               ),
//             ),
//
//             // Main Form Card
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: EdgeInsets.all(20),
//                   child: InkWell(
//                     onTap: () {
//                       Get.snackbar(
//                         'Message Train is ',
//                         'Coming Soon... Click on Flights, Buses and Hotels',
//                         backgroundColor: redCA0,
//                         colorText: white,
//                       );
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(25),
//                           border: Border.all(
//                             color: Colors.grey.shade400, // Border color
//                             width: 1,            // Border thickness
//                           )
//                       ),
//                       // padding: EdgeInsets.all(16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(height: 10),
//                           // From Field
//                           _buildFromToField(
//                             label: 'From',
//                             controller: fromController,
//                             icon: SFrom,
//                           ),
//                           SizedBox(height: 10),
//                           Container(
//                             color: Colors.grey.shade400,
//                             height: 1,
//                           ),
//                           SizedBox(height: 10),
//                           // To Field
//                           _buildFromToField(
//                             label: 'To',
//                             controller: toController,
//                             icon: STo,
//                           ),
//                           SizedBox(height: 10),
//                           Container(
//                             color: Colors.grey.shade400,
//                             height: 1,
//                           ),
//
//
//                           // Date Selector
//                           _buildDateSelector(),
//                           SizedBox(height: 16),
//
//                           // Alternate Plan Checkbox
//                           _buildAlternatePlanOption(),
//                           SizedBox(height: 24),
//
//                           // Search Trains Button
//                           _buildSearchButton(),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavItem(int index, String iconPath, String label) {
//     // bool isSelected = selectedTab == index;
//     return InkWell(
//       onTap: () {
//         setState(() {
//           // selectedTab = index;
//           if(label == "Flights"){
//             Get.to(() => FlightSearchScreen());
//           }else if(label == "Buses"){
//             Get.to(() => BusSearchScreen());
//           }else if(label == "Hotels"){
//             Get.to(() => HotelSearchScreen());
//           }else if(label == "Trains"){
//             Get.snackbar(
//               'Message Train is ',
//               'Coming Soon... Click on Flights, Buses and Hotels',
//               backgroundColor: redCA0,
//               colorText: white,
//             );
//           }
//         });
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             iconPath,
//             width: 48,
//             height: 48,
//           ),
//           SizedBox(height: 4),
//           Flexible(
//             child: CommonTextWidget.PoppinsMedium(
//               text: label,
//               color: label == "Trains" ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onPrimaryContainer,
//               fontSize: 13,
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFromToField({
//     required String label,
//     required TextEditingController controller,
//     required String icon,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Container(
//         decoration: BoxDecoration(
//           color: white,
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Image.asset(icon),
//             const SizedBox(width: 16),
//             Text(label,)
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDateSelector() {
//     return Container(
//       decoration: BoxDecoration(
//         color: white,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       child: Row(
//         children: [
//           SvgPicture.asset(
//             calendar,
//             width: 18,
//             height: 18,
//             colorFilter: ColorFilter.mode(redCA0, BlendMode.srcIn),
//           ),
//           SizedBox(width: 8),
//           Expanded(
//             child: CommonTextWidget.PoppinsMedium(
//               text: _getFormattedDate(selectedDate),
//               color: black2E2,
//               fontSize: 13,
//             ),
//           ),
//           SizedBox(width: 8),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildAlternatePlanOption() {
//     return Row(
//       children: [
//         Checkbox(
//           value: alternatePlanChecked,
//           onChanged: (value) {
//             setState(() {
//               alternatePlanChecked = value ?? false;
//             });
//           },
//           activeColor: redCA0,
//         ),
//         Expanded(
//           child: Row(
//             children: [
//               Expanded(
//                 child: CommonTextWidget.PoppinsRegular(
//                   text: 'Opt For Alternate Travel Plan or Free Cancellation',
//                   color: black2E2,
//                   fontSize: 12,
//                 ),
//               ),
//               SizedBox(width: 4),
//               Icon(Icons.info_outline, color: grey717, size: 18),
//             ],
//           ),
//         ),
//         SizedBox(width: 8),
//         Container(
//           padding: EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: green00A,
//             shape: BoxShape.circle,
//           ),
//           child: Icon(Icons.check, color: white, size: 16),
//         ),
//         SizedBox(width: 8),
//       ],
//     );
//   }
//
//   Widget _buildSearchButton() {
//     return Container(
//       width: double.infinity,
//       height: 55,
//       decoration: BoxDecoration(
//         color:  Theme.of(context).colorScheme.primary,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(25),
//           bottomRight: Radius.circular(25),
//         ),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: () {
//             // Search trains functionality
//             Get.snackbar(
//               'Message Train is ',
//               'Coming Soon... Click on Flights, Buses and Hotels',
//               backgroundColor: redCA0,
//               colorText: white,
//             );
//           },
//           borderRadius: BorderRadius.circular(8),
//           child: Center(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CommonTextWidget.PoppinsSemiBold(
//                   text: 'Search Trains',
//                   color: white,
//                   fontSize: 16,
//                 ),
//                 SizedBox(width: 8),
//                 Icon(Icons.arrow_forward, color: white, size: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     fromController.dispose();
//     toController.dispose();
//     super.dispose();
//   }
// }


class TabScreen extends StatelessWidget {
  const TabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: CommonTextWidget.PoppinsSemiBold(
            text: "Home",
            color: black2E2,
            fontSize: 18,
          ),),
          // backgroundColor: Colors.blue,
          // foregroundColor: Colors.white,

          bottom:TabBar(
            tabs: [
              Tab(text: "Train", icon: Image.asset(STrains, width: 35, height: 35,)),
              Tab(text: "Flights", icon: Image.asset(SFlights, width: 35, height: 35,)),
              Tab(text: "Hotels", icon: Image.asset(SHotels, width: 35, height: 35,)),
              Tab(text: "Buses", icon: Image.asset(SBuses, width: 35, height: 35,)),
            ],
          ),

        ),

        body: TabBarView(
          children: [
            Center(child: TrainSearchScreen()),
            //Center(child: TrainSearchItemScreen()),
            Center(child: FlightSearchScreen()),
            Center(child: HotelSearchScreen()),
            Center(child: BusSearchScreen()),
          ],
        ),
      ),
    );
  }
}

