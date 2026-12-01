import 'package:get/get.dart';
import 'ssr_response.dart';

class MealSelectionModel {
  final MealDynamicModel meal;
  RxInt quantity;

  MealSelectionModel({
    required this.meal,
    int initialQuantity = 1,
  }) : quantity = initialQuantity.obs;

  double get totalPrice => meal.price * quantity.value;

  MealSelectionModel copyWith({
    MealDynamicModel? meal,
    int? quantity,
  }) {
    return MealSelectionModel(
      meal: meal ?? this.meal,
      initialQuantity: quantity ?? this.quantity.value,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MealSelectionModel &&
        other.meal.code == meal.code &&
        other.meal.description == meal.description;
  }

  @override
  int get hashCode => meal.code.hashCode ^ meal.description.hashCode;
}
