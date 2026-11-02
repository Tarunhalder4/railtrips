import 'package:get/get.dart';
import '../../data/models/RequestModel/book_lcc_request.dart';

class OneWayFlightController extends GetxController {
  // Passenger lists
  final RxList<Passenger> adults = <Passenger>[].obs;
  final RxList<Passenger> children = <Passenger>[].obs;
  final RxList<Passenger> infants = <Passenger>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize empty lists
    adults.clear();
    children.clear();
    infants.clear();
  }

  @override
  void onClose() {
    // Clean up if needed
    super.onClose();
  }


  void clear(){
    adults.clear();
    children.clear();
    infants.clear();
  }


}

