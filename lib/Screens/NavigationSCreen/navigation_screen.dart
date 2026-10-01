import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Controller/navigation_controller.dart';
import 'package:makeyourtripapp/Screens/HomeScreen/home_screen.dart';
import 'package:makeyourtripapp/Screens/MyAccountScreen/my_account_screen.dart';
import 'package:makeyourtripapp/Screens/MyTripScreen/my_trip_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Where2GoScreen/where_2_go_screen.dart';
import '../../UserAccountScreens/email_phone_verify.dart';
import '../HomeScreen/DrawerScreen/drawer_screen.dart';
import '../HomeScreen/home_screen2.dart';
import '../HomeScreen/home_screen3.dart';

class NavigationScreen extends StatelessWidget {
  final NavigationController navigationController =
      Get.put(NavigationController());
  final UserProfileDataController userProfileController =
      Get.find<UserProfileDataController>();

  // late final pages = [
  //   //HomeScreen(),
  //   // HomeScreen3(),
  //   // HomeScreen3(),
  //   TabScreen(),
  //  // TabScreen(),
  //   MyTripScreen(),
  //   Where2GoScreen(),
  //   //HomeScreen3(),
  //   userProfileController.userId.isNotEmpty
  //       ? MyAccountScreen()
  //       : EmailPhoneVerifyScreen(),
  // ];

  buildMyNavBar(BuildContext context) {
    return Container(
      height: 85,
      decoration: BoxDecoration(
        color: white,
        boxShadow: [
          BoxShadow(
            color: greyB9B.withOpacity(0.25),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [


            /////////////////   Home
            InkWell(
              enableFeedback: false,
              onTap: () {
                navigationController.pageIndex.value = 0;
              },
              child: Obx(
                () => Column(
                  children: [
                    SvgPicture.asset(
                      navigationController.pageIndex.value == 0
                          ? homeSelectedIcon
                          : homeUnSelectedIcon,
                    ),
                    SizedBox(height: 6),
                    CommonTextWidget.PoppinsMedium(
                      text: "Home",
                      color: navigationController.pageIndex.value == 0
                          ? redCA0
                          : greyAAA,
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ),

            /////////////////  My Trip
            InkWell(
              enableFeedback: false,
              onTap: () {
                navigationController.pageIndex.value = 1;
              },
              child: Obx(
                    () => Column(
                  children: [
                    SvgPicture.asset(
                      navigationController.pageIndex.value == 1
                          ? suitcaseSelectedIcon
                          : suitcaseUnselectedIcon,
                    ),
                    SizedBox(height: 6),
                    CommonTextWidget.PoppinsMedium(
                      text: "My Trip",
                      color: navigationController.pageIndex.value == 1
                          ? redCA0
                          : greyAAA,
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ),

            /////////////////   Where2Go
            InkWell(
              enableFeedback: false,
              onTap: () {
                navigationController.pageIndex.value = 2;
              },
              child: Obx(
                    () => Column(
                  children: [
                    SvgPicture.asset(
                      navigationController.pageIndex.value == 2
                          ? rightArrowSelectedIcon
                          : rightArrowUnSelectedIcon,
                    ),
                    SizedBox(height: 6),
                    CommonTextWidget.PoppinsMedium(
                      text: "Where2Go",
                      color: navigationController.pageIndex.value == 2
                          ? redCA0
                          : greyAAA,
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ),

            /////////////////   My Account
            InkWell(
              enableFeedback: false,
              onTap: () {
                navigationController.pageIndex.value = 3;
              },
              child: Obx(
                    () => Column(
                  children: [
                    SvgPicture.asset(
                      navigationController.pageIndex.value == 3
                          ? userSelectedIcon
                          : userUnselectedIcon,
                    ),
                    SizedBox(height: 6),
                    CommonTextWidget.PoppinsMedium(
                      text: "My Account",
                      color: navigationController.pageIndex.value == 3
                          ? redCA0
                          : greyAAA,
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ),


            // //////////////////   my trip
            // InkWell(
            //   enableFeedback: false,
            //   onTap: () {
            //     navigationController.pageIndex.value = 1;
            //     if (userProfileController.userId.isNotEmpty) {
            //       Get.to(() => MyTripScreen());
            //     } else {
            //       Get.to(() => EmailPhoneVerifyScreen());
            //     }
            //   },
            //   child: Column(
            //     children: [
            //       SvgPicture.asset(suitcaseUnselectedIcon),
            //       SizedBox(height: 6),
            //       CommonTextWidget.PoppinsMedium(
            //         text: "My Trips",
            //         color: greyAAA,
            //         fontSize: 12,
            //       ),
            //     ],
            //   ),
            // ),
            //
            // ////////////////////   where2go
            // InkWell(
            //   enableFeedback: false,
            //   onTap: () {
            //     navigationController.pageIndex.value = 2;
            //   },
            //   child: Obx(
            //     () => Column(
            //       children: [
            //         SvgPicture.asset(
            //           navigationController.pageIndex.value == 2
            //               ? rightArrowSelectedIcon
            //               : rightArrowUnSelectedIcon,
            //         ),
            //         SizedBox(height: 6),
            //         CommonTextWidget.PoppinsMedium(
            //           text: "Where2Go",
            //           color: navigationController.pageIndex.value == 2
            //               ? redCA0
            //               : greyAAA,
            //           fontSize: 12,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            //
            // /////////////////////// my account
            // InkWell(
            //   onTap: () {
            //     if (userProfileController.userId.isNotEmpty) {
            //       Get.to(() => MyAccountScreen());
            //     } else {
            //       Get.to(() => EmailPhoneVerifyScreen());
            //     }
            //   },
            //   child: Column(
            //     children: [
            //       SvgPicture.asset(userUnselectedIcon),
            //       SizedBox(height: 6),
            //       CommonTextWidget.PoppinsMedium(
            //         text: "MY Account",
            //         color: greyAAA,
            //         fontSize: 12,
            //       ),
            //     ],
            //   ),
            // ),




          ],
        ),
      ),
    );
  }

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
        bottomNavigationBar:  buildMyNavBar(context),
        body: Stack(
          children: [
            Obx(
              () => Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // pages[navigationController.pageIndex.value],
//                  buildMyNavBar(context),
                getCurrentPage()
                ],
              ),
            ),

            ///////////////////// menu icon remove
            // Obx(() {
            //   return navigationController.pageIndex.value == 0
            //       ? Positioned(
            //           top: 65,
            //           left: 24,
            //           child: InkWell(
            //             onTap: () {
            //               key.currentState!.openDrawer();
            //             },
            //             child: Image.asset(menuIcon, height: 42, width: 42),
            //           ),
            //         )
            //       : SizedBox();
            // }),
          ],
        ));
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
        return userProfileController.userId.isNotEmpty
            ? MyAccountScreen()
            : EmailPhoneVerifyScreen();

      default:
        return TabScreen();
    }
  }
}
