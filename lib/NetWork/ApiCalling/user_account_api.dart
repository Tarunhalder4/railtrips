import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/Model/ResponseModel/token_response.dart';
import 'package:makeyourtripapp/NetWork/app_exception.dart';
import 'package:makeyourtripapp/NetWork/url.dart';
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/shared_pref.dart';

class UserAccountApi {
  static Future<TokenResponse?> getGetToken() async {
    TokenResponse? responseJson;
    try {
      Uri uri = Uri.parse(Url.flightTokenUrl);
      Map<String, dynamic> payload = {
        // 'username': 'Tech1',
        // 'password': 'Tech8878',
        'username': Url.user_name,
        'password': Url.password,
      };

      final response = await http
          .post(uri,
              headers: {
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(payload))
          .timeout(const Duration(seconds: 20));

      print(response.body);
      responseJson = _returnToken(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static TokenResponse? _returnToken(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return TokenResponse(
          token: jsonData["token"] ?? "",
          agentId: jsonData["agentId"] ?? "",
          expires: jsonData["expires"] ?? "",
        );
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static Map<String, dynamic> _response(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static Future<Map<String, dynamic>> sendOTP(
      String loginType, String emailormobile) async {
    await checkAndSaveUserAccountToken();
    Map<String, dynamic> responseJson;
    try {
      final Map<String, dynamic> requestBody = {
        "loginType": loginType,
        "emailormobile": emailormobile // Include other required fields
      };

      final uri = Uri.parse(Url.sendOtp);
      String token =
          await SharedPref.getDataString(SharedPref.USER_TOKEN) ?? "";

      final response = await http
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer ${token.trim()}', // Add the token here
              'Content-Type':
                  'application/json', // Set the content type to JSON
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 360));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> verifyOTP(
      String loginType, String emailormobile, String otp) async {
    checkAndSaveUserAccountToken();
    Map<String, dynamic> responseJson;
    try {
      final Map<String, dynamic> requestBody = {
        'loginType': loginType,
        'emailormobile': emailormobile,
        'otp': otp,
        'agentId': SharedPref.agentId,
      };

      final uri = Uri.parse(Url.verifyOTP);
      String token =
          await SharedPref.getDataString(SharedPref.USER_TOKEN) ?? "";

      final response = await http
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer ${token.trim()}', // Add the token here
              'Content-Type':
                  'application/json', // Set the content type to JSON
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 360));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> customerProfile(String user_id) async {
    checkAndSaveUserAccountToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse("${Url.customerProfileById}$user_id");

      String token =
          await SharedPref.getDataString(SharedPref.USER_TOKEN) ?? "";
      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer ${token.trim()}', // Add the token here
        'Content-Type': 'application/json', // Set the content type to JSON
      }).timeout(const Duration(seconds: 360));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> updateCustomerProfile(
      String userId,
      String name,
      String gender,
      String dob,
      String nationality,
      String userImage) async {
    checkAndSaveUserAccountToken();
    Map<String, dynamic> responseJson;
    try {
      Map<String, dynamic> requestBody = {
        "user_id": userId,
        "name": name,
        "gender": gender,
        "dob": dob,
        "nationality": nationality,
        "user_image": userImage
      };

      final uri = Uri.parse(Url.updateCustomerProfile);

      String token =
          await SharedPref.getDataString(SharedPref.USER_TOKEN) ?? "";
      final response = await http
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer ${token.trim()}', // Add the token here
              'Content-Type': 'application/json'
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 360));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }
}
