import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Screens/MyAccountScreen/edit_profile_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/lists_widget.dart';
import '../../../Utils/shared_pref.dart';
import 'Screens/HomeScreen/DrawerScreen/drawer_screen.dart';

class DrawerScreenResponsive extends StatelessWidget {
  final bool isTab;
  DrawerScreenResponsive({Key? key, required this.isTab}) : super(key: key);

  final UserProfileDataController userProfileController =
      Get.find<UserProfileDataController>();

  Future<void> loadUserProfile() async {
    Map<String, dynamic>? userData = await SharedPref.getUserData();
    if (userData != null) {
      userProfileController.updateFromResponse(userData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: loadUserProfile(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              Obx(() => GestureDetector(
                    onTap: () {
                      // Get.to(() => userProfileController.userId.isNotEmpty
                      //     ? EditProfileScreen()
                      //     : LoginScreen());
                    },
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: isTab
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                userProfileController.userId.isNotEmpty
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: Image.network(
                                          userProfileController.userImage.value,
                                          height: 70,
                                          width: 70,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : Icon(Icons.person_2_rounded, size: 50),
                                SizedBox(height: 8),
                                CommonTextWidget.PoppinsMedium(
                                  text: userProfileController.userId.isNotEmpty
                                      ? userProfileController.name.value
                                      : "User Name",
                                  color: black2E2,
                                  fontSize: 14,
                                ),
                                CommonTextWidget.PoppinsMedium(
                                  text: userProfileController.userId.isNotEmpty
                                      ? userProfileController.email.value
                                      : "Login",
                                  color: redCA0,
                                  fontSize: 12,
                                ),
                              ],
                            )
                          : ListTile(
                              onTap: () {
                                // Get.to(() =>
                                //     userProfileController.userId.isNotEmpty
                                //         ? EditProfileScreen()
                                //         : LoginScreen()
                                // );
                              },
                              leading: userProfileController.userId.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                        userProfileController.userImage.value,
                                        height: 70,
                                        width: 70,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Icon(Icons.person_2_rounded, size: 50),
                              title: CommonTextWidget.PoppinsMedium(
                                text: userProfileController.userId.isNotEmpty
                                    ? userProfileController.name.value
                                    : "User Name",
                                color: black2E2,
                                fontSize: 12,
                              ),
                              subtitle: CommonTextWidget.PoppinsMedium(
                                text: userProfileController.userId.isNotEmpty
                                    ? userProfileController.email.value
                                    : "Login",
                                color: redCA0,
                                fontSize: 12,
                              ),
                            ),
                    ),
                  )),
              SizedBox(height: 10),
              Divider(color: greyE8E, thickness: 1),
              SizedBox(height: 15),
              ListView.builder(
                itemCount: Lists.homeDrawerList.length,
                shrinkWrap: true,
                // padding: EdgeInsets.symmetric(horizontal: .w),
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: InkWell(
                    onTap: Lists.homeDrawerList[index]["onTap"],
                    child: !isTab
                        ? Row(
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
                                    Lists.homeDrawerList[index]["image"],
                                    color: redCA0,
                                    width: 40,
                                    height: 40,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                Lists.homeDrawerList[index]["text"],
                                style: Theme.of(context).textTheme.bodyMedium,
                              )
                            ],
                          )
                        : Column(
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
                                    Lists.homeDrawerList[index]["image"],
                                    color: redCA0,
                                    width: 40,
                                    height: 40,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                Lists.homeDrawerList[index]["text"],
                                style: Theme.of(context).textTheme.bodyMedium,
                              )
                            ],
                          ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
