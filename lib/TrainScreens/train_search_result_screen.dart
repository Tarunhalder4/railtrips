import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_search_response.dart';
import 'package:makeyourtripapp/TrainScreens/demo_data.dart';
import '../Constants/colors.dart';
import '../NetWork/ApiCalling/train_api.dart';
import 'add_passenger_Screen/add_passenger_screen.dart';

class TrainSearchResultScreen extends StatefulWidget {
  String from = "";
  String to = "";
  String date = "";
  late Rx<TrainData> trains;
  RxBool isLoading = true.obs;
  RxString showError = "".obs;

  TrainSearchResultScreen({
    super.key,
    required this.from,
    required this.to,
    required this.date,
  });

  @override
  State<TrainSearchResultScreen> createState() => _TrainSearchResultScreenState();
}

class _TrainSearchResultScreenState extends State<TrainSearchResultScreen> {
  final RxList<TrainData> trainList = <TrainData>[].obs;
  RxInt selectedIndex = 0.obs;

  @override
  void initState() {
    super.initState();
    searchTrain();
  }

  Future<void> searchTrain() async {
    try {
      widget.isLoading.value = true;
      final response = await TrainApi.searchTrain(
        widget.from,
        widget.to,
        widget.date,
      );
      if (response.trains.isEmpty) {
        widget.showError.value = "Not found Train";
      } else {
        trainList.value = response.trains.map((train) => TrainData.fromApi(train)).toList();
      }
    } catch (e) {
      widget.showError.value = "Error : $e";
    }
    widget.isLoading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 16),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "NDLS - NewDelhi -> HWH - Howrah Jn",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              "02 Oct, fri",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 2,
              color: Colors.grey,
            ),
            SizedBox(
              height: 50,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Transform.rotate(
                      angle: 4.7124,
                      child: const Text("Oct"),
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 50,
                    color: Colors.grey,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 47,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: DemoData.dates.length,
                        itemBuilder: (context, index) {
                          final date = DemoData.dates[index];
                          return GestureDetector(
                              onTap: () {
                                selectedIndex.value = index;
                              },
                              child: Obx(
                                () => buildDateCard(
                                  date,
                                  selectedIndex.value == index,
                                ),
                              ));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 2,
              color: Colors.grey,
            ),
            Obx(() {
              if (widget.isLoading.value) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                );
              }
              return const SizedBox.shrink();
            }),

            Expanded(
              child: Obx(() {
                if (widget.showError.value.isNotEmpty) {
                  return Center(
                    child: Text(
                      widget.showError.value,
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: trainList.length,
                  itemBuilder: (context, index) {
                    final train = trainList[index];
                    return buildTrainCard(train);
                  },
                );
              }),
            ),

            // Expanded(
            //     child: Obx(
            //   () => ListView.builder(
            //     padding: const EdgeInsets.only(top: 8),
            //     itemCount: trainList.length,
            //     itemBuilder: (context, index) {
            //       final train = trainList[index];
            //       return buildTrainCard(train);
            //     },
            //   ),
            // )),
          ],
        ));
  }

  Widget buildTrainCard(TrainData train) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 16,
        left: 16,
        right: 16,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.blue,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
                color: Colors.green),
            child: Padding(
              padding: const EdgeInsets.only(right: 32.0, left: 32, top: 4, bottom: 4),
              child: Text(
                "Nearby Station",
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ------------------------------------------------
                // TRAIN NAME ROW
                // ------------------------------------------------

                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            train.number,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              train.name,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Icon(
                            Icons.chevron_right,
                            size: 18,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ),
                    ),

                    // Food
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.fastfood_outlined,
                        size: 18,
                        color: Colors.orange,
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Rating
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star,
                            size: 16,
                            color: Colors.amber,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            train.rating,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // ------------------------------------------------
                // TIME / ROUTE
                // ------------------------------------------------

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            // Departure
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  train.departure,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  train.originCode,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),

                            // Route line
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: Column(
                                  children: [
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xFF2563EB),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            height: 1.5,
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          train.duration,
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Container(
                                            height: 1.5,
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xFF2563EB),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // Arrival
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  train.arrival,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  train.destinationCode,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )),
                    Expanded(
                      flex: 1,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              "Schedule",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // ------------------------------------------------
                // SCHEDULE
                // ------------------------------------------------

                const SizedBox(height: 4),

                // ------------------------------------------------
                // CLASS LIST
                // ------------------------------------------------

                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: train.classes.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final item = train.classes[index];
                      return buildTrainClassCard(item: item, trainNumber: train.number, from: train.originCode, to: train.destinationCode, date: widget.date);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTrainClassCard({
    required TrainClass item,
    required String trainNumber,
    required String from,
    required String to,
    required String date,
  }) {
    final bool isConfirmed = item.chance == "Confirmed";

    return Column(
      children: [
        Text(
          item.delay,
          style: TextStyle(fontSize: 10, color: Colors.grey),
        ),
        SizedBox(
          height: 4,
        ),
        Container(
          width: 160,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white70,
                Colors.orange.shade50,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    item.seatClass,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 6),

                  Text(
                    "₹${item.price}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Container(
                  //   padding: const EdgeInsets.symmetric(
                  //     horizontal: 6,
                  //     vertical: 3,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     color: item.type == "Tatkal" ? Colors.orange.shade50 : Colors.blue.shade50,
                  //     borderRadius: BorderRadius.circular(5),
                  //   ),
                  //   child: Text(
                  //     item.type,
                  //     style: TextStyle(
                  //       fontSize: 9,
                  //       fontWeight: FontWeight.w600,
                  //       color: item.type == "Tatkal" ? Colors.orange.shade800 : Colors.blue.shade800,
                  //     ),
                  //   ),
                  // ),
                  // const Spacer(),
                  // Text(
                  // "₹${item.price}",
                  //   style: const TextStyle(
                  //     fontSize: 14,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                  //
                  // ElevatedButton(onPressed:(){
                  // }, child:Text("Book"))
                ],
              ),

              Spacer(),
              SizedBox(
                height: 30,
                width: 80,
                child: ElevatedButton(
                    onPressed: () {
                      Get.to(AddPassengerScreen(
                        trainNumber: trainNumber,
                        from: from,
                        to: to,
                        date: date,
                        classCode: item.seatClass,
                        price: item.price,
                        // mobile: "90981234",
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      "Book",
                      style: TextStyle(fontSize: 12),
                    )),
              )

//              const SizedBox(height: 8),

              // Row(children: [
              //   Column(
              //     children: [
              //       Text(
              //         item.waiting,
              //         style: const TextStyle(
              //           fontSize: 13,
              //           fontWeight: FontWeight.w600,
              //         ),
              //       ),
              //       const SizedBox(height: 3),
              //       Text(
              //         item.chance,
              //         style: TextStyle(
              //           fontSize: 11,
              //           color: isConfirmed ? Colors.green.shade700 : Colors.grey.shade600,
              //           fontWeight: isConfirmed ? FontWeight.w600 : FontWeight.normal,
              //         ),
              //       ),
              //     ],
              //   ),
              //
              // ],)
            ],
          ),
        ),
      ],
    );
  }

  Widget buildDateCard(String date, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: SizedBox(
        width: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              date,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blue : Colors.black,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.circle,
                  color: Colors.orange,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  "Few",
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? Colors.blue : Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              height: 6,
              width: 80,
              color: isSelected ? Colors.blue : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
