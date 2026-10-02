import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'PaymentGetway/phonepe_test_home_screen.dart';

void main() {
  runApp(const PhonePeTestApp());
}

class PhonePeTestApp extends StatelessWidget {
  const PhonePeTestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PhonePeTestHomeScreen(),
    );
  }
}
