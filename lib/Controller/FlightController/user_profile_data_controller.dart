import 'package:get/get.dart';
import '../../Utils/shared_pref.dart';

class UserProfileDataController extends GetxController {
  var name = "".obs;
  var birthday = "".obs;
  var gender = "".obs;
  var maritalStatus = "".obs;
  var yourAddress = "".obs;
  var userId = "".obs;
  var pincode = "".obs;
  var userImage = "".obs;
  var mobile = "".obs;
  var email = "".obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserDataFromSharedPref();
  }

  Future<void> _loadUserDataFromSharedPref() async {
    try {
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        updateFromResponse(userData);
      }
    } catch (e) {
      print("Error loading user data from SharedPref in controller: $e");
    }
  }

  void setUserData({
    required String name,
    required String birthday,
    required String gender,
    required String maritalStatus,
    required String yourAddress,
    required String userId,
    required String pincode,
    required String userImage,
    required String mobile,
    required String email,
  }) {
    this.name.value = name;
    this.birthday.value = birthday;
    this.gender.value = gender;
    this.maritalStatus.value = maritalStatus;
    this.yourAddress.value = yourAddress;
    this.userId.value = userId;
    this.pincode.value = pincode;
    this.userImage.value = userImage;
    this.mobile.value = mobile;
    this.email.value = email;
  }

  void clear() {
    name.value = "";
    birthday.value = "";
    gender.value = "";
    maritalStatus.value = "";
    yourAddress.value = "";
    userId.value = "";
    pincode.value = "";
    userImage.value = "";
    mobile.value = "";
    email.value = "";
  }

  void updateFromResponse(Map<String, dynamic>? response) {
    if (response == null) return; // If response is null, do nothing

    // Handle both old and new API response formats
    name.value = response["name"] ?? "";
    birthday.value = response["dob"] ?? "";
    gender.value = response["gender"] ?? "";
    maritalStatus.value = response["marital_status"] ?? "";
    
    // Handle address field (new API uses "address", old uses "your_address")
    yourAddress.value = response["address"] ?? response["your_address"] ?? "";
    
    // Handle userId (new API uses "customer_id", old uses "user_id")
    userId.value = response["customer_id"]?.toString() ?? response["user_id"]?.toString() ?? "";
    
    pincode.value = response["pincode"] ?? "";
    
    // Handle profile image (new API uses "profile_image", old uses "user_image")
    userImage.value = response["profile_image"] ?? response["user_image"] ?? "";
    
    // Handle mobile/phone (new API uses "phone", old uses "mobile")
    mobile.value = response["phone"] ?? response["mobile"] ?? "";
    
    email.value = response["email"] ?? "";
    
    // Handle state field if present
    if (response["state"] != null) {
      // You can add a state field to the controller if needed
      // state.value = response["state"] ?? "";
    }
  }

  void updateUserField(String field, String value) {
    switch (field) {
      case "name":
        name.value = value;
        break;
      case "birthday":
        birthday.value = value;
        break;
      case "gender":
        gender.value = value;
        break;
      case "maritalStatus":
        maritalStatus.value = value;
        break;
      case "yourAddress":
        yourAddress.value = value;
        break;
      case "userId":
        userId.value = value;
        break;
      case "pincode":
        pincode.value = value;
        break;
      case "userImage":
        userImage.value = value;
        break;
      case "mobile":
        mobile.value = value;
        break;
      case "email":
        email.value = value;
        break;
    }
  }
}
