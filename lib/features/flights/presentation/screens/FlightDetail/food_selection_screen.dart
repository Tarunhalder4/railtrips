import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/constants/images.dart';
import '../../../../../core/constants/url.dart';
import '../../../data/models/ResponseModel/ssr_response.dart';
import '../../controller/food_selection_controller.dart';

class FoodSelectionScreen extends StatelessWidget {
  final SsrResponse ssrResponse;
  final RxList<MealDynamicModel> selectedMeals;
  final int totalNumberOfPerson;

  const FoodSelectionScreen(
      {super.key,
      required this.ssrResponse,
      required this.selectedMeals,
      required this.totalNumberOfPerson});

  @override
  Widget build(BuildContext context) {
    // Use GetBuilder to properly initialize controller
    return GetBuilder<FoodSelectionController>(
      init: FoodSelectionController(
        selectedMeals: selectedMeals,
        totalNumberOfPerson: totalNumberOfPerson,
      ),
      builder: (controller) => PopScope(
        canPop: false, // Prevent default pop, we'll handle it manually
        onPopInvoked: (didPop) {
          if (!didPop) {
            controller.updateSelectedMeals();
            Get.back(result: selectedMeals);
          }
        },

        child: Scaffold(
          appBar: AppBar(
            title: Text("Select Food"),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Header Section - Fixed height
                Container(
                  height: 120, // Increased height for header section
                  child: Column(
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: const [
                            Icon(Icons.restaurant_menu,
                                color: Colors.blue, size: 22),
                            SizedBox(width: 8),
                            Text("In-flight meals",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Spacer(),
                          ],
                        ),
                      ),

                      // Veg/Non-Veg indicator
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: const [
                            Icon(Icons.circle, color: Colors.green, size: 12),
                            SizedBox(width: 4),
                            Text("Veg", style: TextStyle(fontSize: 12)),
                            SizedBox(width: 16),
                            Icon(Icons.circle, color: Colors.red, size: 12),
                            SizedBox(width: 4),
                            Text("Non Veg", style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Selection Info
                      Expanded(
                        child: Obx(() => Container(
                              margin: EdgeInsets.symmetric(horizontal: 16),
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.blue.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.info_outline,
                                      color: Colors.blue, size: 18),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Selected: ${controller.totalSelectedQuantity}/${totalNumberOfPerson} meals",
                                      style: TextStyle(
                                        color: Colors.blue.shade800,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  if (controller.totalSelectedQuantity >=
                                      totalNumberOfPerson)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.shade100,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        "MAX",
                                        style: TextStyle(
                                          color: Colors.orange.shade800,
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            )),
                      ),
                    ],
                  ),
                ),

                // Meal List
                Expanded(
                  flex: 9,
                  child: (ssrResponse.MealDynamic == null ||
                          ssrResponse.MealDynamic!.isEmpty ||
                          ssrResponse.MealDynamic![0].isEmpty)
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.restaurant_menu_outlined,
                                  size: 64, color: Colors.grey),
                              SizedBox(height: 16),
                              Text(
                                "No meal options available",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          itemCount: ssrResponse.MealDynamic![0].length,
                          itemBuilder: (context, index) {
                            final meal = ssrResponse.MealDynamic![0][index];
                            bool isVeg = true;

                            final nonVegKeywords = [
                              "Egg",
                              "Chicken",
                              "Non - Vegetarian"
                            ];

                            if (nonVegKeywords.any((keyword) =>
                                meal.airlineDescription.contains(keyword))) {
                              isVeg = false;
                            }

                            return Card(
                              margin: EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Image.asset(
                                        flightFoodIcon,
                                        height: 50,
                                        width: 50,
                                        fit: BoxFit.cover),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(meal.airlineDescription,
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
                                        SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              color: isVeg
                                                  ? Colors.green
                                                  : Colors.red,
                                              size: 14,
                                            ),
                                            SizedBox(width: 4),
                                            Flexible(
                                              child: Text("₹ ${meal.price}",
                                                  style:
                                                      TextStyle(fontSize: 14)),
                                            ),
                                            //if (meal["preOrder"] == true) ...[
                                            if (meal.quantity == 1) ...[
                                              SizedBox(width: 8),
                                              Flexible(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.blue.shade50,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                  ),
                                                  child: Text("Pre-order only",
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          color: Colors.blue)),
                                                ),
                                              )
                                            ]
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 16),
                                    child: Obx(() {
                                      final meal =
                                          ssrResponse.MealDynamic![0][index];

                                      final isSelected =
                                          controller.isMealSelected(meal);
                                      final quantity =
                                          controller.getMealQuantity(meal);
                                      final canAddMore =
                                          controller.totalSelectedQuantity <
                                              totalNumberOfPerson;

                                      if (!isSelected) {
                                        return OutlinedButton(
                                          onPressed: canAddMore
                                              ? () => controller.addMeal(meal)
                                              : null,
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: canAddMore
                                                ? Colors.blue
                                                : Colors.grey,
                                          ),
                                          child: Text("ADD"),
                                        );
                                      } else {
                                        return Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              onPressed: () =>
                                                  controller.removeMeal(meal),
                                              icon: Icon(
                                                  Icons.remove_circle_outline,
                                                  size: 20),
                                              padding: EdgeInsets.zero,
                                              constraints: BoxConstraints(),
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 6),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.blue),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                quantity.toString(),
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.blue,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: canAddMore
                                                  ? () =>
                                                      controller.addMeal(meal)
                                                  : null,
                                              icon: Icon(
                                                Icons.add_circle_outline,
                                                size: 20,
                                                color: canAddMore
                                                    ? Colors.blue
                                                    : Colors.grey,
                                              ),
                                              padding: EdgeInsets.zero,
                                              constraints: BoxConstraints(),
                                            ),
                                          ],
                                        );
                                      }
                                    }),
                                  )
                                ],
                              ),
                            );
                          },
                        ),
                ),

                // Bottom Bar
                Container(
                  height: 60, // Fixed height for bottom bar
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Obx(() => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "₹ ${controller.totalPrice.toStringAsFixed(0)}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "${controller.totalSelectedQuantity} meal${controller.totalSelectedQuantity != 1 ? 's' : ''}",
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 9,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )),
                      ),
                      SizedBox(width: 4),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () {
                            controller.updateSelectedMeals();
                            if (selectedMeals.isNotEmpty) {
                              print("$TAG ${selectedMeals[0].toJson()}");
                            }
                            Get.back(result: selectedMeals);
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 6),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4))),
                          child: Text("CONTINUE",
                              style:
                                  TextStyle(fontSize: 10, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
