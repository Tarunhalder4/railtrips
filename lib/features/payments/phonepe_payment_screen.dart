import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/theme/colors.dart';
import '../../core/widgets/utils/common_text_widget.dart';

class PhonePePaymentScreen extends StatefulWidget {
  final String orderId;
  final double amount;
  final String merchantId;
  final String saltKey;
  final String saltIndex;
  final String environment;

  const PhonePePaymentScreen({
    Key? key,
    required this.orderId,
    required this.amount,
    required this.merchantId,
    required this.saltKey,
    required this.saltIndex,
    required this.environment,
  }) : super(key: key);

  @override
  State<PhonePePaymentScreen> createState() => _PhonePePaymentScreenState();
}

class _PhonePePaymentScreenState extends State<PhonePePaymentScreen> {
  bool _isProcessing = false;

  Future<void> _startPhonePePayment() async {
    setState(() {
      _isProcessing = true;
    });

    // TODO: Replace this mock with actual PhonePe SDK call.
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isProcessing = false;
    });

    Get.snackbar(
      'PhonePe',
      'Mock payment initiated for ₹${widget.amount.toStringAsFixed(2)}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: redCA0,
        title: CommonTextWidget.PoppinsSemiBold(
          text: "PhonePe Payment",
          color: Colors.white,
          fontSize: 18,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTextWidget.PoppinsMedium(
              text: "Order ID: ${widget.orderId}",
              color: black2E2,
              fontSize: 14,
            ),
            const SizedBox(height: 8),
            CommonTextWidget.PoppinsMedium(
              text: "Amount: ₹${widget.amount.toStringAsFixed(2)}",
              color: black2E2,
              fontSize: 14,
            ),
            const SizedBox(height: 8),
            CommonTextWidget.PoppinsMedium(
              text: "Environment: ${widget.environment}",
              color: grey717,
              fontSize: 12,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _startPhonePePayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: redCA0,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text("Start PhonePe SDK"),
              ),
            ),
            const SizedBox(height: 12),
            CommonTextWidget.PoppinsRegular(
              text:
                  "Note: PhonePe SDK integration is mocked. Replace with real SDK later.",
              color: grey717,
              fontSize: 12,
            ),
          ],
        ),
      ),
    );
  }
}
