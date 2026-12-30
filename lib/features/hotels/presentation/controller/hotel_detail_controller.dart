import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../../../core/network/hotel_api.dart';
import '../../../../core/utils/app_exception.dart';
import '../../data/models/RequestModel/hotel_details_by_codes_request.dart';
import '../../data/models/ResponseModel/hotel_details_response.dart';

class HotelDetailController extends GetxController {
  final RxBool isLoading = false.obs;
  final Rx<HotelDetailResponse?> hotelDetailResponse =
  Rx<HotelDetailResponse?>(null);
  final RxString errorMessage = ''.obs;

  final String hotelCode;

  HotelDetailController({required this.hotelCode});

  @override
  void onInit() {
    super.onInit();
    fetchHotelDetails();
  }

  Future<void> fetchHotelDetails() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      // final response = await HotelApi.getHotelDetails(hotelCode: hotelCode);
      final response = await HotelApi.getHotelDetailsByCodes(HotelDetailsByCodesRequest(hotelCodes: hotelCode));
      print('Hotel Details Response: ${response.hotelDetails?.first.hotelCode}');
      hotelDetailResponse.value = response;
    } catch (e) {
      String errorMsg = '';
      if (e is FetchDataException) {
        errorMsg = e.toString().replaceAll('FetchDataException: ', '');
      } else if (e is BadRequestException) {
        errorMsg = e.toString().replaceAll('BadRequestException: ', '');
      } else if (e is UnauthorisedException) {
        errorMsg = e.toString().replaceAll('UnauthorisedException: ', '');
      } else {
        errorMsg = e.toString();
      }
      errorMessage.value = errorMsg;
      print('Error fetching hotel details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void retry() {
    fetchHotelDetails();
  }
}