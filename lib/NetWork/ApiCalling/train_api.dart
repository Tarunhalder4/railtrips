import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/Model/TrainModel/train_station.dart';

import '../../Model/ResponseModel/pnr_details_model.dart';
import '../../Model/ResponseModel/token_response.dart';
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../Utils/shared_pref.dart';
import '../app_exception.dart';
import '../url.dart';

class TrainApi {
  ///---------------- Train API CALL ------------------
//   static Future<List<TrainStation>> getStation(String query) async {
//
//     //checkAndSaveFlightToken();
//     checkAndSaveUserAccountToken();
//     List<TrainStation> responseJson;
//     try {
//       final baseUri = Uri.parse(Url.station);
//       final updatedPath = "${baseUri.path}/$query";
//       final uri = baseUri.replace(path: updatedPath);
//       String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
//       final response = await http.get(uri, headers: {
//         'Authorization': 'Bearer ${token.trim()}', // Add the token here
//         'Content-Type': 'application/json', // Set the content type to JSON
//       }).timeout(const Duration(seconds: 360));
//       responseJson = TrainStation.fromJson(response as Map<String, dynamic>) as List<TrainStation>;
//     } on SocketException {
//       throw FetchDataException('No Internet Connection');
//     }
//     return responseJson;
//
// }


  static Future<TokenResponse?> getGetToken() async {
    TokenResponse? responseJson;
    try {
      Uri uri = Uri.parse(Url.train_base_url + "/api/token");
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



  // static Future<List<TrainStation>> getStation(String query) async {
  //
  //   await checkAndSaveTrainToken();
  //
  //   try {
  //     final baseUri = Uri.parse(Url.station);
  //     final updatedPath = "${baseUri.path}?q=$query";
  //     final uri = baseUri.replace(path: updatedPath);
  //
  //     final token = await SharedPref.getDataString(SharedPref.TRAIN_TOKEN) ?? "";
  //
  //     final response = await http.get(
  //       uri,
  //       headers: {
  //         'Authorization': 'Bearer ${token.trim()}',
  //         'Content-Type': 'application/json',
  //       },
  //     ).timeout(const Duration(seconds: 360));
  //
  //     if (response.statusCode == 200) {
  //       final List<dynamic> data = jsonDecode(response.body);
  //
  //       return data.map((json) => TrainStation.fromJson(json)).toList();
  //     } else {
  //       throw FetchDataException(
  //         'Request failed: ${response.statusCode}',
  //       );
  //     }
  //   } on SocketException {
  //     throw FetchDataException('No Internet Connection');
  //   }
  // }


  static Future<List<TrainStation>> getStation(String query) async {
    await checkAndSaveTrainToken();

    try {
      final baseUri = Uri.parse(Url.station);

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

        return data
            .map((json) => TrainStation.fromJson(json))
            .toList();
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


}
