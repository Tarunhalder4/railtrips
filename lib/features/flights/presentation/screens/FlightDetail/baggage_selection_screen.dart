import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/url.dart';
import '../../../data/models/ResponseModel/ssr_response.dart';
import '../../controller/baggage_selection_controller.dart';

class BaggageSelectionScreen extends StatelessWidget {
  final SsrResponse ssrResponse;
  final RxList<BaggageModel> selectedBaggage;
  final int totalNumberOfPerson;

  BaggageSelectionScreen(
      {super.key,
      required this.ssrResponse,
      required this.selectedBaggage,
      required this.totalNumberOfPerson});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final controller = Get.put(BaggageSelectionController(
      selectedBaggage: selectedBaggage,
      totalNumberOfPerson: totalNumberOfPerson,
    ));

    return PopScope(
        canPop: false, // Prevent default pop, we'll handle it manually
        onPopInvoked: (didPop) {
          if (!didPop) {
            controller.updateSelectedBaggage();
            Get.back(result: selectedBaggage);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text("Select Baggage"),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Header Section - Fixed height
                Container(
                  height: 170, // Fixed height for header section
                  child: Column(
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: const [
                            Icon(Icons.shopping_bag,
                                color: Colors.blue, size: 22),
                            SizedBox(width: 8),
                            Text("Extra Baggage",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Spacer(),
                          ],
                        ),
                      ),

                      // Description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "Travel stress-free with extra check-in baggage and avoid last-minute airport charges.",
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Included baggage info
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text.rich(
                          TextSpan(
                            text: "Included: ",
                            style: TextStyle(fontSize: 12),
                            children: [
                              TextSpan(
                                text: "15 KGS per person",
                                style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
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
                                      "Selected: ${controller.totalSelectedQuantity}/${totalNumberOfPerson} baggage",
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

                // Baggage List
                Expanded(
                  flex: 9,
                  child: (ssrResponse.Baggage == null ||
                          ssrResponse.Baggage!.isEmpty ||
                          ssrResponse.Baggage![0].isEmpty)
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_bag_outlined,
                                  size: 64, color: Colors.grey),
                              SizedBox(height: 16),
                              Text(
                                "No baggage options available",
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
                          itemCount: ssrResponse.Baggage![0].length,
                          itemBuilder: (context, index) {
                            final baggage = ssrResponse.Baggage![0][index];
                            // BaggageReq baggage = BaggageReq(
                            //   airlineCode: ssrResponse.Baggage?[0][index].airlineCode ?? "",
                            //   flightNumber: ssrResponse.Baggage?[0][index].flightNumber ?? "",
                            //   wayType: ssrResponse.Baggage![0][index].wayType,
                            //   code: ssrResponse.Baggage?[0][index].code ?? "",
                            //   weight: ssrResponse.Baggage?[0][index].weight,
                            //   currency: ssrResponse.Baggage?[0][index].currency ?? "",
                            //   price: ssrResponse.Baggage?[0][index].price ?? 0,
                            //   description: ssrResponse.Baggage?[0][index].description,
                            //   origin: ssrResponse.Baggage?[0][index].origin ?? "",
                            //   destination:ssrResponse.Baggage?[0][index].destination ?? "",
                            //   text: ssrResponse.Baggage?[0][index].text ?? "",
                            // );

                            return Card(
                              margin: EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Icon(
                                      Icons.shopping_bag,
                                      size: 50,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("${baggage.weight} KGS",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
                                        SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.monetization_on,
                                              color: Colors.green,
                                              size: 14,
                                            ),
                                            SizedBox(width: 4),
                                            Flexible(
                                              child: Text("₹ ${baggage.price}",
                                                  style:
                                                      TextStyle(fontSize: 14)),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 16),
                                    child: Obx(() {
                                      final isSelected =
                                          controller.isBaggageSelected(baggage);
                                      final canAddMore =
                                          controller.totalSelectedQuantity <
                                              totalNumberOfPerson;

                                      if (!isSelected) {
                                        return OutlinedButton(
                                          onPressed: canAddMore
                                              ? () =>
                                                  controller.addBaggage(baggage)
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
                                              onPressed: () => controller
                                                  .removeBaggage(baggage),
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
                                              child: Obx(() => Text(
                                                    controller
                                                        .getBaggageQuantity(
                                                            baggage)
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.blue,
                                                    ),
                                                  )),
                                            ),
                                            IconButton(
                                              onPressed: canAddMore
                                                  ? () => controller
                                                      .addBaggage(baggage)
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
                                  "${controller.totalSelectedQuantity} baggage${controller.totalSelectedQuantity != 1 ? 's' : ''}",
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
                            controller.updateSelectedBaggage();
                            if (selectedBaggage.isNotEmpty) {
                              print("$TAG ${selectedBaggage[0].toJson()}");
                            }
                            Get.back(result: selectedBaggage);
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
        ));
  }
}
