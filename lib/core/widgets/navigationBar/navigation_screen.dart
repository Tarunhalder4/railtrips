import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/features/profile/presentation/my_account_screen.dart';
import 'package:makeyourtripapp/features/booking/myTripeScreen/my_trip_screen.dart';
import '../../../features/support/general _booking_queries_screen.dart';
import 'navigation_controller.dart';
import '../../../features/auth/email_phone_verify.dart';
import '../../../features/flights/presentation/controller/user_profile_data_controller.dart';
import '../home/home_screen.dart';

class NavigationScreen extends StatelessWidget {
  final NavigationController navigationController = Get.put(NavigationController());
  final UserProfileDataController userProfileController = Get.find<UserProfileDataController>();

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> key = GlobalKey();
    return Scaffold(
      key: key,
      backgroundColor: white,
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

  Widget buildMyNavBar(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'title': 'Home',
        'selectedIcon': Icons.home,
      },
      {
        'title': 'My Trip',
        'selectedIcon': Icons.confirmation_number_outlined,
      },
      {
        'title': 'Support',
        'selectedIcon': Icons.headset_mic,
      },
      {
        'title': 'My Account',
        'selectedIcon': Icons.person,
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
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = selectedIndex == index;

                Widget iconWidget;
                  iconWidget = Icon(
                    item['selectedIcon'],
                    size: 25,
                    color: isSelected ? Colors.blue : greyAAA,
                  );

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
                            child: iconWidget, // <-- Yahan updated widget use kiya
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
                              color: isSelected ? Colors.blue : greyAAA,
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
        return GeneralBookingQueriesScreen();

      case 3:
        return userProfileController.userId.isNotEmpty ? MyAccountScreen() : EmailPhoneVerifyScreen();

      default:
        return TabScreen();
    }
  }
}
