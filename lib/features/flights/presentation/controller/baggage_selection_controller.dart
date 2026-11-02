import 'package:get/get.dart';
import '../../data/models/ResponseModel/baggage_selection_model.dart';
import '../../data/models/ResponseModel/ssr_response.dart';

class BaggageSelectionController extends GetxController {
  final RxList<BaggageSelectionModel> selectedBaggageWithQuantity =
      <BaggageSelectionModel>[].obs;
  final RxList<BaggageModel> selectedBaggage;
  final int totalNumberOfPerson;

  BaggageSelectionController({
    required this.selectedBaggage,
    required this.totalNumberOfPerson,
  });

  @override
  void onInit() {
    super.onInit();
    _initializeBaggage();
  }

  void _initializeBaggage() {
    if (selectedBaggageWithQuantity.isEmpty) {
      for (var baggage in selectedBaggage) {
        selectedBaggageWithQuantity
            .add(BaggageSelectionModel(baggage: baggage, initialQuantity: 1));
      }
    }
  }

  int get totalSelectedQuantity {
    return selectedBaggageWithQuantity.fold(
        0, (sum, baggageSelection) => sum + baggageSelection.quantity.value);
  }

  double get totalPrice {
    return selectedBaggageWithQuantity.fold(
        0.0, (sum, baggageSelection) => sum + baggageSelection.totalPrice);
  }

  void addBaggage(BaggageModel baggage) {
    final existingIndex = selectedBaggageWithQuantity.indexWhere((selection) =>
        selection.baggage.code == baggage.code &&
        selection.baggage.weight == baggage.weight);

    if (existingIndex != -1) {
      // If baggage already exists, increment quantity
      if (totalSelectedQuantity < totalNumberOfPerson) {
        selectedBaggageWithQuantity[existingIndex].quantity.value++;
      }
    } else {
      // If baggage doesn't exist, add it
      if (totalSelectedQuantity < totalNumberOfPerson) {
        selectedBaggageWithQuantity
            .add(BaggageSelectionModel(baggage: baggage, initialQuantity: 1));
      }
    }
  }

  void removeBaggage(BaggageModel baggage) {
    final existingIndex = selectedBaggageWithQuantity.indexWhere((selection) =>
        selection.baggage.code == baggage.code &&
        selection.baggage.weight == baggage.weight);

    if (existingIndex != -1) {
      if (selectedBaggageWithQuantity[existingIndex].quantity.value > 1) {
        // Decrement quantity
        selectedBaggageWithQuantity[existingIndex].quantity.value--;
      } else {
        // Remove completely
        selectedBaggageWithQuantity.removeAt(existingIndex);
      }
    }
  }

  bool isBaggageSelected(BaggageModel baggage) {
    return selectedBaggageWithQuantity.any((selection) =>
        selection.baggage.code == baggage.code &&
        selection.baggage.weight == baggage.weight);
  }

  int getBaggageQuantity(BaggageModel baggage) {
    final existingIndex = selectedBaggageWithQuantity.indexWhere((selection) =>
        selection.baggage.code == baggage.code &&
        selection.baggage.weight == baggage.weight);
    return existingIndex != -1
        ? selectedBaggageWithQuantity[existingIndex].quantity.value
        : 0;
  }

  void updateSelectedBaggage() {
    selectedBaggage.clear();
    for (var baggageSelection in selectedBaggageWithQuantity) {
      for (int i = 0; i < baggageSelection.quantity.value; i++) {
        selectedBaggage.add(baggageSelection.baggage);
      }
    }
  }
}
