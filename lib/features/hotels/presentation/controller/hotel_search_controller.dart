import 'package:geolocator/geolocator.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../../../core/network/hotel_api.dart';
import '../../../../core/utils/utills.dart';
import '../../../../core/utils/utilsModels/location_details.dart';
import '../../data/models/ResponseModel/hotel_suggestion.dart';

class HotelSearchController extends GetxController {
  final RxString city = 'Delhi NRC'.obs;
  final RxString cityCode = '418069'.obs;
  static String searchHotelCode = "";
  final Rx<DateTime> checkIn = DateTime.now().add(const Duration(days: 2)).obs;
  final Rx<DateTime> checkOut = DateTime.now().add(const Duration(days: 4)).obs;
  final RxInt rooms = 1.obs;
  final RxInt adults = 2.obs;
  final RxInt children = 0.obs;
  final RxBool isNearMeLoading = false.obs;

  int get nights => checkOut.value.difference(checkIn.value).inDays;

  void updateDates(DateTime newCheckIn, DateTime newCheckOut) {
    checkIn.value = newCheckIn;
    checkOut.value = newCheckOut.isAfter(newCheckIn)
        ? newCheckOut
        : newCheckIn.add(const Duration(days: 1));
  }

  void updateCity(Data cityModel) {
    city.value = cityModel.type == "city"
        ? cityModel.cityName ?? ""
        : cityModel.hotelName ?? "";
    cityCode.value = cityModel.cityCode ?? "";
  }

  Future<void> searchNearMe() async {
    if (isNearMeLoading.value) return;

    try {
      isNearMeLoading.value = true;

      // 1. Get current position
      Position position = await getCurrentLocation();

      // 2. Get city from coordinates
      LocationDetails? location =
      await getCityFromPosition(position);

      String cityName = location?.city?.trim() ?? "";

      if (cityName.isEmpty) {
        Get.snackbar("Location", "Unable to detect city");
        return;
      }

      // 3. Call hotel suggestion API
      List<Data> list =
      await HotelApi.getHotelSuggestion(cityName);

      // 4. Match city name
      final searchCity = cityName.toLowerCase().trim();

      final matches = list.where((item) {
        return item.type?.toLowerCase() == "city" &&
            item.cityName?.trim().toLowerCase() == searchCity;
      }).toList();

      // 5. Update selected city
      if (matches.isNotEmpty) {
        Data result = matches.first;

        updateCity(result);

        HotelSearchController.searchHotelCode = "";
      } else {
        Get.snackbar(
          "Location",
          "No matching city found: $cityName",
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Unable to fetch nearby city");
      print("Near Me Error: $e");
    } finally {
      isNearMeLoading.value = false;
    }
  }

}
