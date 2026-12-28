import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../features/flights/data/models/RequestModel/new_flight_search_request.dart';
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import '../utils/utills.dart';
import '../../features/flights/data/models/ResponseModel/response_model.dart';
import '../../features/flights/data/models/RequestModel/book_lcc_request.dart';
import '../../features/flights/data/models/RequestModel/booking_report_request.dart';
import '../../features/flights/data/models/RequestModel/cancel_ticket_request.dart';
import '../../features/flights/data/models/RequestModel/cancellation_charges_request.dart';
//import '../../features/flights/data/models/ResponseModel/pnr_details_model.dart';
import '../widgets/utils/comman_widget.dart';
import '../storage/shared_pref.dart';

class FlightApi {
  ///---------------- Flight API CALL ------------------
  static Future<List<Airport>> getAirport(String query) async {
    checkAndSaveFlightToken();
    List<Airport> responseJson;
    try {
      final baseUri = Uri.parse(Url.getAirport);
      final updatedPath = "${baseUri.path}/$query";
      final uri = baseUri.replace(path: updatedPath);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer ${token.trim()}', // Add the token here
        'Content-Type': 'application/json', // Set the content type to JSON
      }).timeout(const Duration(seconds: 360));
      responseJson = _responseGetAirport(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> flightSearch(
      FlightSearchRequest flightSearchRequest) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.flight_search);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(flightSearchRequest.toJson()))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> fareQuote(
      String traceId, String resultIndex) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.fareQuote);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, String> requestBody = {
        "agentId": SharedPref.agentId,
        "traceId": traceId,
        "resultIndex": resultIndex,
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> fareRule(
      String traceId, String resultIndex) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.fareRule);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, String> requestBody = {
        "agentId": SharedPref.agentId,
        "traceId": traceId,
        "resultIndex": resultIndex,
      };

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> ssr(
      String traceId, String resultIndex) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final Map<String, String> requestBody = {
        "agentId": SharedPref.agentId,
        "traceId": traceId,
        "resultIndex": resultIndex,
      };

      final uri = Uri.parse(Url.ssr);
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      if (response.statusCode == 403 &&
          response.body.toLowerCase().contains("no ssr details found")) {
        return {
          "Response": {
            "ResponseStatus": 1,
            "Error": {"ErrorCode": 0, "ErrorMessage": ""},
            "TraceId": traceId,
            "Baggage": [],
            "MealDynamic": [],
            "SeatDynamic": [],
            "SpecialServices": []
          }
        };
      }
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> bookLCC(BookLCCRequest bookLccRequest,
      {String? paymentId}) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId and paymentId to request body
      Map<String, dynamic> requestBody = bookLccRequest.toJson();
      requestBody['customerId'] = customerId;
      requestBody['paymentId'] =
          paymentId ?? ""; // Use provided paymentId or blank

      final uri = Uri.parse(Url.bookLcc);
      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));

      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> bookNonLCC(
      BookNonLCCRequest bookNonLccRequest,
      {String? paymentId}) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId and paymentId to request body
      Map<String, dynamic> requestJson = bookNonLccRequest.toJson();
      requestJson['customerId'] = customerId;
      requestJson['paymentId'] =
          paymentId ?? ""; // Use provided paymentId or blank

      final uri = Uri.parse(Url.bookNonLcc);

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestJson))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<Map<String, dynamic>> bookingReport(
      BookingReportRequest bookingReportRequest) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.bookingReport);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId to request body
      Map<String, dynamic> requestBody = bookingReportRequest.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _responseMyTrips(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  // Get booking details for ticket generation
  static Future<Map<String, dynamic>> getBookingDetails(String refNum) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      // Construct the URL with booking ID and ref number
      final uri =
          Uri.parse("${Url.bookingDetails}/${SharedPref.agentId}/$refNum");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId to request body
      Map<String, dynamic> requestBody = {
        'customerId': customerId,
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

  static Future<Map<String, dynamic>> cancellationCharges(
      CancellationChargesRequest cancellationChargesRequest) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.cancellationCharges);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId to request body
      Map<String, dynamic> requestBody = cancellationChargesRequest.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      //responseJson = null;
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> cancelTicket(
      CancelTicketRequest cancelTicketRequest, bool isBus) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      Uri uri;
      if (isBus) {
        uri = Uri.parse(Url.cancelTicket);
      } else {
        uri = Uri.parse(Url.bus_cancel_ticket);
      }

      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ??
            userData['customerId']?.toString() ??
            "";
      }

      // Add customerId to request body
      Map<String, dynamic> requestBody = cancelTicketRequest.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}', // Add the token here
                'Content-Type':
                    'application/json', // Set the content type to JSON
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  /// ---------------------- RESPONSE HANDLERS ----------------------
  static List<Airport> _responseGetAirport(http.Response response) {
    switch (response.statusCode) {
      case 200:
        if (response.statusCode == 200) {
          List<dynamic> jsonData = jsonDecode(response.body);
          List<Airport> airPort =
              jsonData.map((data) => Airport.fromJson1(data)).toList();
          return airPort;
        } else {
          throw Exception('Failed to load airports');
        }
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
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
        showErrorToast(response.body.toString());
        // Get.snackbar(
        //   'Api Error',
        //   response.body.toString(),
        //   snackPosition: SnackPosition.TOP,
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
        throw UnauthorisedException(response.body.toString());
      case 403:
      case 402:
        showErrorToast(response.body.toString());
        // Fluttertoast.showToast(
        //     msg: response.body.toString(), toastLength: Toast.LENGTH_SHORT);
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        // Fluttertoast.showToast(
        //     msg: response.body.toString(), toastLength: Toast.LENGTH_SHORT);
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static Map<String, dynamic> _responseMyTrips(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
        SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, 0);
        checkAndSaveFlightToken();
        throw UnauthorisedException(response.body.toString());
      case 403:
        // Fluttertoast.showToast(
        //     msg: response.body.toString(), toastLength: Toast.LENGTH_SHORT);
        throw UnauthorisedException(response.body.toString());
      default:
        // Fluttertoast.showToast(
        //     msg: response.body.toString(), toastLength: Toast.LENGTH_SHORT);
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }
}
