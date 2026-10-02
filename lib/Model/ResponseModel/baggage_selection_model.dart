import 'package:get/get.dart';
import 'ssr_response.dart';

class BaggageSelectionModel {
  final BaggageModel baggage;
  RxInt quantity;

  BaggageSelectionModel({
    required this.baggage,
    int initialQuantity = 1,
  }) : quantity = initialQuantity.obs;

  double get totalPrice => (baggage.price * quantity.value).toDouble();

  BaggageSelectionModel copyWith({
    BaggageModel? baggage,
    int? quantity,
  }) {
    return BaggageSelectionModel(
      baggage: baggage ?? this.baggage,
      initialQuantity: quantity ?? this.quantity.value,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BaggageSelectionModel &&
        other.baggage.code == baggage.code &&
        other.baggage.weight == baggage.weight;
  }

  @override
  int get hashCode => baggage.code.hashCode ^ baggage.weight.hashCode;
}
