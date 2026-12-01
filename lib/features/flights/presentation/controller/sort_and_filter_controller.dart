import 'package:get/get.dart';

// class SortAndFilterTabController extends GetxController
//     with GetSingleTickerProviderStateMixin {
//   final List<Tab> myTabs = <Tab>[
//     Tab(text: 'Sort by'),
//     Tab(text: 'Filters'),
//   ];
//
//   late TabController controller;
//
//   @override
//   void onInit() {
//     super.onInit();
//     controller = TabController(vsync: this, length: myTabs.length);
//   }
//
//   @override
//   void onClose() {
//     controller.dispose();
//     super.onClose();
//   }
// }

class FilterController extends GetxController {
  final Set<int> selectedStops = <int>{};
  final Set<int> selectedDeparture = <int>{};
  final Set<int> selectedArrival = <int>{};
  final Set<int> selectedAirlines = <int>{};

  final RxBool select = false.obs;
  final RxBool isSelected = false.obs;

  void toggleStop(int index) {
    _toggleInSet(selectedStops, index);
  }

  void toggleDeparture(int index) {
    _toggleInSet(selectedDeparture, index);
  }

  void toggleArrival(int index) {
    _toggleInSet(selectedArrival, index);
  }

  void toggleAirline(int index) {
    _toggleInSet(selectedAirlines, index);
  }

  void toggleRefundable() {
    select.value = !select.value;
    _updateIsSelected();
    update();
  }

  void clearAll() {
    selectedStops.clear();
    selectedDeparture.clear();
    selectedArrival.clear();
    selectedAirlines.clear();
    select.value = false;
    _updateIsSelected();
    update();
  }

  void _toggleInSet(Set<int> set, int index) {
    if (set.contains(index)) {
      set.remove(index);
    } else {
      set.add(index);
    }
    _updateIsSelected();
    update();
  }

  void _updateIsSelected() {
    isSelected.value = selectedStops.isNotEmpty ||
        selectedDeparture.isNotEmpty ||
        selectedArrival.isNotEmpty ||
        selectedAirlines.isNotEmpty ||
        select.value;
  }
}