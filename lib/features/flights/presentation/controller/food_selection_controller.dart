import 'package:get/get.dart';
import '../../data/models/ResponseModel/meal_selection_model.dart';
import '../../data/models/ResponseModel/ssr_response.dart';

class FoodSelectionController extends GetxController {
  final RxList<MealSelectionModel> selectedMealsWithQuantity =
      <MealSelectionModel>[].obs;
  final RxList<MealDynamicModel> selectedMeals;
  final int totalNumberOfPerson;

  FoodSelectionController({
    required this.selectedMeals,
    required this.totalNumberOfPerson,
  });

  @override
  void onInit() {
    super.onInit();
    _initializeMeals();
  }

  void _initializeMeals() {
    if (selectedMealsWithQuantity.isEmpty) {
      for (var meal in selectedMeals) {
        selectedMealsWithQuantity
            .add(MealSelectionModel(meal: meal, initialQuantity: 1));
      }
    }
  }

  int get totalSelectedQuantity {
    return selectedMealsWithQuantity.fold(
        0, (sum, mealSelection) => sum + mealSelection.quantity.value);
  }

  double get totalPrice {
    return selectedMealsWithQuantity.fold(
        0.0, (sum, mealSelection) => sum + mealSelection.totalPrice);
  }

  void addMeal(MealDynamicModel meal) {
    final existingIndex = selectedMealsWithQuantity.indexWhere((selection) =>
        selection.meal.code == meal.code &&
        selection.meal.description == meal.description);

    if (existingIndex != -1) {
      // If meal already exists, increment quantity
      if (totalSelectedQuantity < totalNumberOfPerson) {
        selectedMealsWithQuantity[existingIndex].quantity.value++;
      }
    } else {
      // If meal doesn't exist, add it
      if (totalSelectedQuantity < totalNumberOfPerson) {
        selectedMealsWithQuantity
            .add(MealSelectionModel(meal: meal, initialQuantity: 1));
      }
    }
  }

  void removeMeal(MealDynamicModel meal) {
    final existingIndex = selectedMealsWithQuantity.indexWhere((selection) =>
        selection.meal.code == meal.code &&
        selection.meal.description == meal.description);

    if (existingIndex != -1) {
      if (selectedMealsWithQuantity[existingIndex].quantity.value > 1) {
        // Decrement quantity
        selectedMealsWithQuantity[existingIndex].quantity.value--;
      } else {
        // Remove completely
        selectedMealsWithQuantity.removeAt(existingIndex);
      }
    }
  }

  bool isMealSelected(MealDynamicModel meal) {
    return selectedMealsWithQuantity.any((selection) =>
        selection.meal.code == meal.code &&
        selection.meal.description == meal.description);
  }

  int getMealQuantity(MealDynamicModel meal) {
    final existingIndex = selectedMealsWithQuantity.indexWhere((selection) =>
        selection.meal.code == meal.code &&
        selection.meal.description == meal.description);
    return existingIndex != -1
        ? selectedMealsWithQuantity[existingIndex].quantity.value
        : 0;
  }

  void updateSelectedMeals() {
    selectedMeals.clear();
    for (var mealSelection in selectedMealsWithQuantity) {
      for (int i = 0; i < mealSelection.quantity.value; i++) {
        selectedMeals.add(mealSelection.meal);
      }
    }
  }
}
