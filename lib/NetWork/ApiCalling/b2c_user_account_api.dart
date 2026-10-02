import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/NetWork/app_exception.dart';
import 'package:makeyourtripapp/NetWork/url.dart';
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/comman_widget/comman_widget.dart';
import '../../Utils/shared_pref.dart';
import '../../Model/B2cAccountModel/b2c_customer_profile_model.dart';

class B2cUserAccountApi {
  /// Generate OTP for mobile or email
  ///
  /// [mobile] - Mobile number (optional, can be empty string)
  /// [email] - Email address (optional, can be empty string)
  ///
  /// Returns: Map with success and message
  static Future<Map<String, dynamic>> generateOTP({
    required String mobile,
    required String email,
  }) async {
    print("tarun generateOTP Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.customerGenerateOTP);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      print("tarun $token");
      final Map<String, String> requestBody = {
        "Mobile": mobile,
        "Email": email,
      };

      final response = await http
          .post(uri,
          headers: {
            'Authorization': 'Bearer ${token.trim()}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Verify OTP for mobile and/or email
  ///
  /// [mobile] - Mobile number
  /// [email] - Email address
  /// [mobileOTP] - OTP received on mobile
  /// [emailOTP] - OTP received on email
  ///
  /// Returns: Map with success and message
  static Future<Map<String, dynamic>> verifyOTP({
    required String mobile,
    required String email,
    required String mobileOTP,
    required String emailOTP,
  }) async {
    print("tarun verifyOTP Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.customerVerifyOTP);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, String> requestBody = {
        "Mobile": mobile,
        "Email": email,
        "MobileOTP": mobileOTP,
        "EmailOTP": emailOTP,
        'agentId': SharedPref.agentId,
      };

      final response = await http
          .post(uri,
          headers: {
            'Authorization': 'Bearer ${token.trim()}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Create or Get Customer
  ///
  /// [agentId] - Agent ID
  /// [mobile] - Mobile number
  /// [email] - Email address
  /// [name] - Customer name
  ///
  /// Returns: Map with customerId, agentId, name, phone, email, message, etc.
  static Future<Map<String, dynamic>> createOrGetCustomer({
    required String agentId,
    required String mobile,
    required String email,
    required String name,
  }) async {
    print("tarun createOrGetCustomer Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.customerCreateOrGet);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, String> requestBody = {
        "agentId": agentId,
        "Mobile": mobile,
        "Email": email,
        "Name": name,
      };

      final response = await http
          .post(uri,
          headers: {
            'Authorization': 'Bearer ${token.trim()}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Get Customer Profile by customerId
  ///
  /// [customerId] - Customer ID
  ///
  /// Returns: B2cCustomerProfileModel with customer profile data
  static Future<B2cCustomerProfileModel> getCustomerProfile(
    String customerId,
  ) async {
    print("tarun getCustomerProfile Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse("${Url.customerProfile}$customerId");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return B2cCustomerProfileModel.fromJson(responseJson);
  }

  /// Update Customer Profile
  ///
  /// [customerId] - Customer ID
  /// [name] - Customer name
  /// [gender] - Gender
  /// [dob] - Date of birth
  /// [address] - Address
  /// [state] - State
  /// [pincode] - Pincode
  ///
  /// Returns: Map with status and ErrorMsg
  static Future<Map<String, dynamic>> updateCustomerProfile({
    required String customerId,
    required String name,
    required String gender,
    required String dob,
    required String address,
    required String state,
    required String pincode,
  }) async {
    print("tarun updateCustomerProfile Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.customerUpdateProfile);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, dynamic> requestBody = {
        "customerId": customerId,
        "name": name,
        "gender": gender,
        "dob": dob,
        "address": address,
        "state": state,
        "pincode": pincode,
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Upload Profile Picture
  ///
  /// [customerId] - Customer ID
  /// [imageFile] - Image file to upload
  ///
  /// Returns: Map with status and ErrorMsg
  static Future<Map<String, dynamic>> uploadProfilePic({
    required String customerId,
    required File imageFile,
  }) async {
    print("tarun uploadProfilePic Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse("${Url.customerUploadProfilePic}?customerId=$customerId");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      // Create multipart request
      var request = http.MultipartRequest('POST', uri);
      
      // Add headers
      request.headers['Authorization'] = 'Bearer ${token.trim()}';
      
      // Check if file exists
      if (!await imageFile.exists()) {
        throw Exception("Image file does not exist");
      }
      
      // Add image file
      String fileName = imageFile.path.split('/').last;
      // Ensure file extension is preserved
      if (!fileName.contains('.')) {
        fileName = '$fileName.jpg';
      }
      
      var multipartFile = await http.MultipartFile.fromPath(
        'profileImage',
        imageFile.path,
        filename: fileName,
      );
      request.files.add(multipartFile);

      print("tarun Uploading file: $fileName, path: ${imageFile.path}, size: ${await imageFile.length()} bytes");

      // Send request
      var streamedResponse = await request.send().timeout(const Duration(seconds: 60));
      var response = await http.Response.fromStream(streamedResponse);
      
      print("tarun Upload response status: ${response.statusCode}");
      print("tarun Upload response body: ${response.body}");

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Update Mobile or Email with OTP verification
  ///
  /// [customerId] - Customer ID
  /// [mobile] - Mobile number (can be empty string if not updating)
  /// [email] - Email address (can be empty string if not updating)
  /// [mobileOTP] - OTP received on mobile (can be empty string if not updating mobile)
  /// [emailOTP] - OTP received on email (can be empty string if not updating email)
  ///
  /// Returns: Map with status and ErrorMsg
  static Future<Map<String, dynamic>> updateMobileEmail({
    required String customerId,
    required String mobile,
    required String email,
    required String mobileOTP,
    required String emailOTP,
  }) async {
    print("tarun updateMobileEmail Api call");
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.customerUpdateMobileEmail);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, dynamic> requestBody = {
        "customerId": customerId,
        "mobile": mobile,
        "email": email,
        "mobileOTP": mobileOTP,
        "emailOTP": emailOTP,
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 60));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// Get Customer Image with Authentication
  ///
  /// [imageName] - Image file name (e.g., "d2a6c897-def4-4a82-a312-b09e689f1d22.jpg")
  ///
  /// Returns: Image bytes (Uint8List) or throws exception on error
  static Future<List<int>> getCustomerImage(String imageName) async {
    print("tarun getCustomerImage Api call");
    checkAndSaveFlightToken();
    try {
      if (imageName.isEmpty) {
        throw Exception("Image name cannot be empty");
      }
      
      // Remove leading slash if present
      String cleanImageName = imageName.startsWith('/') 
          ? imageName.substring(1) 
          : imageName;
      
      final uri = Uri.parse("${Url.customerImageBaseUrl}$cleanImageName");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'accept': '*/*',
        },
      ).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        print("tarun Image fetch failed with status: ${response.statusCode}");
        print("tarun ${response.body}");
        throw FetchDataException('Failed to fetch image: ${response.statusCode}');
      }
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
  }

  /// Handle API response
  static Map<String, dynamic> _response(http.Response response) {
    print("tarun ${response.statusCode}");
    print("tarun ${response.body}");
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      case 400:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
      case 403:
      case 402:
        showErrorToast(response.body.toString());
        print("tarun ${response.body.toString()}");
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        print("tarun ${response.body.toString()}");
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }
}
