import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../core/widgets/navigationBar/navigation_controller.dart';
import '../../core/network/b2c_user_account_api.dart';
import '../../core/storage/shared_pref.dart';
import '../flights/presentation/controller/user_profile_data_controller.dart';

class EmailPhoneVerifyScreen extends StatefulWidget {
  const EmailPhoneVerifyScreen({Key? key}) : super(key: key);

  @override
  State<EmailPhoneVerifyScreen> createState() => _EmailPhoneVerifyScreenState();
}

class _EmailPhoneVerifyScreenState extends State<EmailPhoneVerifyScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final NavigationController navigationController =
  Get.find<NavigationController>();

  final RxString _emailError = "".obs;
  final RxString _otpError = "".obs;

  final RxBool _isLoading = false.obs;
  final RxBool _isOTPGenerated = false.obs;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  // bool _validateMobile(String mobile) {
  //   if (mobile.isEmpty) {
  //     _mobileError.value = "Mobile number is required";
  //     return false;
  //   }
  //   if (mobile.length != 10) {
  //     _mobileError.value = "Please enter a valid 10-digit mobile number";
  //     return false;
  //   }
  //   _mobileError.value = "";
  //   return true;
  // }

  bool _validateEmail(String email) {
    if (email.isEmpty) {
      _emailError.value = "Email is required";
      return false;
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _emailError.value = "Please enter a valid email address";
      return false;
    }

    _emailError.value = "";
    return true;
  }

  bool _validateOTP(String otp) {
    if (otp.isEmpty) {
      _otpError.value = "OTP is required";
      return false;
    }
    if (otp.length < 4) {
      _otpError.value = "Please enter a valid OTP";
      return false;
    }
    _otpError.value = "";
    return true;
  }

  Future<void> _generateOTP() async {
    final email = _emailController.text.trim();

    // Validate mobile field
    bool isEmailValid = _validateEmail(email);

    if (!isEmailValid) {
      return;
    }

    _isLoading.value = true;

    try {
      final response = await B2cUserAccountApi.generateOTP(
        mobile: "",
        email: email, // Empty string as email is not required
      );

      _isLoading.value = false;

      if (response["success"] == true) {
        Get.snackbar(
          'Success',
          response["message"] ?? "OTP generated successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        setState(() {
          _isOTPGenerated.value = true;
        });
      } else {
        Get.snackbar(
          'Error',
          response["message"] ?? "Failed to generate OTP",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar(
        'Error',
        e.toString().replaceAll("Exception: ", ""),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }

  Future<void> _verifyOTP() async {
    final email = _emailController.text.trim();
    final otp = _otpController.text.trim();

    // Validate OTP
    if (!_validateOTP(otp)) {
      return;
    }

    _isLoading.value = true;

    try {
      final response = await B2cUserAccountApi.verifyOTP(
        mobile: "",
        email: email, // Empty string as email is not required
        mobileOTP: otp,
        emailOTP: otp, // Use same OTP for email field
      );

      _isLoading.value = false;

      if (response["success"] == true) {
        // Call CreateOrGet Customer API after successful OTP verification
        try {
          final createOrGetResponse = await B2cUserAccountApi.createOrGetCustomer(
            agentId: SharedPref.agentId,
            mobile: "",
            email: email, // Empty string as email is not required
            name: "Guest",
          );

          if (createOrGetResponse["customerId"] != null) {
            // Save customer ID for later use
            String customerId = createOrGetResponse["customerId"].toString();
            await SharedPref.saveDataInString("customer_id", customerId);

            // Fetch customer profile and update controller
            try {
              // Get customer profile model
              final profileModel = await B2cUserAccountApi.getCustomerProfile(customerId);

              // Convert model to Map for controller and SharedPref
              final profileResponse = profileModel.toJson();

              // Update UserProfileDataController
              final UserProfileDataController userProfileController = Get.find<UserProfileDataController>();
              userProfileController.updateFromResponse(profileResponse);

              // Save user data to SharedPref
              await SharedPref.saveUserData(profileResponse);

              // Show success message
              Get.snackbar(
                'Success',
                'Profile verified successfully',
                snackPosition: SnackPosition.TOP,
                backgroundColor: Colors.green,
                colorText: Colors.white,
                duration: const Duration(seconds: 1),
              );

              // Wait a moment for snackbar to show, then go back
              await Future.delayed(const Duration(milliseconds: 500));
              // Go back to previous screen, closing any overlays
              Get.back(closeOverlays: true);
              // navigationController.pageIndex.value = 0;
            } catch (e) {
              // Even if profile fetch fails, still go back
              // The profile will be loaded when user opens My Account
              Get.snackbar(
                'Warning',
                'Profile created but could not load details. Please try again later.',
                snackPosition: SnackPosition.TOP,
                backgroundColor: Colors.orange,
                colorText: Colors.white,
                duration: const Duration(seconds: 1),
              );
              // Wait a moment for snackbar to show, then go back
              await Future.delayed(const Duration(milliseconds: 500));
              Get.back(closeOverlays: true);
            }
          } else {
            Get.snackbar(
              'Error',
              "Failed to create/get customer",
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.red,
              colorText: Colors.white,
              duration: const Duration(seconds: 3),
            );
          }
        } catch (e) {
          Get.snackbar(
            'Error',
            "Failed to create customer: ${e.toString()}",
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
            duration: const Duration(seconds: 3),
          );
        }
      } else {
        Get.snackbar(
          'Error',
          response["message"] ?? "OTP verification failed",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading.value = false;
      });
      Get.snackbar(
        'Error',
        e.toString().replaceAll("Exception: ", ""),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Email Verification"),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Obx(() => SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Mobile Number Field
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Entry Email Address",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),

                const SizedBox(height: 8),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  //maxLength: 10,
                  enabled: !_isOTPGenerated.value,
                  // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "Enter Email number",
                    errorText: _emailError.value.isNotEmpty ? _emailError.value : null,
                    counterText: "",
                  ),
                ),
                const SizedBox(height: 30),

                // Generate OTP Button (shown only when OTP is not generated)
                if (!_isOTPGenerated.value) ...[
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        disabledBackgroundColor: Theme.of(context).colorScheme.onPrimary,
                      ),
                      onPressed: _isLoading.value ? null : _generateOTP,
                      child: _isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              "Generate OTP",
                              style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.onPrimary),
                            ),
                    ),
                  ),
                ],

                // OTP Field (shown only after OTP is generated)
                if (_isOTPGenerated.value) ...[
                  const SizedBox(height: 10),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Enter OTP",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: "Enter OTP",
                      errorText: _otpError.value.isNotEmpty ? _otpError.value : null,
                      counterText: "",
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Verify OTP Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        disabledBackgroundColor: Colors.grey,
                      ),
                      onPressed: _isLoading.value ? null : _verifyOTP,
                      child: _isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Text(
                              "Verify OTP",
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                    ),
                  ),
                ],

                const SizedBox(height: 50),

                if (_isLoading.value)
                  SizedBox(
                    height: 40,
                    width: 40,
                    child: CircularProgressIndicator(
                      color: Colors.blue,
                      backgroundColor: Colors.grey.shade300,
                      strokeWidth: 5,
                    ),
                  ),
              ],
            ),
          )),
    );
  }
}
