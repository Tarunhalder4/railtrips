import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Screens/MyAccountScreen/edit_profile_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/lists_widget.dart';

import '../../../NetWork/ApiCalling/user_account_api.dart';
import '../../../UserAccountScreens/email_phone_verify.dart';
import '../../../Utils/comman_widget/comman_widget.dart';
import '../../../Utils/function.dart';
import '../../../Utils/shared_pref.dart';

class DrawerScreen extends StatefulWidget {
  DrawerScreen({Key? key}) : super(key: key);

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  bool _showSettings = false;
  Timer? _longPressTimer;

  final UserProfileDataController userProfileController =
      Get.find<UserProfileDataController>();

  @override
  void dispose() {
    _longPressTimer?.cancel();
    super.dispose();
  }

  Future<void> loadUserProfile() async {
    Map<String, dynamic>? userData = await SharedPref.getUserData();
    if (userData != null) {
      userProfileController.updateFromResponse(userData);
    }
  }

  void _handleAboutPressStart() {
    // Start timer for 5 seconds
    _longPressTimer?.cancel();
    _longPressTimer = Timer(Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showSettings = true;
        });
        // Show a snackbar to indicate Settings is unlocked
        Get.snackbar(
          'Settings Unlocked!',
          'Settings option is now available',
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 2),
        );
      }
    });
  }

  void _handleAboutPressEnd() {
    // Cancel timer if user releases before 5 seconds
    _longPressTimer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
        future: loadUserProfile(),
        builder: (context, snapshot) {
          // Show a loading indicator while fetching data
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 60),
                Obx(
                  () => ListTile(
                    onTap: () {
                      Get.to(() => userProfileController.userId.isNotEmpty
                          ? EditProfileScreen()
                          : EmailPhoneVerifyScreen());
                    },
                    leading: userProfileController.userId.isNotEmpty
                        ? Image.network(
                      "https://flight.go2trip.in/ProfileImages/${userProfileController.userImage.value}",
                            height: 70,
                            width: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.person_2_rounded,
                                size: 60,
                              );
                            },
                          )
                        : Icon(
                            Icons.person_2_rounded,
                            size: 60,
                          ),
                    title: CommonTextWidget.PoppinsMedium(
                      text: userProfileController.userId.isNotEmpty
                          ? userProfileController.name.value
                          : "User Name",
                      color: black2E2,
                      fontSize: 18,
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
                SizedBox(height: 10),
                Divider(color: greyE8E, thickness: 1),
                SizedBox(height: 15),
                ListView.builder(
                  itemCount: Lists.homeDrawerList.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = Lists.homeDrawerList[index];
                    final itemText = item["text"] as String;
                    
                    // Skip logout if user is not logged in
                    if ((itemText == "Logout" || itemText == "Manage Trips") &&
                        userProfileController.userId.isEmpty) {
                      return SizedBox.shrink();
                    }
                    
                    // Hide Settings if not unlocked
                    if (itemText == "Settings" && !_showSettings) {
                      return SizedBox.shrink();
                    }
                    
                    // Handle About Us 5-second press
                    VoidCallback? onTap = item["onTap"] as VoidCallback?;
                    
                    return Padding(
                      padding: EdgeInsets.only(bottom: 20),
                      child: itemText == "About Us"
                          ? GestureDetector(
                              onTapDown: (_) => _handleAboutPressStart(),
                              onTapUp: (_) => _handleAboutPressEnd(),
                              onTapCancel: () => _handleAboutPressEnd(),
                              onTap: onTap,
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
                                        item["image"] as String,
                                        color: redCA0,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  CommonTextWidget.PoppinsRegular(
                                    text: itemText,
                                    color: black2E2,
                                    fontSize: 18,
                                  ),
                                ],
                              ),
                            )
                          : InkWell(
                              onTap: onTap,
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
                                  item["image"] as String,
                                  color: redCA0,
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            CommonTextWidget.PoppinsRegular(
                              text: itemText,
                              color: black2E2,
                              fontSize: 18,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 20),
              ],
            ),
          );
        });
  }
}

