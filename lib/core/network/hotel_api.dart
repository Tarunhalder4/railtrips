import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import '../utils/utills.dart';
import '../../features/flights/data/models/RequestModel/booking_report_request.dart';
import '../../features/hotels/data/models/RequestModel/hotel_book_request.dart';
import '../../features/hotels/data/models/RequestModel/hotel_booking_detail_request.dart';
import '../../features/hotels/data/models/RequestModel/hotel_cancel_booking_request.dart';
import '../../features/hotels/data/models/RequestModel/hotel_details_by_codes_request.dart';
import '../../features/hotels/data/models/RequestModel/hotel_search1_request.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_book_response.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_cancel_booking_response.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_details_response.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_list_response.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_search_response.dart';
import '../../features/hotels/data/models/ResponseModel/hotel_suggestion.dart';
import '../../features/hotels/data/models/ResponseModel/pre_book.dart'
    as pre_book_response;
import '../widgets/utils/comman_widget.dart';

class HotelApi {
  /////----------------------- FLIGHT API CALL ----------------------
  // static Future<List<CityModel>> getCitySuggestion(String cityQuery) async {
  //   checkAndSaveFlightToken();
  //   List<CityModel> responseJson;
  //   try {
  //     final baseUri = Uri.parse(Url.hotel_city_suggestion);
  //     final uri = baseUri.replace(path: "${baseUri.path}/$cityQuery");
  //     String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
  //
  //     final response = await http.get(uri, headers: {
  //       'Authorization': 'Bearer ${token.trim()}',
  //       'Content-Type': 'application/json',
  //     }).timeout(const Duration(seconds: 60));
  //
  //     responseJson = _responseCityList(response);
  //   } on SocketException {
  //     throw FetchDataException('No Internet Connection');
  //   }
  //   return responseJson;
  // }

  static Future<List<Data>> getHotelSuggestion(String cityQuery) async {
    checkAndSaveFlightToken();
    List<Data> responseJson;
    try {
      final baseUri = Uri.parse(Url.hotel_suggestion);
      final uri = baseUri.replace(path: "${baseUri.path}/$cityQuery");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer ${token.trim()}',
        'Content-Type': 'application/json',
      }).timeout(const Duration(seconds: 60));

      responseJson = _responseCityList(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  static Future<HotelListResponse> getHotelList(String cityId) async {
    checkAndSaveFlightToken();
    HotelListResponse responseModel;
    try {
      final baseUri = Uri.parse(Url.hotel_list);
      final uri = baseUri.replace(path: "${baseUri.path}/$cityId");
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http.get(uri, headers: {
        'Authorization': 'Bearer ${token.trim()}',
        'Content-Type': 'application/json',
      }).timeout(const Duration(seconds: 60));

      responseModel = _responseHotelList(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  static Future<HotelSearchResponse> search(HotelSearch1Request request) async {
    checkAndSaveFlightToken();
    HotelSearchResponse responseModel;
    try {
      final uri = Uri.parse(Url.hotel_search);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(request.toJson()))
          .timeout(const Duration(seconds: 120));

      responseModel = _responseHotelSearch(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  static Future<HotelDetailResponse> getHotelDetailsByCodes(
      HotelDetailsByCodesRequest request) async {
    checkAndSaveFlightToken();
    HotelDetailResponse responseModel;
    try {
      final uri = Uri.parse(Url.hotel_details);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(request.toJson()))
          .timeout(const Duration(seconds: 120));
      responseModel = _responseHotelDetailsByCodes(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  static Future<pre_book_response.PreBook> preBook(String bookingCode) async {
    checkAndSaveFlightToken();
    pre_book_response.PreBook responseModel;
    try {
      final uri = Uri.parse(Url.hotel_pre_book);
      String token =
          await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode({'bookingCode': bookingCode}))
          .timeout(const Duration(seconds: 120));

      responseModel = _responsePreBook(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  static Future<HotelBookResponse> book(HotelBookRequest request,
      {String? paymentId}) async {
    checkAndSaveFlightToken();
    HotelBookResponse responseModel;
    try {
      final uri = Uri.parse(Url.hotel_book);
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
      Map<String, dynamic> requestBody = request.toJson();
      requestBody['customerId'] = customerId;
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

      responseModel = _responseHotelBook(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  static Future<Map<String, dynamic>> hotelBookingReport(
      BookingReportRequest bookingReportRequest) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.hotelBookingReport);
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
      Map<String, dynamic> requestBody = bookingReportRequest.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 360));
      responseJson = _responseHotelBookingReport(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<Map<String, dynamic>> getBookingDetails(
      HotelBookingDetailRequest hotelBookingDetailRequest) async {
    checkAndSaveFlightToken();
    Map<String, dynamic> responseJson;
    try {
      // Construct the URL with booking ID and ref number
      final uri = Uri.parse(Url.hotelBookingDetails);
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
      Map<String, dynamic> requestBody = hotelBookingDetailRequest.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer ${token.trim()}',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(seconds: 60));

      responseJson = _getBookingDetailsResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  static Future<HotelCancelBookingResponse> cancelBooking(
      HotelCancelBookingRequest request) async {
    checkAndSaveFlightToken();
    HotelCancelBookingResponse responseModel;
    try {
      final uri = Uri.parse(Url.hotelCancelBooking);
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
      Map<String, dynamic> requestBody = request.toJson();
      requestBody['customerId'] = customerId;

      final response = await http
          .post(uri,
              headers: {
                'Authorization': 'Bearer ${token.trim()}',
                'Content-Type': 'application/json',
              },
              body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 120));

      responseModel = _responseHotelCancelBooking(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseModel;
  }

  /// ---------------------- RESPONSE HANDLERS ----------------------
  static List<Data> _responseCityList(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        final List<dynamic> jsonList = jsonResponse['data'] ?? [];
        return jsonList.map((e) => Data.fromJson(e)).toList();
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

  static HotelListResponse _responseHotelList(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return HotelListResponse.fromJson(jsonDecode(response.body));
      case 400:
        showErrorToast(response.body.toString());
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
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static HotelSearchResponse _responseHotelSearch(http.Response response) {
    switch (response.statusCode) {
      case 200:
        try {
          return HotelSearchResponse.fromJson(
            jsonDecode(response.body),
          );
        } catch (e, stackTrace) {
          throw Exception("Failed to parse response");
        }
      case 400:
        showErrorToast(response.body.toString());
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
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static HotelDetailResponse _responseHotelDetailsByCodes(
      http.Response response) {
    switch (response.statusCode) {
      case 200:
        {
          HotelDetailResponse hotelDetailResponse =
              HotelDetailResponse.fromJson(jsonDecode(response.body));
          return hotelDetailResponse;
        }
      case 400:
        showErrorToast(response.body.toString());
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
      case 403:
      case 402:
        showErrorToast(response.body.toString());
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static pre_book_response.PreBook _responsePreBook(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return pre_book_response.PreBook.fromJson(jsonDecode(response.body));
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

  static HotelBookResponse _responseHotelBook(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return HotelBookResponse.fromJson(jsonDecode(response.body));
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

  static Map<String, dynamic> _responseHotelBookingReport(
      http.Response response) {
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
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  static Map<String, dynamic> _getBookingDetailsResponse(
      http.Response response) {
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

  static HotelCancelBookingResponse _responseHotelCancelBooking(
      http.Response response) {
    switch (response.statusCode) {
      case 200:
        return HotelCancelBookingResponse.fromJson(jsonDecode(response.body));
      case 400:
        showErrorToast(response.body.toString());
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
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }
}
