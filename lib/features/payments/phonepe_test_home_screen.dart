import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/features/payments/phonepe_sdk_test_screen.dart';
import '../../app/theme/colors.dart';
import '../../core/widgets/utils/common_text_widget.dart';

class PhonePeTestHomeScreen extends StatelessWidget {
  const PhonePeTestHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: redCA0,
        title: CommonTextWidget.PoppinsSemiBold(
          text: "PhonePe Test Home",
          color: Colors.white,
          fontSize: 18,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => PhonePeSdkTestScreen(amount:"100"));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: redCA0,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Open PhonePe SDK Test"),
            ),
          ),
        ),
      ),
    );
  }
}
