import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataSourceController extends GetxController {
  // Observable to track whether to use live data or fake data
  final RxBool useLiveData = true.obs;

  // Keys for SharedPreferences
  static const String _useLiveDataKey = 'use_live_data';

  @override
  void onInit() {
    super.onInit();
    _loadDataSourcePreferenceSync();
  }

  // Load the saved preference from SharedPreferences synchronously
  void _loadDataSourcePreferenceSync() {
    SharedPreferences.getInstance().then((prefs) {
      final savedValue = prefs.getBool(_useLiveDataKey) ?? true;
      useLiveData.value = savedValue;
      print('DEBUG: Loaded data source preference: $savedValue');
      print('DEBUG: Current useLiveData.value: ${useLiveData.value}');
    }).catchError((e) {
      print('Error loading data source preference: $e');
      useLiveData.value = false; // Default to fake data
    });
  }

  // Toggle between live and fake data
  Future<void> toggleDataSource() async {
    try {
      useLiveData.value = !useLiveData.value;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_useLiveDataKey, useLiveData.value);

      print('DEBUG: Toggled data source to: ${useLiveData.value}');
      print(
          'DEBUG: Saved to SharedPreferences: ${prefs.getBool(_useLiveDataKey)}');

      // Show feedback to user
      Get.snackbar(
        'Data Source Changed',
        useLiveData.value ? 'Now using Live API Data' : 'Now using Fake Data',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
        backgroundColor: useLiveData.value ? Colors.green : Colors.orange,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error saving data source preference: $e');
      Get.snackbar(
        'Error',
        'Failed to save data source preference',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Get the current data source as string for display
  String get currentDataSource => useLiveData.value ? 'Live API' : 'Fake Data';

  // Get the current data source color for UI
  Color get currentDataSourceColor =>
      useLiveData.value ? Colors.green : Colors.orange;

  // Method to manually set data source (for testing)
  Future<void> setDataSource(bool useLive) async {
    try {
      useLiveData.value = useLive;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_useLiveDataKey, useLive);
      print('DEBUG: Manually set data source to: $useLive');
    } catch (e) {
      print('Error setting data source: $e');
    }
  }

  // Method to check current state
  void debugCurrentState() {
    print('DEBUG: Current state - useLiveData.value: ${useLiveData.value}');
    SharedPreferences.getInstance().then((prefs) {
      final savedValue = prefs.getBool(_useLiveDataKey);
      print('DEBUG: Saved in SharedPreferences: $savedValue');
    });
  }
}
