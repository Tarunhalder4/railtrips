import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../utils/utills.dart';
import '../../features/flights/data/models/ResponseModel/token_response.dart';
import '../../features/railways/data/get_tarin_payment_response.dart';
import '../../features/railways/data/get_train_booking_response.dart';
import '../../features/railways/data/login_or_signup_response.dart';
import '../../features/railways/data/otp_verify_response.dart';
import '../../features/railways/data/train_booking_request.dart';
import '../../features/railways/data/train_booking_response.dart';
import '../../features/railways/data/train_rout_response.dart';
import '../../features/railways/data/train_search_response.dart';
import '../../features/railways/data/train_station.dart';
import '../storage/shared_pref.dart';
import '../utils/app_exception.dart';
import '../constants/url.dart';

class TrainApi {
  ///---------------- Train API CALL ------------------
  static Future<TokenResponse?> getGetToken() async {
    TokenResponse? responseJson;
    try {
      Uri uri = Uri.parse("${Url.train_base_url}/api/token");
      Map<String, dynamic> payload = {
        // 'username': 'Tech1',
        // 'password': 'Tech8878',
        'user': Url.tarin_user_name,
        'password': Url.train_password,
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

  static Future<LoginOrSignupResponse> loginOrSignup(
      String email, String name) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.trainLoginOrSignup);
      final response = await http.post(
        baseUri,
        body: jsonEncode({
          'email': email,
          'name': name,
        }),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return LoginOrSignupResponse.fromJson(json);
      } else {
        final responseBody = jsonDecode(response.body);
        throw FetchDataException(
          responseBody['error'] ?? 'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<OtpVerifyResponse> verifyOtp(String email, String code) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.trainVerifyOtp);
      final response = await http.post(
        baseUri,
        body: jsonEncode({
          'email': email,
          'code': code,
        }),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        var otpVerifyResponse = OtpVerifyResponse.fromJson(json);
        SharedPref.saveDataInString(
            SharedPref.TRAIN_AUTH_TOKEN, otpVerifyResponse.token ?? "");
        return otpVerifyResponse;
      } else {
        final responseBody = jsonDecode(response.body);
        throw FetchDataException(
          responseBody['error'] ?? 'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<GetTrainBookingResponse> getCustomersBookings() async {
    // await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.trainCustomersBookings);

      final uri = baseUri.replace(
        queryParameters: {
          'page': '1',
          'size': '24',
        },
      );

      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_AUTH_TOKEN) ?? '';

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return GetTrainBookingResponse.fromJson(json);
      } else {
        throw FetchDataException(
          'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<GetTrainPaymentResponse> customersPayments() async {
    //await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.trainCustomersPayments);

      final uri = baseUri.replace(
        queryParameters: {
          'page': '1',
          'size': '24',
        },
      );

      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_AUTH_TOKEN) ?? '';

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return GetTrainPaymentResponse.fromJson(json);
      } else {
        throw FetchDataException(
          'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<List<TrainStation>> getStation(String query) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.trainStation);

      final uri = baseUri.replace(
        queryParameters: {
          'q': query.trim(),
        },
      );

      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_TOKEN) ?? '';

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        return data.map((json) => TrainStation.fromJson(json)).toList();
      } else {
        throw FetchDataException(
          'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<TrainSearchResponse> searchTrain(
    String from,
    String to,
    String date,
  ) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(
        '${Url.trainSearch}/${from.trim()}/${to.trim()}',
      );

      final uri = baseUri.replace(
        queryParameters: {
          'date': date,
        },
      );

      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_TOKEN) ?? '';

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        return TrainSearchResponse.fromJson(data);
      } else {
        throw FetchDataException(
          'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<TrainRouteResponse> searchTrainRoute(
    String from,
    String to,
    String number,
  ) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(
        '${Url.trainSearch}/${number.trim()}/route',
      );

      final uri = baseUri.replace(
        queryParameters: {
          'from': from.trim(),
          'to': to.trim(),
        },
      );

      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_TOKEN) ?? '';

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        return TrainRouteResponse.fromJson(data);
      } else {
        throw FetchDataException(
          'Request failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }

  static Future<TrainBookingResponse> bookTrain(
    TrainBookingRequest request,
  ) async {
    await checkAndSaveTrainToken();

    try {
      final token =
          await SharedPref.getDataString(SharedPref.TRAIN_TOKEN) ?? '';

      final uri = Uri.parse(
        Url.trainBook,
      );

      final response = await http
          .post(
            uri,
            headers: {
              'Authorization': 'Bearer ${token.trim()}',
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(request.toJson()),
          )
          .timeout(
            const Duration(seconds: 30),
          );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        return TrainBookingResponse.fromJson(data);
      } else {
        throw FetchDataException(
          'Booking failed: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw FetchDataException(
        'No Internet Connection',
      );
    } on TimeoutException {
      throw FetchDataException(
        'Request timed out',
      );
    } on FormatException {
      throw FetchDataException(
        'Invalid server response',
      );
    }
  }
}
