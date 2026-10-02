import 'package:get/get.dart';
import 'package:makeyourtripapp/Model/BusModel/bus_search_response.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/bus_api.dart';
import 'package:makeyourtripapp/BusScreens/bus_sample_data.dart';

class BusSearchController extends GetxController {
  final RxList<BusResult> busResults = <BusResult>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString origin = ''.obs;
  final RxString destination = ''.obs;
  final RxString journeyDate = ''.obs;
  final RxString traceId = ''.obs;

  // Search buses
  Future<void> searchBuses({
    required String journeyDate,
    required String originCityId,
    required String destinationCityId,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await BusApi.searchBuses(
        journeyDate: journeyDate,
        originCityId: originCityId,
        destinationCityId: destinationCityId,
      );

      final busSearchResponse = BusSearchResponse.fromJson(response);

      if (busSearchResponse.busSearchResult.responseStatus == 1) {
        print("tarun bus response success");
        busResults.value = busSearchResponse.busSearchResult.busResults;
        origin.value = busSearchResponse.busSearchResult.origin;
        destination.value = busSearchResponse.busSearchResult.destination;
        traceId.value = busSearchResponse.busSearchResult.traceId;
        this.journeyDate.value = journeyDate;
      } else {
        errorMessage.value =
            busSearchResponse.busSearchResult.error.errorMessage;
      }
    } catch (e) {
      errorMessage.value = 'Error searching buses: ${e.toString()}';
      print('Bus search error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Sort buses by price (low to high)
  void sortByPrice() {
    busResults.sort((a, b) => a.busPrice.publishedPriceRoundedOff
        .compareTo(b.busPrice.publishedPriceRoundedOff));
  }

  // Sort buses by departure time
  void sortByDepartureTime() {
    busResults.sort((a, b) => a.departureTime.compareTo(b.departureTime));
  }

  // Sort buses by arrival time
  void sortByArrivalTime() {
    busResults.sort((a, b) => a.arrivalTime.compareTo(b.arrivalTime));
  }

  // Sort buses by duration
  void sortByDuration() {
    busResults.sort((a, b) {
      final aDuration = _calculateDuration(a.departureTime, a.arrivalTime);
      final bDuration = _calculateDuration(b.departureTime, b.arrivalTime);
      return aDuration.compareTo(bDuration);
    });
  }

  // Calculate duration in minutes
  int _calculateDuration(String departureTime, String arrivalTime) {
    try {
      final departure = DateTime.parse(departureTime);
      final arrival = DateTime.parse(arrivalTime);
      return arrival.difference(departure).inMinutes;
    } catch (e) {
      return 0;
    }
  }

  // Filter buses by bus type
  void filterByBusType(String busType) {
    // This would be implemented based on your filtering requirements
    // For now, we'll keep all buses
  }

  // Get formatted duration
  String getFormattedDuration(String departureTime, String arrivalTime) {
    final duration = _calculateDuration(departureTime, arrivalTime);
    final hours = duration ~/ 60;
    final minutes = duration % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  // Get formatted time from datetime string
  String getFormattedTime(String dateTime) {
    try {
      final date = DateTime.parse(dateTime);
      final hour = date.hour.toString().padLeft(2, '0');
      final minute = date.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      return '';
    }
  }

  // Get formatted date from datetime string
  String getFormattedDate(String dateTime) {
    try {
      final date = DateTime.parse(dateTime);
      return '${date.day} ${_getMonthName(date.month)}';
    } catch (e) {
      return '';
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  // Load sample data for demonstration (fallback)
  void loadSampleData() {
    final sampleData = BusSampleData.getSampleData();
    busResults.value = sampleData.busSearchResult.busResults;
    origin.value = sampleData.busSearchResult.origin;
    destination.value = sampleData.busSearchResult.destination;
    traceId.value = sampleData.busSearchResult.traceId;
    journeyDate.value = '2025-10-07';
  }

  // Clear search results
  void clearResults() {
    busResults.clear();
    errorMessage.value = '';
    origin.value = '';
    destination.value = '';
    traceId.value = '';
    journeyDate.value = '';
  }
}
