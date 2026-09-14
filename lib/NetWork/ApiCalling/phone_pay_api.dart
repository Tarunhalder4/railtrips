import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/comman_widget/comman_widget.dart';
import '../../Utils/shared_pref.dart';
import '../app_exception.dart';
import '../url.dart';

class PhonePayApi {
  // static const String _baseUrl =
  //     "https://api-preprod.phonepe.com/apis/pg-sandbox";

  static Future<Map<String, dynamic>> fetchAccessToken(
  //     {
  //   required String clientId,
  //   required String clientSecret,
  //   required String clientVersion,
  //   String grantType = "client_credentials",
  // }
  ) async {
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.phonePayAuthToken);
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      // final formBody = [
      //   "client_id=${Uri.encodeQueryComponent(clientId.trim())}",
      //   "client_secret=${Uri.encodeQueryComponent(clientSecret.trim())}",
      //   "client_version=${Uri.encodeQueryComponent(clientVersion.trim())}",
      //   "grant_type=${Uri.encodeQueryComponent(grantType.trim())}",
      // ].join("&");
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
                //'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
               // 'Accept': 'application/json',
              },
          // body: {
          // "client_id": "TRIPELCUAT_250912114526",
          // "client_version": "1",
          // "client_secret": clientSecret,
          // "grant_type": "client_credentials",
          // },
              encoding: utf8)
          .timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> createSdkOrder({
    required String accessToken,
    required String merchantOrderId,
    required int amount,
   // int expireAfter = 1200,
  }) async {
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.phonePayCreateOrder);
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      // final body = {
      //   "merchantOrderId": merchantOrderId,
      //   "amount": amount,
      //   "expireAfter": expireAfter,
      //   "paymentFlow": {
      //     "type": "PG_CHECKOUT",
      //   }
      // };
      final body = {
        "authToken": accessToken,
        "orderId":merchantOrderId,
        "amount":amount        //paise
      };
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
                // 'Authorization': 'O-Bearer ${accessToken.trim()}',
                // 'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> getStatus({
    required String authToken,
    required String orderId,
  }) async {
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.phonePayGetStatus);
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      // final body = {
      //   "merchantOrderId": merchantOrderId,
      //   "amount": amount,
      //   "expireAfter": expireAfter,
      //   "paymentFlow": {
      //     "type": "PG_CHECKOUT",
      //   }
      // };
      final body = {
        "authToken": authToken,
        "orderId": orderId,
      };
      final response = await http
          .post(uri,
          headers: {
            'Authorization': 'Bearer ${token.trim()}',
            'Content-Type': 'application/json',
            // 'Authorization': 'O-Bearer ${accessToken.trim()}',
            // 'Content-Type': 'application/json',
          },
          body: jsonEncode(body))
          .timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> refundInitiate({
    required String authToken,
    required String orderId,
    required String refundId,
    required int amount,
  }) async {
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.phonePayRefundInitiate);
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final body = {
        "authToken": authToken,
        "orderId": orderId,
        "refundId": refundId,
        "amount": amount,
      };
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> refundStatus({
    required String authToken,
    required String refundId,
  }) async {
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.phonePayRefundStatus);
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final body = {
        "authToken": authToken,
        "refundId": refundId,
      };
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Map<String, dynamic> _response(http.Response response) {
    print("tarun ${response.statusCode}");
    print("tarun ${response.body}");
    switch (response.statusCode) {
      case 200:
      case 201:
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
            'Error accured while communicating with server'
            'with status code'
            '${response.statusCode}');
    }
  }
}
