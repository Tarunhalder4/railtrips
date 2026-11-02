import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/network/EDSPL_api.dart';
import 'package:makeyourtripapp/core/utils/app_exception.dart';
import 'package:makeyourtripapp/features/payments/upi_payment_page.dart';
import '../../app/theme/colors.dart';

class EDSPLPayment extends StatefulWidget {
  final double amount;
  final String referenceId;

  EDSPLPayment({
    required this.amount,
    required this.referenceId,
  });

  @override
  _EDSPLPaymentState createState() => _EDSPLPaymentState();
}

class _EDSPLPaymentState extends State<EDSPLPayment> {
  bool isLoading = false;

  Future<void> _initiateUPIPayment() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      // Call EDSPL API to get UPI Intent
      final response = await EDSPLApi.getIdfcFirstBankUPIIntent(
        referenceId: widget.referenceId,
        amount: widget.amount.toStringAsFixed(2),
      );

      setState(() {
        isLoading = false;
      });

      if (response.success && response.upiIntent.isNotEmpty) {
        // Navigate to UPI payment page with the intent
        Get.to(() => UpiPaymentPage(upiIntent: response.upiIntent));
      } else {
        // Show error if UPI intent generation failed
        Get.snackbar(
          'Error',
          response.message.isNotEmpty 
              ? response.message 
              : 'Failed to generate UPI Intent',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: redCA0,
          colorText: Colors.white,
        );
      }
    } on SocketException {
      setState(() {
        isLoading = false;
      });
      Get.snackbar(
        'Error',
        'No Internet Connection',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
    } on BadRequestException catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar(
        'Error',
        e.toString().replaceAll('BadRequestException: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
    } on UnauthorisedException catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar(
        'Error',
        e.toString().replaceAll('UnauthorisedException: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
    } on FetchDataException catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar(
        'Error',
        e.toString().replaceAll('FetchDataException: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Get.snackbar(
        'Error',
        'An unexpected error occurred: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('EDSPL UPI Payment'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 5),
            Text(
              "₹${widget.amount.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Reference ID: ${widget.referenceId}",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            Spacer(flex: 1),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: isLoading ? null : _initiateUPIPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  disabledBackgroundColor: Colors.grey,
                ),
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Pay via UPI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}