// class LoginScreen extends StatelessWidget {
//   LoginScreen({super.key});
//
//   RxInt selectedTab = 0.obs;
//   TextEditingController emailAndPhoneController = TextEditingController();
//   RxString emailAndPhoneError = "".obs;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Padding(
//           padding: EdgeInsets.all(20),
//           child: SizedBox(
//             width: 455,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Tab Selection
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       _tabButton(context,"Mobile Number", 0, selectedTab),
//                       _tabButton(context,"Email Address", 1, selectedTab),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),
//
//                 // Mobile Number Input
//                 Obx(() => Align(
//                       alignment: Alignment.centerLeft,
//                       child: selectedTab == 0
//                           ? Text("Mobile Number",
//                               style: TextStyle(fontSize: 16))
//                           : Text("Email Address",
//                               style: TextStyle(fontSize: 16)),
//                     )),
//                 SizedBox(height: 8),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Obx(
//                         () => TextField(
//                           controller: emailAndPhoneController,
//                           maxLength: selectedTab == 0 ? 10 : 50,
//                           keyboardType: selectedTab == 0
//                               ? TextInputType.number
//                               : TextInputType.emailAddress, // Allows proper email input
//                           inputFormatters: selectedTab == 0
//                               ? [FilteringTextInputFormatter.digitsOnly]
//                               : [], // No restriction for email input
//                           decoration: InputDecoration(
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                             hintText: selectedTab == 0
//                                 ? "Enter mobile number"
//                                 : "Enter Email Address",
//                             errorText:
//                                 (emailAndPhoneError.value.isNotEmpty ?? false)
//                                     ? emailAndPhoneError.value
//                                     : null,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//
//                 // Continue Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: redCA0,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                     ),
//                     onPressed: () async {
//                       var value = selectedTab == 0
//                           ? mobileValidation(
//                               emailAndPhoneController.text, emailAndPhoneError)
//                           : emailValidation(
//                               emailAndPhoneController.text, emailAndPhoneError);
//
//                       if (value) {
//                         Center(
//                           child: SizedBox(
//                             width: 50, // Set a width
//                             height: 50, // Set a height
//                             child: CircularProgressIndicator(),
//                           ),
//                         );
//
//                         var response = await UserAccountApi.sendOTP(
//                             selectedTab == 0 ? "mobile" : "email",
//                             emailAndPhoneController.value.text);
//
//                         String status = response["Status"];
//                         String message = response["ErrorMsg"];
//
//                         if (status == "1") {
//                           Navigator.pop(context);
//                           showOtpDialog(
//                               context,
//                               selectedTab == 0
//                                   ? "Mobile Number"
//                                   : "Email Address",
//                               emailAndPhoneController.value.text);
//                         }
//                       }
//                     },
//                     child: Text("CONTINUE",
//                         style: TextStyle(fontSize: 18, color: Colors.white)),
//                   ),
//                 ),
//                 SizedBox(height: 15),
//
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: redCA0,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                     ),
//                     onPressed: () {
//                       Navigator.pop(context);
//                     },
//                     child: Text("CANCEL",
//                         style: TextStyle(fontSize: 18, color: Colors.white)),
//                   ),
//                 ),
//                 SizedBox(height: 15),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _tabButton(BuildContext context, String text, int index, RxInt selectedTab) {
//   return Expanded(
//     child: GestureDetector(
//         onTap: () => {
//           FocusScope.of(context).unfocus(),
//           selectedTab.value = index,
//         },
//         child: Obx(
//           () => Container(
//             padding: EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: selectedTab == index ? redCA0 : Colors.transparent,
//               borderRadius: BorderRadius.circular(30),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               text,
//               style: TextStyle(
//                 color: selectedTab == index ? Colors.white : Colors.black,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         )),
//   );
// }
