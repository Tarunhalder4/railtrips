import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import '../utils/utills.dart';
import '../../features/buses/data/models/boarding_points_response.dart';
import '../../features/buses/data/models/bus_booking_request.dart';
import '../../features/buses/data/models/bus_city.dart';

class BusApi {
  /// ---------------------- BUSES API CALL ----------------------
  static Future<List<BusCity>> getSuggestion(String query) async {
    checkAndSaveFlightToken();
    List<BusCity> responseJson;
    try {
      final baseUri = Uri.parse(Url.bus_suggestion);
      final uri = baseUri.replace(path: "${baseUri.path}/$query");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer ${token.trim()}',
        'Content-Type': 'application/json',
      }).timeout(const Duration(seconds: 60));

      responseJson = _responseGetSuggestion(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> searchBuses({
    required String journeyDate,
    required String originCityId,
    required String destinationCityId,
  }) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.bus_search);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final body = {
        "agentId": SharedPref.agentId,
        "journeyDate": journeyDate, // YYYY-MM-DD
        "origin": originCityId,
        "destination": destinationCityId,
        "responseType": "3"
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 120));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> getSeatLayout({
    required String traceId,
    required String resultIndex,
  }) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.bus_seat_layout);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final body = {
        "agentId": SharedPref.agentId,
        "traceId": traceId,
        "resultIndex": resultIndex,
        "responseType": "3"
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 120));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<GetBusRouteDetailResponse> getBoardingPoints({
    required String traceId,
    required String resultIndex,
  }) async {
    GetBusRouteDetailResponse responseJson;
    checkAndSaveFlightToken();
    try {
      final uri = Uri.parse(Url.bus_boarding_points);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final body = {
        "agentId": SharedPref.agentId,
        "traceId": traceId,
        "resultIndex": resultIndex,
        "responseType": "3"
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(body))
          .timeout(const Duration(seconds: 120));

      responseJson = _responseBoardingPoints(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> holdSeat({
    required BusBookingRequest busBookingRequest,
  }) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.bus_hold_seat);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId to request body
      Map<String, dynamic> requestBody = busBookingRequest.toJson();
      requestBody['customerId'] = customerId;

      // Debug: Print price information for each passenger
      if (requestBody['passenger'] != null) {
        List<dynamic> passengers = requestBody['passenger'] as List<dynamic>;
        for (var i = 0; i < passengers.length; i++) {
          var passenger = passengers[i] as Map<String, dynamic>;
          var seat = passenger['seat'] as Map<String, dynamic>;
          var price = seat['price'] as Map<String, dynamic>;
        }
      }

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 120));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> bookTicket({
    required BusBookingRequest busBookingRequest,
    String? paymentId,
  }) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.bus_book_ticket);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId and paymentId to request body
      Map<String, dynamic> requestBody = busBookingRequest.toJson();
      requestBody['customerId'] = customerId;
      requestBody['customer_id'] = customerId;
      requestBody['paymentId'] =
          paymentId ?? ""; // Use provided paymentId or blank

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 120));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  /// ---------------------- RESPONSE HANDLER ----------------------
  static List<BusCity> _responseGetSuggestion(http.Response response) {
    switch (response.statusCode) {
      case 200:
        List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((data) => BusCity.fromJson(data)).toList();
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
        throw UnauthorisedException(response.body.toString());
      case 403:
      case 404:
      case 500:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error while communicating with server: ${response.statusCode}');
    }
  }

  static Map<String, dynamic> _response(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
        throw UnauthorisedException(response.body.toString());
      case 403:
      case 404:
      case 500:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error while communicating with server: ${response.statusCode}');
    }
  }

  static GetBusRouteDetailResponse _responseBoardingPoints(
      http.Response response) {
    switch (response.statusCode) {
      case 200:
        Map<String, dynamic> jsonData = jsonDecode(response.body);
        return GetBusRouteDetailResponse.fromJson(jsonData);
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
        throw UnauthorisedException(response.body.toString());
      case 403:
      case 404:
      case 500:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error while communicating with server: ${response.statusCode}');
    }
  }
}
