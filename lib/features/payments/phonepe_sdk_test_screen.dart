import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import '../../app/theme/colors.dart';
import '../../core/network/phone_pay_api.dart';
import '../../core/widgets/utils/common_text_widget.dart';

class PhonePeSdkTestScreen extends StatefulWidget {
  final String amount;
  PhonePeSdkTestScreen({Key? key,required this.amount}) : super(key: key);

  @override
  State<PhonePeSdkTestScreen> createState() => _PhonePeSdkTestScreenState();
}

class _PhonePeSdkTestScreenState extends State<PhonePeSdkTestScreen> {
  final merchantId = "TRIPELCOUAT";
  final environment = "SANDBOX";
 // final environment = "UAT_SIM";

  //final orderId = "ORDER_${DateTime.now().millisecondsSinceEpoch}";
 // final orderId = "TX1234567";
  final flowId = "test";
  final appSchema = "makeyourtripapp";

  final saltKey = "SALT_KEY_HARDCODE";
  final saltIndex = "1";
  // final clientId = "TRIPELCOUAT_250912114526";
  // final clientSecret = "YWU3OTY3ZGYtNjg1My00ZTYxLTg5NWMtYWM1MjU5MzI3ODQx";
  // final clientVersion = "1";
  // final grantType = "client_credentials";

  String _status = "Not initialized";
  bool _isBusy = false;

  String _formatAmount(String raw) {
    final value = double.tryParse(raw);
    if (value == null) {
      return raw;
    }
    return value.toStringAsFixed(2);
  }

  @override
  void initState() {
    super.initState(); // Must be called first
    _initSdk();
   // _startTransaction();
  }

  Future<void> _initSdk() async {
    setState(() {
      _isBusy = true;
    });
    try {
      final response = await PhonePePaymentSdk.init(
        environment,
        merchantId,
        flowId,
        true,
      );
      setState(() {
        _status = "Initialized: $response";
      });
    } catch (e) {
      setState(() {
        _status = "Init failed: $e";
      });
    } finally {
      setState(() {
        _isBusy = false;
      });
    }
  }

  String _buildChecksum(String base64Body, String apiPath, String saltKey, String saltIndex) {
    final toHash = "$base64Body$apiPath$saltKey";
    final digest = sha256.convert(utf8.encode(toHash)).toString();
    return "$digest###$saltIndex";
  }

  Future<void> _startTransaction() async {
    setState(() {
      _isBusy = true;
    });
    try {
      final accessTokenResponse = await PhonePayApi.fetchAccessToken(
        // clientId: clientId,
        // clientSecret: clientSecret,
        // clientVersion: clientVersion,
        // grantType: grantType,
      );
      print("tarun accessTokenResponse $accessTokenResponse");
      final result = accessTokenResponse["result"] ?? "";
      final accessToken = result["access_token"] ?? "";

      print("tarun accessToken $accessToken");
      if (accessToken.isEmpty) {
        setState(() {
          _status = "Access token empty.";
        });
        return;
      }

      final merchantOrderId = "TX${DateTime.now().millisecondsSinceEpoch}";
      final amountPaise = ((double.tryParse(widget.amount) ?? 0) * 100).round();
      final orderResponse = await PhonePayApi.createSdkOrder(
        accessToken: accessToken,
        merchantOrderId: merchantOrderId,
        amount: amountPaise,
      );
      final createOrderResult = orderResponse["result"] ?? "";
      final orderId = createOrderResult["orderId"]?.toString() ?? "";
      final token = createOrderResult["token"]?.toString() ?? "";
      if (orderId.isEmpty || token.isEmpty) {
        setState(() {
          _status = "OrderId/Token missing in response.";
        });
        return;
      }

      // final amountPaise =
      //     (double.tryParse(_amountController.text.trim()) ?? 0) * 100;
      // final payload = {
      //   "merchantId": merchantId,
      //   "merchantTransactionId": orderId,
      //   "merchantUserId": "USER_001",
      //   "amount": amount,
      //   "callbackUrl": "https://webhook.site/phonepe-callback",
      //   "mobileNumber": "9999999999",
      //   "paymentInstrument": {
      //     "type": "PAY_PAGE",
      //   },
      // };

      final payload = {
        "merchantId": merchantId,
        "orderId": orderId,
        "token": token,
        "paymentMode": {
          "type": "PAY_PAGE",
        },
      };

      final payloadJson = jsonEncode(payload);
      final base64Body = base64Encode(utf8.encode(payloadJson));
      final checksum = _buildChecksum(
        base64Body,
        "/pg/v1/pay",
        saltKey,
        saltIndex,
      );

      final request = jsonEncode({
        "request": base64Body,
        "checksum": checksum,
      });

      final response = await PhonePePaymentSdk.startTransaction(
        payloadJson,
        appSchema,
      );

      print("tarun response kab aa rha hai $response");

      final responce1 = {
           // "orderId": orderId,
            "orderId": merchantOrderId,
            "token": token,
      };

      Get.back(result: responce1);

      // if (response != null) {
      //   return {
      //     "status": response['status'],          // SUCCESS / FAILED / PENDING
      //     "error": response['error'],            // null if success
      //     "transactionId": response['transactionId'],
      //     "orderId": response['orderId'],
      //   };
      // } else {
      //   return {
      //     "status": "FAILED",
      //     "message": "Transaction cancelled by user"
      //   };
      // }


      setState(() {
        _status = "Transaction response: $response";
      });
    } catch (e) {
      setState(() {
        _status = "Transaction failed: $e";
      });
    } finally {
      setState(() {
        _isBusy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: redCA0,
        title: CommonTextWidget.PoppinsSemiBold(
          text: "PhonePe SDK Test",
          color: Colors.white,
          fontSize: 18,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Center(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             // const SizedBox(height: 20),
              Column(
                children: [
                  const SizedBox(width: 12),
                  Text(_formatAmount(widget.amount)),
                  ElevatedButton(
                    onPressed: _isBusy ? null : _startTransaction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Pay"),
                  ),
                ],
              ),
              // const SizedBox(height: 16),
              // CommonTextWidget.PoppinsMedium(
              //   text: "Status:",
              //   color: black2E2,
              //   fontSize: 14,
              // ),
            //  const SizedBox(height: 6),
            //   Container(
            //     width: double.infinity,
            //     padding: const EdgeInsets.all(12),
            //     decoration: BoxDecoration(
            //       color: Colors.grey.shade100,
            //       borderRadius: BorderRadius.circular(8),
            //     ),
            //     child: Text(
            //       _status,
            //       style: const TextStyle(fontSize: 12),
            //     ),
            //   ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildField(String label, TextEditingController controller) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         CommonTextWidget.PoppinsMedium(
  //           text: label,
  //           color: black2E2,
  //           fontSize: 12,
  //         ),
  //         const SizedBox(height: 6),
  //         TextField(
  //           controller: controller,
  //           decoration: InputDecoration(
  //             border: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //             isDense: true,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
