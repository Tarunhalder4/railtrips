import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Controller/navigation_controller.dart';
import 'package:makeyourtripapp/Screens/MyAccountScreen/my_account_screen.dart';
import 'package:makeyourtripapp/Screens/MyTripScreen/my_trip_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Where2GoScreen/where_2_go_screen.dart';
import '../../Constants/images.dart';
import '../../UserAccountScreens/email_phone_verify.dart';
import '../HomeScreen/DrawerScreen/drawer_screen.dart';
import '../HomeScreen/home_screen3.dart';

class NavigationScreen extends StatelessWidget {
  final NavigationController navigationController = Get.put(NavigationController());
  final UserProfileDataController userProfileController = Get.find<UserProfileDataController>();

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> key = GlobalKey();
    return Scaffold(
      key: key,
      backgroundColor: white,
      drawer: Drawer(
        backgroundColor: white,
        child: DrawerScreen(),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: buildMyNavBar(context),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Obx(
              () => Stack(
                alignment: Alignment.bottomCenter,
                children: [getCurrentPage()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // buildMyNavBar(BuildContext context) {
  //   return Container(
  //     height: 75,
  //     decoration: BoxDecoration(
  //       color: white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: greyB9B.withOpacity(0.25),
  //           blurRadius: 10,
  //           spreadRadius: 1,
  //         ),
  //       ],
  //     ),
  //     child: Padding(
  //       padding: EdgeInsets.only(top: 10),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceAround,
  //         children: [
  //           /////////////////   Home
  //           InkWell(
  //             enableFeedback: false,
  //             onTap: () {
  //               navigationController.pageIndex.value = 0;
  //             },
  //             child: Obx(
  //               () => Column(
  //                 children: [
  //                   SvgPicture.asset(
  //                     navigationController.pageIndex.value == 0 ? homeSelectedIcon : homeUnSelectedIcon,
  //                   ),
  //                   SizedBox(height: 6),
  //                   CommonTextWidget.PoppinsMedium(
  //                     text: "Home",
  //                     color: navigationController.pageIndex.value == 0 ? Colors.blue : greyAAA,
  //                     fontSize: 12,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //
  //           /////////////////  My Trip
  //           InkWell(
  //             enableFeedback: false,
  //             onTap: () {
  //               navigationController.pageIndex.value = 1;
  //             },
  //             child: Obx(
  //               () => Column(
  //                 children: [
  //                   SvgPicture.asset(
  //                     navigationController.pageIndex.value == 1 ? suitcaseSelectedIcon : suitcaseUnselectedIcon,
  //                   ),
  //                   SizedBox(height: 6),
  //                   CommonTextWidget.PoppinsMedium(
  //                     text: "My Trip",
  //                     color: navigationController.pageIndex.value == 1 ? Colors.blue : greyAAA,
  //                     fontSize: 12,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //
  //           /////////////////   Where2Go
  //           InkWell(
  //             enableFeedback: false,
  //             onTap: () {
  //               navigationController.pageIndex.value = 2;
  //             },
  //             child: Obx(
  //               () => Column(
  //                 children: [
  //                   SvgPicture.asset(
  //                     navigationController.pageIndex.value == 2 ? rightArrowSelectedIcon : rightArrowUnSelectedIcon,
  //                   ),
  //                   SizedBox(height: 6),
  //                   CommonTextWidget.PoppinsMedium(
  //                     text: "Where2Go",
  //                     color: navigationController.pageIndex.value == 2 ? Colors.blue : greyAAA,
  //                     fontSize: 12,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //
  //           /////////////////   My Account
  //           InkWell(
  //             enableFeedback: false,
  //             onTap: () {
  //               navigationController.pageIndex.value = 3;
  //             },
  //             child: Obx(
  //               () => Column(
  //                 children: [
  //                   SvgPicture.asset(
  //                     navigationController.pageIndex.value == 3 ? userSelectedIcon : userUnselectedIcon,
  //                   ),
  //                   SizedBox(height: 6),
  //                   CommonTextWidget.PoppinsMedium(
  //                     text: "My Account",
  //                     color: navigationController.pageIndex.value == 3 ? Colors.blue : greyAAA,
  //                     fontSize: 12,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }



  Widget buildMyNavBar(BuildContext context) {
    final List<Map<String, String>> items = [
      {
        'title': 'Home',
        'selectedIcon': homeSelectedIcon,
        'unselectedIcon': homeUnSelectedIcon,
      },
      {
        'title': 'My Trip',
        'selectedIcon': suitcaseSelectedIcon,
        'unselectedIcon': suitcaseUnselectedIcon,
      },
      {
        'title': 'Where2Go',
        'selectedIcon': rightArrowSelectedIcon,
        'unselectedIcon': rightArrowUnSelectedIcon,
      },
      {
        'title': 'My Account',
        'selectedIcon': userSelectedIcon,
        'unselectedIcon': userUnselectedIcon,
      },
    ];

    return Obx(() {
      final selectedIndex = navigationController.pageIndex.value;

      return Container(
        decoration: BoxDecoration(
          color: white,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: greyB9B.withOpacity(0.18),
              blurRadius: 18,
              spreadRadius: 1,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = selectedIndex == index;

                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    splashColor: Colors.blue.withOpacity(0.08),
                    highlightColor: Colors.transparent,
                    onTap: () {
                      if (selectedIndex != index) {
                        navigationController.pageIndex.value = index;
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeInOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 2,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.withOpacity(0.09)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedScale(
                            scale: isSelected ? 1.12 : 1.0,
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOutBack,
                            child: SvgPicture.asset(
                              isSelected
                                  ? item['selectedIcon']!
                                  : item['unselectedIcon']!,
                              width: 25,
                              height: 25,
                            ),
                          ),
                          const SizedBox(height: 5),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeInOut,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? Colors.blue
                                  : greyAAA,
                            ),
                            child: Text(
                              item["title"]!,
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 5),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeInOutCubic,
                            width: isSelected ? 20 : 0,
                            height: 3,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.blue
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      );
    });
  }


  Widget getCurrentPage() {
    switch (navigationController.pageIndex.value) {
      case 0:
        return TabScreen();

      case 1:
        return MyTripScreen();

      case 2:
        return Where2GoScreen();

      case 3:
        return userProfileController.userId.isNotEmpty ? MyAccountScreen() : EmailPhoneVerifyScreen();

      default:
        return TabScreen();
    }
  }
}
