import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Screens/MyAccountScreen/edit_profile_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/lists_widget.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';
import 'package:makeyourtripapp/main.dart';
import '../../NetWork/ApiCalling/b2c_user_account_api.dart';

class MyAccountScreen extends StatelessWidget {
  MyAccountScreen({Key? key}) : super(key: key);

  final UserProfileDataController userProfileController =
      Get.find<UserProfileDataController>();

  Future<void> loadUserProfile() async {
    try {
      String? customerId = await SharedPref.getDataString("customer_id");
      if (customerId != null && customerId.isNotEmpty) {
        // Get customer profile model
        final profileModel = await B2cUserAccountApi.getCustomerProfile(customerId);
        
        // Convert model to Map for controller and SharedPref
        final profileResponse = profileModel.toJson();
        userProfileController.updateFromResponse(profileResponse);
        await SharedPref.saveUserData(profileResponse);
      } else {
        Map<String, dynamic>? userData = await SharedPref.getUserData();
        if (userData != null) {
          userProfileController.updateFromResponse(userData);
        }
      }
    } catch (e) {
      print("Error loading user profile: $e");
      // Fallback to old method on error
    Map<String, dynamic>? userData = await SharedPref.getUserData();
    if (userData != null) {
      userProfileController.updateFromResponse(userData);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: loadUserProfile(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              backgroundColor: white,
              body: Center(
                child: CircularProgressIndicator(
                  color: redCA0,
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor: white,
            appBar: AppBar(
              backgroundColor: Theme.of(context).primaryColor,
              automaticallyImplyLeading: false,
              elevation: 0,
              centerTitle: true,
              leading: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Icon(Icons.arrow_back, color: white, size: 20),
              ),
              title: CommonTextWidget.PoppinsSemiBold(
                text: "My Account",
                color: white,
                fontSize: 18,
              ),
            ),
            body: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Obx(
                      () => ListTile(
                        onTap: () {
                          Get.to(() => EditProfileScreen());
                        },
                        leading: userProfileController.userId.isNotEmpty &&
                                userProfileController.userImage.value.isNotEmpty
                            ? Image.network(
                                "https://flight.go2trip.in/ProfileImages/${userProfileController.userImage.value}",
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    myAccountImage,
                                height: 70,
                                width: 70,
                                    fit: BoxFit.cover,
                                  );
                                },
                              )
                            : Image.asset(
                                myAccountImage,
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                              ),
                        title: CommonTextWidget.PoppinsMedium(
                          text: userProfileController.name.value,
                          color: black2E2,
                          fontSize: 18,
                        ),
                        subtitle: CommonTextWidget.PoppinsMedium(
                          text: userProfileController.email.value,
                          color: redCA0,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Divider(color: greyE8E, thickness: 1),
                    SizedBox(height: 20),
                    ListView.builder(
                      itemCount: Lists.myAccountList.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        // Skip logout and My Trip if user is not logged in
                        if ((Lists.myAccountList[index]["text"] == "Logout" || 
                             Lists.myAccountList[index]["text"] == "My Trip") && 
                            userProfileController.userId.isEmpty) {
                          return SizedBox.shrink();
                        }
                        return Padding(
                        padding: EdgeInsets.only(bottom: 30),
                        child: InkWell(
                          onTap: Lists.myAccountList[index]["onTap"],
                          child: Row(
                            children: [
                              Container(
                                height: 52,
                                width: 52,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 1),
                                      blurRadius: 4,
                                      color: black262.withOpacity(0.25),
                                    ),
                                  ],
                                  color: white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    Lists.myAccountList[index]["image"],
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                              SizedBox(width: 20),
                              CommonTextWidget.PoppinsRegular(
                                text: Lists.myAccountList[index]["text"],
                                color: black2E2,
                                fontSize: 18,
                              ),
                            ],
                          ),
                        ),
                      );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
