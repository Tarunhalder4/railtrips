import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Model/RequestModel/booking_report_request.dart';
import '../../Model/ResponseModel/booking_report_model.dart';
import '../../NetWork/ApiCalling/flight_api.dart';
import '../../Utils/shared_pref.dart';

abstract class BaseBookingReportController extends GetxController {
  RxList<BookingData> allBookings = <BookingData>[].obs;
  RxBool isLoading = true.obs;
  //RxBool isLoadingMore = false.obs;
  RxBool hasMoreData = true.obs;
  int currentPage = 1;
  int totalRecords = 0;
  int allBookingLength = 0;

  // Abstract method to get the service type (Flight/Bus)
  String get serviceType;

  @override
  void onInit() {
    super.onInit();
    loadBookings();
  }

  Future<void> loadBookings({
    String? fromDate,
    String? toDate,
    String? refNum,
    String? txnStatus,
    String? page,
    bool isRefresh = false,
   // String filter = "",
  }) async {
    try {
      if (isRefresh) {
        isLoading.value = true;
        currentPage = 1;
        hasMoreData.value = true;
        allBookings.clear();
      }

      // Create API request with default or provided parameters
      final currentDate = DateTime.now();
      final currentDateStr =
          "${currentDate.year}-${currentDate.month.toString().padLeft(2, '0')}-${currentDate.day.toString().padLeft(2, '0')}";

      final request = BookingReportRequest(
        agentId: SharedPref.agentId,
        fromDate: fromDate ?? "2025-01-01",
        toDate: toDate ?? currentDateStr,
        refNum: refNum ?? "",
        txnStatus: txnStatus ?? "",
        service: serviceType,
        page: page ?? currentPage.toString(),
      );

      // Call the API
      final data = await FlightApi.bookingReport(request);
      final bookingReports = BookingReportModel.fromJson(data).data;
      print("tarun1 bookingReports ${bookingReports.length}");

      // Update total records
      totalRecords = bookingReports.length;

      if (isRefresh) {
        allBookings.assignAll(bookingReports as Iterable<BookingData>);
      } else {
        allBookings.addAll(bookingReports as Iterable<BookingData>);
      }

      allBookingLength = allBookings.length;

      print("tarun1 bookingReports1 ${allBookings.length}");

      // Check if there's more data
      hasMoreData.value = allBookings.length < totalRecords;

      isLoading.value = false;
    } catch (e) {
      print("Error loading bookings: $e");
      isLoading.value = false;
      isLoading.value = false;
      // Show error message to user
      // Get.snackbar(
      //   'Error',
      //   'Failed to load booking report: ${e.toString()}',
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.red.shade400,
      //   colorText: Colors.white,
      // );
    }
  }

  Future<void> refreshBookings({
    String? fromDate,
    String? toDate,
    String? refNum,
    String? txnStatus,
    String? page,
    String filter = "",
  }) async {
    await loadBookings(
      fromDate: fromDate,
      toDate: toDate,
      refNum: refNum,
      txnStatus: txnStatus,
      page: page,
      isRefresh: true,
     // filter: filter,
    );
  }

  Future<void> loadMoreBookings({
    String? fromDate,
    String? toDate,
    String? refNum,
    String? txnStatus,
  }) async {
    if (isLoading.value || !hasMoreData.value) return;

    try {
      isLoading.value = true;
      currentPage++;

      // Create API request with default or provided parameters
      final currentDate = DateTime.now();
      final currentDateStr =
          "${currentDate.year}-${currentDate.month.toString().padLeft(2, '0')}-${currentDate.day.toString().padLeft(2, '0')}";

      final request = BookingReportRequest(
        agentId: SharedPref.agentId,
        fromDate: fromDate ?? "2025-01-01",
        toDate: toDate ?? currentDateStr,
        refNum: refNum ?? "",
        txnStatus: txnStatus ?? "",
        service: serviceType,
        page: currentPage.toString(),
      );

      final data = await FlightApi.bookingReport(request);
      final bookingReports = BookingReportModel.fromJson(data);

      // Add new data to existing list
      allBookings.addAll(bookingReports as Iterable<BookingData>);
      allBookingLength = allBookings.length;

      // Check if there's more data
      hasMoreData.value = allBookings.length < totalRecords;

      isLoading.value = false;
    } catch (e) {
      print("Error loading more bookings: $e");
      isLoading.value = false;
      currentPage--; // Revert page increment on error
      // Show error message to user
      // Get.snackbar(
      //   'Error',
      //   'Failed to load more bookings: ${e.toString()}',
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.red.shade400,
      //   colorText: Colors.white,
      // );
    }
  }

  void clearFilters() {
    refreshBookings();
  }

}
