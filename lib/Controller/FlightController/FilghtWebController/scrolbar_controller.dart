import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScrollbarController extends GetxController {
  final ScrollController scrollController = ScrollController();

  @override
  void onClose() {
    scrollController
        .dispose(); // Dispose the controller when the widget is destroyed
    super.onClose();
  }
}
