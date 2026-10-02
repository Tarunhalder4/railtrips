import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyTripTabController extends GetxController
    with GetTickerProviderStateMixin {
  // Top level tabs for Bus/Flight/Hotel selection
  final List<Tab> vehicleTabs = <Tab>[
    Tab(text: 'FLIGHT'),
    Tab(text: 'BUS'),
    Tab(text: 'HOTEL'),
  ];

  // Booking status tabs
  final List<Tab> myTabs = <Tab>[
    Tab(text: 'MY BOOKING'),
    Tab(text: 'CONFIRMED'),
    Tab(text: 'UPCOMING'),
    Tab(text: 'CANCELLED'),
    Tab(text: 'COMPLETED'),
    Tab(text: 'UNSUCCESSFUL'),
  ];

  late TabController vehicleController;
  late TabController controller;

  @override
  void onInit() {
    super.onInit();
    vehicleController = TabController(vsync: this, length: vehicleTabs.length);
    controller = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void onClose() {
    vehicleController.dispose();
    controller.dispose();
    super.onClose();
  }
}
