import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../features/flights/data/models/ResponseModel/razorpay_create_order_response.dart';
import '../widgets/utils/comman_widget.dart';
import '../utils/app_exception.dart';
import '../constants/url.dart';

class RazorpayApi {
  /// Create Razorpay order
  /// 
  /// [amount] - Amount in paise (e.g., 50000 for ₹500)
  /// [currency] - Currency code (default: "INR")
  /// [receipt] - Receipt identifier
  /// [notes] - Optional notes as Map<String, String>
  static Future<RazorpayCreateOrderResponse> createOrder({
    required int amount,
    String currency = "INR",
    required String receipt,
    Map<String, String>? notes,
  }) async {
    print("tarun Razorpay createOrder API call");
    RazorpayCreateOrderResponse responseData;
    try {
      final uri = Uri.parse(Url.razorpayCreateOrder);
      //final uri = Uri.parse("http://192.168.1.6:5000/api/admin");

      //Prepare request body
      final requestBody = {
        "amount": amount,
        "currency": currency,
        "receipt": receipt,
        if (notes != null) "notes": notes,
      };

      final response = await http
          .post(uri,
              headers: {
                'Content-Type': 'application/json',
              },
             body: jsonEncode(requestBody))
          .timeout(const Duration(seconds: 30)
    );
      
      responseData = _responseCreateOrder(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseData;
  }

  /// Handle response for create order API
  static RazorpayCreateOrderResponse _responseCreateOrder(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return RazorpayCreateOrderResponse.fromJson(jsonData);
      case 400:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
      case 403:
        print("tarun ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        print("tarun ${response.body.toString()}");
        throw FetchDataException(
            'Error occurred while communicating with server' +
                ' with status code ' +
                response.statusCode.toString());
    }
  }
}

