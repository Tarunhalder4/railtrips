import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/constants/images.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_textfeild_widget.dart';
import 'package:makeyourtripapp/main.dart';
import '../../../core/utils/function.dart';
import '../../../core/storage/shared_pref.dart';
import '../../../core/network/b2c_user_account_api.dart';
import 'dart:io';
import '../../../core/widgets/utils/common_text_widget.dart';
import '../../flights/presentation/controller/user_profile_data_controller.dart';
import '../../../core/widgets/utils/common_button_widget.dart';

class EditProfileScreen extends StatefulWidget {
  EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController nationalityController = TextEditingController();
  final TextEditingController emailIdController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  File? _selectedImageFile;
  bool _isUploading = false;

  UserProfileDataController userProfileController = Get.find<UserProfileDataController>();

  Future<void> loadUserProfile() async {
    Map<String, dynamic>? userData = await SharedPref.getUserData();
    if (userData != null) {
      userProfileController.updateFromResponse(userData);
    }
  }

  @override
  void initState() {
    super.initState();

    loadUserProfile();

    fullNameController.text = userProfileController.name.value;
    genderController.text = userProfileController.gender.value;
    dateOfBirthController.text = userProfileController.birthday.value;
    nationalityController.text = "India";
    emailIdController.text = userProfileController.email.value;
    mobileNumberController.text = userProfileController.mobile.value;
    addressController.text = userProfileController.yourAddress.value;
    pincodeController.text = userProfileController.pincode.value;
    // State can be extracted from address if needed, or left empty
    stateController.text = "";
  }

