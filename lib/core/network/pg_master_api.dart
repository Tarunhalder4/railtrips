import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import '../utils/utills.dart';
import '../../features/flights/data/models/ResponseModel/pg_list_response.dart';
import '../../features/flights/data/models/ResponseModel/vegaah_pay_request_response.dart';
import '../../features/payments/data/models/create_order_response.dart';
import '../../features/payments/data/models/order_status_response.dart';
import '../widgets/utils/comman_widget.dart';
import '../storage/shared_pref.dart';

class PgMasterApi {
  // ==================== Payment Gateway List API ====================
  static Future<PgListResponse> getPgList() async {
    print("getPgList Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.pgList);

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
      return PgListResponse.fromJson(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
  }

  // ==================== Create Order API ====================
  static Future<CreateOrderResponse> createOrder({
    required String agentId,
    required String mobile,
    required double payAmount,
    required String pgCode,
    required String email,
    required String agency,
    required String returnUrl,
  }) async {
    print("createOrder Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.createOrder);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "mobile": mobile,
        "payAmount": payAmount,
        "pgCode": pgCode,
        "email": email,
        "agency": agency,
        "returnUrl": returnUrl,
        "customerId": customerId,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
      return CreateOrderResponse.fromJson(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on BadRequestException {
      // Re-throw to handle validation errors in UI
      rethrow;
    }
  }

  // ==================== Order Status API ====================
  static Future<OrderStatusResponse> getOrderStatus({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    print("getOrderStatus Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.orderStatus);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "orderId": orderId,
        "pgCode": pgCode,
        "customerId": customerId,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
      return OrderStatusResponse.fromJson(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on BadRequestException {
      rethrow;
    }
  }

  // ==================== Payment Details API ====================
  static Future<Map<String, dynamic>> getPaymentDetails({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    print("getPaymentDetails Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.paymentDetails);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "orderId": orderId,
        "pgCode": pgCode,
        "customerId": customerId,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // ==================== Transactions API ====================
  static Future<Map<String, dynamic>> getTransactions({
    required String agentId,
    required String mobile,
    required int page,
    String? email,
    String? orderId,
    String? fromDate, // Format: yyyy-mm-dd
    String? toDate, // Format: yyyy-mm-dd
    String? status, // Optional: Success, Pending, Fail
    String? pgCode, // Optional
  }) async {
    print("getTransactions Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.transactions);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "mobile": mobile,
        "page": page,
        "customerId": customerId,
        if (email != null) "email": email,
        if (orderId != null) "orderId": orderId,
        if (fromDate != null) "fromDate": fromDate,
        if (toDate != null) "toDate": toDate,
        if (status != null) "status": status,
        if (pgCode != null) "pgCode": pgCode,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // ==================== Refund Payment API ====================
  static Future<Map<String, dynamic>> refundPayment({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    print("refundPayment Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.refundPayment);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "orderId": orderId,
        "pgCode": pgCode,
        "customerId": customerId,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // ==================== Refund Status API ====================
  static Future<Map<String, dynamic>> getRefundStatus({
    required String agentId,
    required String orderId,
    required String pgCode,
  }) async {
    print("getRefundStatus Api call");
    Map<String, dynamic> responseJson;
    checkAndSaveFlightToken();
    try {
      String token = await SharedPref.getDataString(SharedPref.FLIGHT_TOKEN) ?? "";
      final uri = Uri.parse(Url.refundStatus);

      // Get customerId from SharedPref
      String customerId = "";
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        customerId = userData['customer_id']?.toString() ?? userData['customerId']?.toString() ?? "";
      }

      final Map<String, dynamic> requestBody = {
        "agentId": agentId,
        "orderId": orderId,
        "pgCode": pgCode,
        "customerId": customerId,
      };

      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer ${token.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // ==================== Legacy Vegaah APIs (for backward compatibility) ====================
  static Future<VegaahPayRequestResponse> vegaahPayRequest({
    required String orderId,
    required String amount,
  }) async {
    print("vegaahPayRequest Api call");
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.vegaahPayRequest);

      final Map<String, String> requestBody = {
        "OrderId": orderId,
        "Amount": amount,
      };

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
      return VegaahPayRequestResponse.fromJson(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
  }

  static Future<Map<String, dynamic>> vegaahStatus({
    required String referenceId,
    required String orderId,
    required String amount,
  }) async {
    print("vegaahStatus Api call");
    Map<String, dynamic> responseJson;
    try {
      final uri = Uri.parse(Url.vegaahStatus);

      final Map<String, String> requestBody = {
        "ReferenceId": referenceId,
        "OrderId": orderId,
        "Amount": amount,
      };

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 60));
      responseJson = _response(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  // ==================== Common Response Handler ====================
  static Map<String, dynamic> _response(http.Response response) {
    print("pg_master_api ${response.statusCode}");
    print("pg_master_api ${response.body}");
    switch (response.statusCode) {
      case 200:
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      case 400:
        print("pg_master_api ${response.body.toString()}");
        showErrorToast(response.body.toString());
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
      case 401:
      case 403:
      case 402:
        showErrorToast(response.body.toString());
        print("pg_master_api ${response.body.toString()}");
        throw UnauthorisedException(response.body.toString());
      default:
        showErrorToast(response.body.toString());
        print("pg_master_api ${response.body.toString()}");
        throw FetchDataException('Error accured while communicating with server' + 'with status code' + response.statusCode.toString());
    }
  }
}
