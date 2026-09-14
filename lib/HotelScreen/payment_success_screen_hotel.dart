import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

class PaymentSuccessScreenHotel extends StatelessWidget {
  final bool isSuccess;
  final double price;
  final String bookingCode;

  PaymentSuccessScreenHotel({
    required this.isSuccess,
    required this.price,
    required this.bookingCode,
  });

  void _navigateBackToHome() {
    // Navigate back to home screen
    Get.until((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isSuccess ? green00A : redCA0,
      appBar: AppBar(
        backgroundColor: isSuccess ? green00A : redCA0,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () {
            _navigateBackToHome();
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white,
                child: Icon(
                  isSuccess ? Icons.check_circle : Icons.error,
                  color: isSuccess ? green00A : redCA0,
                  size: 80,
                ),
              ),
              SizedBox(height: 20),
              CommonTextWidget.PoppinsBold(
                text: isSuccess ? "Payment Successful!" : "Payment Failed!",
                fontSize: 24,
                color: Colors.white,
              ),
              SizedBox(height: 10),
              CommonTextWidget.PoppinsRegular(
                text: isSuccess
                    ? "Hooray! You have completed your payment."
                    : "Opps! You have not completed your payment.",
                fontSize: 16,
                color: Colors.white,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              CommonTextWidget.PoppinsBold(
                text: "AMOUNT PAID",
                fontSize: 16,
                color: Colors.white,
              ),
              SizedBox(height: 10),
              CommonTextWidget.PoppinsBold(
                text: "₹${price.toStringAsFixed(2)}",
                fontSize: 28,
                color: Colors.white,
              ),
              SizedBox(height: 10),
              ElevatedButton(
                child: const Text('DONE'),
                onPressed: () {
                  _navigateBackToHome();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