  @override
  Widget build(BuildContext context) {
    print(userProfileController.name);
    print(userProfileController.gender);
    print(userProfileController.birthday);
    print(userProfileController.email);
    print(userProfileController.mobile);
    print(userProfileController.yourAddress);
    print(userProfileController.maritalStatus);
    print(userProfileController.pincode);

    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, size: 20),
        ),
        title: CommonTextWidget.PoppinsSemiBold(
          text: "Edit Profile",
          fontSize: 18,
        ),
        actions: [
          InkWell(
            onTap: _isUploading
                ? null
                : () {
                    _updateUser();
                  },
            child: Padding(
              padding: EdgeInsets.only(right: 24),
              child: _isUploading
                  ? Padding(
                      padding: EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(white),
                        ),
                      ),
                    )
                  : CommonTextWidget.PoppinsMedium(
                      text: "Save",
                      fontSize: 13,
                    ),
            ),
          ),
        ],
      ),
      body: ScrollConfiguration(
        behavior: MyBehavior(),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 25),
                InkWell(
                  onTap: () {
                    Get.defaultDialog(
                      radius: 4,
                      backgroundColor: white,
                      title: "",
                      contentPadding: EdgeInsets.zero,
                      titlePadding: EdgeInsets.zero,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 15, top: 13),
                            child: CommonTextWidget.PoppinsMedium(
                              text: "Select Photo",
                              color: black2E2,
                              fontSize: 14,
                            ),
                          ),
                          Divider(color: greyE2E, thickness: 1),
                          ListTile(
                            horizontalTitleGap: 16,
                            leading: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: SvgPicture.asset(cameraIcon),
                            ),
                            title: CommonTextWidget.PoppinsMedium(
                              text: "Camera",
                              color: grey717,
                              fontSize: 14,
                            ),
                            subtitle: CommonTextWidget.PoppinsRegular(
                              text: "Take a beautiful picture",
                              color: greyAFA,
                              fontSize: 12,
                            ),
                          ),
                          Divider(color: greyE2E, thickness: 1),
                          InkWell(
                            onTap: () async {
                              Get.back(); // Close dialog
                              File? imageFile = await pickImage();
                              if (imageFile != null) {
                                if (mounted) {
                                  setState(() {
                                    _selectedImageFile = imageFile;
                                  });
                                } else {
                                  _selectedImageFile = imageFile;
                                }
                                try {
                                  await _uploadImageOnly();
                                } catch (e, stackTrace) {
                                  print("tarun Error in _uploadImageOnly(): $e");
                                }
                              } else {
                                print("tarun No image selected");
                              }
                            },
                            child: ListTile(
                              horizontalTitleGap: 16,
                              leading: Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: SvgPicture.asset(galleryIcon),
                              ),
                              title: CommonTextWidget.PoppinsMedium(
                                text: "Gallery",
                                color: grey717,
                                fontSize: 14,
                              ),
                              subtitle: CommonTextWidget.PoppinsRegular(
                                text: "Choose an existing photo",
                                color: greyAFA,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        _selectedImageFile != null
                            ? Image.file(
                                _selectedImageFile!,
                                height: 90,
                                width: 90,
                                fit: BoxFit.cover,
                              )
                            : userProfileController.userId.isNotEmpty && userProfileController.userImage.value.isNotEmpty
                                ? Image.network(
                                    "https://flight.go2trip.in/ProfileImages/${userProfileController.userImage.value}",
                                    height: 90,
                                    width: 90,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        appIcon,
                                        height: 90,
                                        width: 90,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                : Image.asset(appIcon, height: 90, width: 90),
                        SvgPicture.asset(editIcon),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Full Name",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.name,
                  controller: fullNameController,
                  hintText: "Entry Your Full Name",
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(16),
                    child: SvgPicture.asset(profileIcon),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: true,
                  keyboardType: TextInputType.text,
                  controller: genderController,
                  hintText: "Select Gender",
                  suffixIcon: const Icon(Icons.keyboard_arrow_down),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              title: const Text("Male"),
                              onTap: () {
                                genderController.text = "Male";
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text("Female"),
                              onTap: () {
                                genderController.text = "Female";
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text("Other"),
                              onTap: () {
                                genderController.text = "Other";
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: 10),
                CommonTextWidget.PoppinsMedium(
                  text: "Date of Birth",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  onTap: () async {
                    await CommonButtonWidget.pickDatePast(context);

                    final date = CommonButtonWidget.selectedDatePast.value;

                    dateOfBirthController.text = "${date.day.toString().padLeft(2, '0')}/"
                        "${date.month.toString().padLeft(2, '0')}/"
                        "${date.year}";
                  },
                  readOnly: true,
                  keyboardType: TextInputType.text,
                  controller: dateOfBirthController,
                  hintText: "Enter your DOB",
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SvgPicture.asset(calendarIcon),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Nationality",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.text,
                  controller: nationalityController,
                  hintText: "India",
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(16),
                    child: Image.asset(india, height: 16, width: 22),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Email ID",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.emailAddress,
                  controller: emailIdController,
                  hintText: "Enter your Email",
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(16),
                    child: SvgPicture.asset(emailIcon),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Mobile No.",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.number,
                  controller: mobileNumberController,
                  hintText: "Entry you Mobile No.",
                  // enabled: false, // Mobile number is read-only
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(16),
                    child: SvgPicture.asset(smartphoneIcon),
                  ),
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Address",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.streetAddress,
                  controller: addressController,
                  hintText: "Enter your Address",
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "State",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.text,
                  controller: stateController,
                  hintText: "Enter your State",
                ),
                SizedBox(height: 22),
                CommonTextWidget.PoppinsMedium(
                  text: "Pincode",
                  color: black2E2,
                  fontSize: 14,
                ),
                SizedBox(height: 10),
                CommonTextFieldWidget.TextFormField8(
                  readOnly: false,
                  keyboardType: TextInputType.number,
                  controller: pincodeController,
                  hintText: "Enter your Pincode",
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _uploadImageOnly() async {
    if (_selectedImageFile == null) {
      return;
    }
    // Get customerId from userId or SharedPref
    String customerId = userProfileController.userId.value;
    if (customerId.isEmpty) {
      customerId = await SharedPref.getDataString("customer_id") ?? "";
    }

    if (customerId.isEmpty) {
      Fluttertoast.showToast(msg: "Customer ID not found. Please login again.");
      return;
    }

    if (mounted) {
      setState(() {
        _isUploading = true;
      });
    }

    try {
      final uploadResponse = await B2cUserAccountApi.uploadProfilePic(
        customerId: customerId,
        imageFile: _selectedImageFile!,
      );

      if (uploadResponse["status"] == "1" || uploadResponse["status"] == 1) {
        Fluttertoast.showToast(
          msg: uploadResponse["ErrorMsg"] ?? "Profile picture uploaded successfully",
          backgroundColor: Colors.green,
        );

        // Refresh profile to get updated image URL
        try {
          final profileModel = await B2cUserAccountApi.getCustomerProfile(customerId);
          final profileResponse = profileModel.toJson();
          userProfileController.updateFromResponse(profileResponse);
          await SharedPref.saveUserData(profileResponse);
        } catch (e) {
          print("Error refreshing profile: $e");
        }
      } else {
        Fluttertoast.showToast(
          msg: uploadResponse["ErrorMsg"] ?? "Failed to upload image",
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      print("Error uploading profile pic: $e");
      Fluttertoast.showToast(
        msg: "Failed to upload profile picture: ${e.toString()}",
        backgroundColor: Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  Future<void> _updateUser() async {
    // Get customerId from userId or SharedPref
    String customerId = userProfileController.userId.value;
    if (customerId.isEmpty) {
      customerId = await SharedPref.getDataString("customer_id") ?? "";
    }

    if (customerId.isEmpty) {
      Fluttertoast.showToast(msg: "Customer ID not found. Please login again.");
      return;
    }

    setState(() {
      _isUploading = true;
    });

    try {
      // First upload profile picture if selected
      if (_selectedImageFile != null) {
        try {
          final uploadResponse = await B2cUserAccountApi.uploadProfilePic(
            customerId: customerId,
            imageFile: _selectedImageFile!,
          );

          // Check if status is "1" or 1 (string or int)
          if (uploadResponse["status"] == "1" || uploadResponse["status"] == 1) {
            Fluttertoast.showToast(
              msg: uploadResponse["ErrorMsg"] ?? "Profile picture uploaded successfully",
              backgroundColor: Colors.green,
            );
          } else {
            Fluttertoast.showToast(
              msg: uploadResponse["ErrorMsg"] ?? "Failed to upload image",
              backgroundColor: Colors.red,
            );
            print("tarun Image upload failed: ${uploadResponse["ErrorMsg"]}");
          }
        } catch (e) {
          print("Error uploading profile pic: $e");
          Fluttertoast.showToast(
            msg: "Failed to upload profile picture: ${e.toString()}",
            backgroundColor: Colors.red,
          );
        }
      }

      // Update profile
      String name = fullNameController.text;
      String gender = genderController.text;
      String dob = dateOfBirthController.text;
      String address = addressController.text;
      String state = stateController.text;
      String pincode = pincodeController.text;

      final response = await B2cUserAccountApi.updateCustomerProfile(
        customerId: customerId,
        name: name,
        gender: gender,
        dob: dob,
        address: address,
        state: state,
        pincode: pincode,
      );

      if (response["status"] == "1" || response["status"] == 1) {
        // Refresh profile data to get updated image URL
        try {
          final profileModel = await B2cUserAccountApi.getCustomerProfile(customerId);
          final profileResponse = profileModel.toJson();

          // Update controller
          userProfileController.updateFromResponse(profileResponse);

          // Save to SharedPref
          await SharedPref.saveUserData(profileResponse);
        } catch (e) {
          print("Error refreshing profile: $e");
        }

        Fluttertoast.showToast(msg: response["ErrorMsg"] ?? "Profile updated successfully");
        Get.back(); // Go back to MyAccountScreen
      } else {
        Fluttertoast.showToast(msg: response["ErrorMsg"] ?? "Failed to update profile");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error updating profile: ${e.toString()}");
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }
}
