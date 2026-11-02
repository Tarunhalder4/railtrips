import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import '../../features/payments/data/models/upi_intent_response.dart';
import '../widgets/utils/comman_widget.dart';

class EDSPLApi {
  /// Generate IDFC First Bank UPI Intent
  /// 
  /// [referenceId] - Reference ID for the transaction
  /// [amount] - Amount as string (e.g., "10" for ₹10)
  static Future<UpiIntentResponse> getIdfcFirstBankUPIIntent({
    required String referenceId,
    required String amount,
  }) async {
    print("tarun EDSPL getIdfcFirstBankUPIIntent API call");
    UpiIntentResponse responseData;
    try {
      final uri = Uri.parse(Url.idfcFirstBankUPIIntent);

      // Prepare request body
      final requestBody = {
        "ReferenceId": referenceId,
        "Amount": amount,
      };

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));

      responseData = _responseUpiIntent(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on BadRequestException {
      rethrow;
    } on UnauthorisedException {
      rethrow;
    } on FetchDataException {
      rethrow;
    }

    return responseData;
  }

  /// Handle response for UPI Intent API
  static UpiIntentResponse _responseUpiIntent(http.Response response) {
    print("tarun EDSPL UPI Intent API ${response.statusCode}");
    print("tarun EDSPL UPI Intent Response: ${response.body}");
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return UpiIntentResponse.fromJson(jsonData);
      case 400:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw BadRequestException(response.body.toString());
      case 401:
      case 403:
      case 404:
      case 500:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw UnauthorisedException(response.body.toString());
      default:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw FetchDataException(
            'Error occurred while communicating with server with status code: ${response.statusCode}');
    }
  }
}

