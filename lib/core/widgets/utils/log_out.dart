import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../app/theme/colors.dart';
import '../../../features/flights/presentation/controller/user_profile_data_controller.dart';
import '../../storage/shared_pref.dart';
import '../navigationBar/navigation_screen.dart';
import 'common_text_widget.dart';

Future<dynamic> logout(){
  return  showDialog(
    context: Get.context!,
    barrierDismissible: true,
    builder: (BuildContext dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        backgroundColor: white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonTextWidget.PoppinsSemiBold(
                text: "Log Out",
                color: black2E2,
                fontSize: 18,
              ),
              SizedBox(height: 10),
              CommonTextWidget.PoppinsRegular(
                text: "Are you sure?",
                color: black2E2,
                fontSize: 15,
              ),
              SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(dialogContext).pop();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: black2E2, width: 1),
                          color: white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: CommonTextWidget.PoppinsMedium(
                            text: "Cancel",
                            color: black2E2,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(dialogContext).pop(); // Close dialog first
                        UserProfileDataController userProfileController =
                        Get.find<UserProfileDataController>();
                        SharedPref.deleteUserData();
                        SharedPref.saveDataInString("customer_id", ""); // Clear customer_id
                        userProfileController.clear();
                        Get.offAll(NavigationScreen());
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(dialogContext).primaryColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: CommonTextWidget.PoppinsMedium(
                            text: "Yes",
                            color: white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}