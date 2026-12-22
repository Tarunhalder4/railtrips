// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:makeyourtripapp/Model/TrainModel/train_search_response.dart';
// import 'package:makeyourtripapp/TrainScreens/demo_data.dart';
// import '../Constants/colors.dart';
// import '../NetWork/ApiCalling/train_api.dart';
// import 'add_passenger_Screen/add_passenger_screen.dart';
//
//
// ///////////////////  Desine Fast
// class TrainSearchResultScreen extends StatefulWidget {
//   String from = "";
//   String to = "";
//   String date = "";
//   late Rx<TrainData> trains;
//   RxBool isLoading = true.obs;
//   RxString showError = "".obs;
//
//   TrainSearchResultScreen({
//     super.key,
//     required this.from,
//     required this.to,
//     required this.date,
//   });
//
//   @override
//   State<TrainSearchResultScreen> createState() => _TrainSearchResultScreenState();
// }
//
// class _TrainSearchResultScreenState extends State<TrainSearchResultScreen> {
//   final RxList<TrainData> trainList = <TrainData>[].obs;
//   RxInt selectedIndex = 0.obs;
//
//   @override
//   void initState() {
//     super.initState();
//     searchTrain();
//   }
//
//   Future<void> searchTrain() async {
//     try {
//       widget.isLoading.value = true;
//       TrainSearchResponse response = await TrainApi.searchTrain(
//         widget.from,
//         widget.to,
//         widget.date,
//       );
//       if (response.trains.isEmpty) {
//         widget.showError.value = "Not found Train";
//       } else {
//         trainList.value = response.trains.map((train) => TrainData.fromApi(train)).toList();
//       }
//     } catch (e) {
//       widget.showError.value = "Error : $e";
//     }
//     widget.isLoading.value = false;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: white,
//         body: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 16),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 60,
//                 child: Row(
//                   children: [
//                     IconButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       icon: const Icon(Icons.arrow_back),
//                     ),
//                     Expanded(
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 6),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade300,
//                           borderRadius: BorderRadius.circular(100),
//                         ),
//                         child: const Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               "NDLS - NewDelhi -> HWH - Howrah Jn",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             Text(
//                               "02 Oct, fri",
//                               style: TextStyle(fontSize: 12),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               height: 2,
//               color: Colors.grey,
//             ),
//             SizedBox(
//               height: 50,
//               child: Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Transform.rotate(
//                       angle: 4.7124,
//                       child: const Text("Oct"),
//                     ),
//                   ),
//                   Container(
//                     width: 2,
//                     height: 50,
//                     color: Colors.grey,
//                   ),
//                   Expanded(
//                     child: SizedBox(
//                       height: 47,
//                       child: ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: DemoData.dates.length,
//                         itemBuilder: (context, index) {
//                           final date = DemoData.dates[index];
//                           return GestureDetector(
//                               onTap: () {
//                                 selectedIndex.value = index;
//                               },
//                               child: Obx(
//                                 () => buildDateCard(
//                                   date,
//                                   selectedIndex.value == index,
//                                 ),
//                               ));
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               height: 2,
//               color: Colors.grey,
//             ),
//             Obx(() {
//               if (widget.isLoading.value) {
//                 return const Padding(
//                   padding: EdgeInsets.all(16),
//                   child: CircularProgressIndicator(),
//                 );
//               }
//               return const SizedBox.shrink();
//             }),
//
//             Expanded(
//               child: Obx(() {
//                 if (widget.showError.value.isNotEmpty) {
//                   return Center(
//                     child: Text(
//                       widget.showError.value,
//                       textAlign: TextAlign.center,
//                     ),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.only(top: 8),
//                   itemCount: trainList.length,
//                   itemBuilder: (context, index) {
//                     final train = trainList[index];
//                     return buildTrainCard(train);
//                   },
//                 );
//               }),
//             ),
//
//             // Expanded(
//             //     child: Obx(
//             //   () => ListView.builder(
//             //     padding: const EdgeInsets.only(top: 8),
//             //     itemCount: trainList.length,
//             //     itemBuilder: (context, index) {
//             //       final train = trainList[index];
//             //       return buildTrainCard(train);
//             //     },
//             //   ),
//             // )),
//           ],
//         ));
//   }
//
//   Widget buildTrainCard(TrainData train) {
//     return Container(
//       margin: const EdgeInsets.only(
//         bottom: 16,
//         left: 16,
//         right: 16,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: Colors.blue,
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(18),
//                   bottomRight: Radius.circular(18),
//                 ),
//                 color: Colors.green),
//             child: Padding(
//               padding: const EdgeInsets.only(right: 32.0, left: 32, top: 4, bottom: 4),
//               child: Text(
//                 "Nearby Station",
//                 style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // ------------------------------------------------
//                 // TRAIN NAME ROW
//                 // ------------------------------------------------
//
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Row(
//                         children: [
//                           Text(
//                             train.number,
//                             style: const TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Flexible(
//                             child: Text(
//                               train.name,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 3),
//                           Icon(
//                             Icons.chevron_right,
//                             size: 18,
//                             color: Colors.grey.shade600,
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // Food
//                     Container(
//                       padding: const EdgeInsets.all(7),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: const Icon(
//                         Icons.fastfood_outlined,
//                         size: 18,
//                         color: Colors.orange,
//                       ),
//                     ),
//
//                     const SizedBox(width: 8),
//
//                     // Rating
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Icon(
//                             Icons.star,
//                             size: 16,
//                             color: Colors.amber,
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             train.rating,
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 // ------------------------------------------------
//                 // TIME / ROUTE
//                 // ------------------------------------------------
//
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Expanded(
//                         flex: 3,
//                         child: Row(
//                           children: [
//                             // Departure
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   train.departure,
//                                   style: const TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 3),
//                                 Text(
//                                   train.originCode,
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             // Route line
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 12,
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         Container(
//                                           width: 7,
//                                           height: 7,
//                                           decoration: const BoxDecoration(
//                                             shape: BoxShape.circle,
//                                             color: Color(0xFF2563EB),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           child: Container(
//                                             height: 1.5,
//                                             color: Colors.grey.shade400,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           train.duration,
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             color: Colors.grey.shade600,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Expanded(
//                                           child: Container(
//                                             height: 1.5,
//                                             color: Colors.grey.shade400,
//                                           ),
//                                         ),
//                                         Container(
//                                           width: 7,
//                                           height: 7,
//                                           decoration: const BoxDecoration(
//                                             shape: BoxShape.circle,
//                                             color: Color(0xFF2563EB),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//
//                             // Arrival
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Text(
//                                   train.arrival,
//                                   style: const TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 3),
//                                 Text(
//                                   train.destinationCode,
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         )),
//                     Expanded(
//                       flex: 1,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           TextButton(
//                             onPressed: () {},
//                             style: TextButton.styleFrom(
//                               padding: EdgeInsets.zero,
//                               minimumSize: Size.zero,
//                               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                             ),
//                             child: const Text(
//                               "Schedule",
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 // ------------------------------------------------
//                 // SCHEDULE
//                 // ------------------------------------------------
//
//                 const SizedBox(height: 4),
//
//                 // ------------------------------------------------
//                 // CLASS LIST
//                 // ------------------------------------------------
//
//                 SizedBox(
//                   height: 90,
//                   child: ListView.separated(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: train.classes.length,
//                     separatorBuilder: (_, __) => const SizedBox(width: 10),
//                     itemBuilder: (context, index) {
//                       final item = train.classes[index];
//                       return buildTrainClassCard(item: item, trainNumber: train.number, from: train.originCode, to: train.destinationCode, date: widget.date);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildTrainClassCard({
//     required TrainClass item,
//     required String trainNumber,
//     required String from,
//     required String to,
//     required String date,
//   }) {
//     final bool isConfirmed = item.chance == "Confirmed";
//
//     return Column(
//       children: [
//         Text(
//           item.delay,
//           style: TextStyle(fontSize: 10, color: Colors.grey),
//         ),
//         SizedBox(
//           height: 4,
//         ),
//         Container(
//           width: 160,
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: Colors.grey.shade200,
//             ),
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.white70,
//                 Colors.orange.shade50,
//               ],
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 6,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Column(
//                 children: [
//                   Text(
//                     item.seatClass,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(width: 6),
//
//                   Text(
//                     "₹${item.price}",
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   // Container(
//                   //   padding: const EdgeInsets.symmetric(
//                   //     horizontal: 6,
//                   //     vertical: 3,
//                   //   ),
//                   //   decoration: BoxDecoration(
//                   //     color: item.type == "Tatkal" ? Colors.orange.shade50 : Colors.blue.shade50,
//                   //     borderRadius: BorderRadius.circular(5),
//                   //   ),
//                   //   child: Text(
//                   //     item.type,
//                   //     style: TextStyle(
//                   //       fontSize: 9,
//                   //       fontWeight: FontWeight.w600,
//                   //       color: item.type == "Tatkal" ? Colors.orange.shade800 : Colors.blue.shade800,
//                   //     ),
//                   //   ),
//                   // ),
//                   // const Spacer(),
//                   // Text(
//                   // "₹${item.price}",
//                   //   style: const TextStyle(
//                   //     fontSize: 14,
//                   //     fontWeight: FontWeight.bold,
//                   //   ),
//                   // ),
//                   //
//                   // ElevatedButton(onPressed:(){
//                   // }, child:Text("Book"))
//                 ],
//               ),
//
//               Spacer(),
//               SizedBox(
//                 height: 30,
//                 width: 80,
//                 child: ElevatedButton(
//                     onPressed: () {
//                       Get.to(AddPassengerScreen(
//                         trainNumber: trainNumber,
//                         from: from,
//                         to: to,
//                         date: date,
//                         classCode: item.seatClass,
//                         price: item.price,
//                         // mobile: "90981234",
//                       ));
//                     },
//                     style: ElevatedButton.styleFrom(
//                       minimumSize: Size.zero,
//                       padding: EdgeInsets.zero,
//                       tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                     ),
//                     child: Text(
//                       "Book",
//                       style: TextStyle(fontSize: 12),
//                     )),
//               )
//
// //              const SizedBox(height: 8),
//
//               // Row(children: [
//               //   Column(
//               //     children: [
//               //       Text(
//               //         item.waiting,
//               //         style: const TextStyle(
//               //           fontSize: 13,
//               //           fontWeight: FontWeight.w600,
//               //         ),
//               //       ),
//               //       const SizedBox(height: 3),
//               //       Text(
//               //         item.chance,
//               //         style: TextStyle(
//               //           fontSize: 11,
//               //           color: isConfirmed ? Colors.green.shade700 : Colors.grey.shade600,
//               //           fontWeight: isConfirmed ? FontWeight.w600 : FontWeight.normal,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               //
//               // ],)
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildDateCard(String date, bool isSelected) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 8, right: 8),
//       child: SizedBox(
//         width: 80,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Text(
//               date,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: isSelected ? Colors.blue : Colors.black,
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(
//                   Icons.circle,
//                   color: Colors.orange,
//                   size: 14,
//                 ),
//                 const SizedBox(width: 4),
//                 Text(
//                   "Few",
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: isSelected ? Colors.blue : Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 4),
//             Container(
//               height: 6,
//               width: 80,
//               color: isSelected ? Colors.blue : Colors.transparent,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//////////////////  Desine Second
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:makeyourtripapp/Model/TrainModel/train_search_response.dart';
// import 'package:makeyourtripapp/features/railways/demo_data.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/network/train_api.dart';
import 'package:makeyourtripapp/features/railways/presentation/search_station_screen.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_booking_result.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_payment_result.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_train_route.dart';
// import 'package:makeyourtripapp/features/railways/search_station_screen.dart';
// import 'package:makeyourtripapp/features/railways/show_booking_result.dart';
// import 'package:makeyourtripapp/TrainScreens/show_payment_result.dart';
// import 'package:makeyourtripapp/features/railways/show_train_route.dart';
import 'package:makeyourtripapp/features/railways/presentation/train_filter_bottom_sheet.dart';
import '../../../core/utils/function.dart';
import '../../flights/presentation/screens/flight_search_screen2.dart';
//import '../../../../Model/TrainModel/train_station.dart';
import '../../../core/utils/utills.dart';
import '../../../core/widgets/utils/common_button_widget.dart';
//import '../../../../TrainScreens/add_passenger_Screen/add_passenger_screen.dart';
import '../data/train_search_response.dart';
import '../data/train_station.dart';
import 'add_passenger_Screen/add_passenger_screen.dart';
import 'demo_data.dart';

class TrainSearchResultScreen extends StatefulWidget {
  Rx<TrainStation> from;
  Rx<TrainStation> to;
  Rx<DateTime> date;
  RxInt showMonth = DateTime.now().month.obs;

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
  final RxList<Train> trainList = <Train>[].obs;
  final RxList<Train> allTrainList = <Train>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isShowSearch = false.obs;
  final RxString showError = ''.obs;
  final RxInt selectedIndex = 0.obs;

  Map<String, dynamic> filter = {};
  final ScrollController _scrollController = ScrollController();

  // bool _showBottomBar = true;
  // double _lastOffset = 0;
  // bool isTatkal = false;
  // bool isAcOnly = false;
  // bool isAvailable = false;

  final Rxn<TrainSearchResponse> searchResponse = Rxn<TrainSearchResponse>();

  @override
  void initState() {
    super.initState();
    searchTrain();
    _scrollController.addListener(_onScroll);
  //  bottomBarSetUp();
  }

  // void bottomBarSetUp(){
  //   _scrollController.addListener(() {
  //     final currentOffset = _scrollController.offset;
  //
  //     // List ke top par Bottom Bar show rahega
  //     if (currentOffset <= 0) {
  //       if (!_showBottomBar) {
  //         setState(() => _showBottomBar = true);
  //       }
  //       _lastOffset = currentOffset;
  //       return;
  //     }
  //
  //     // Scroll down: hide, scroll up: show
  //     if (currentOffset > _lastOffset + 5) {
  //       if (_showBottomBar) {
  //         setState(() => _showBottomBar = false);
  //       }
  //     } else if (currentOffset < _lastOffset - 5) {
  //       if (!_showBottomBar) {
  //         setState(() => _showBottomBar = true);
  //       }
  //     }
  //
  //     _lastOffset = currentOffset;
  // });
  // }

  Future<void> searchTrain() async {
    isLoading.value = true;
    showError.value = '';
    trainList.clear();

    try {
      final TrainSearchResponse response = await TrainApi.searchTrain(widget.from.value.code, widget.to.value.code, "${widget.date.value.month.toString()}/${widget.date.value.day.toString()}/${widget.date.value.year.toString()}");

      searchResponse.value = response;

      allTrainList
        ..clear()
        ..addAll(response.trains);

      trainList.assignAll(response.trains);

      if (response.trains.isEmpty) {
        showError.value = 'No trains found';
      }
    } catch (e) {
      showError.value = 'Unable to load trains. Please try again.';
      debugPrint('Train search error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,

      body: SafeArea(
        child: Column(
          children: [
            Obx(
              () => isShowSearch.value ? showSearchScreen(widget.from, widget.to) : _buildHeader(context),
            ),
            _buildDateSelector(),
            const Divider(height: 1),
            Obx(() {
              if (isLoading.value) {
                return const LinearProgressIndicator();
              }
              return const SizedBox.shrink();
            }),
            Expanded(
              child: Obx(() {
                if (isLoading.value && trainList.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (showError.value.isNotEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.train_outlined,
                            size: 48,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            showError.value,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: searchTrain,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: searchTrain,
                  child: trainList.isEmpty
                      ? Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.train,
                            size: 60,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No trains found',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Try changing your filters.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ):ListView.builder(
                      // controller: _scrollController,
                      padding: const EdgeInsets.only(
                        top: 12,
                        bottom: 24,
                      ),
                      itemCount: trainList.length,
                      itemBuilder: (context, index) {
                        final train = trainList[index];
                        return InkWell(
                          onTap: () {
                            Get.to(
                              () => TrainRouteScreen(
                                trainNumber: train.number,
                                from: train.originCode,
                                to: train.destinationCode,
                              ),
                            );
                          },
                          child: buildTrainCard(train),
                        );
                      }),
                );
              }),
            ),
          ],
        ),
      ),

      // bottomNavigationBar: AnimatedContainer(
      //   duration: const Duration(milliseconds: 250),
      //   curve: Curves.easeInOut,
      //   height: _showBottomBar ? 80 : 0,
      //   child: Wrap(
      //     children: [
      //       BottomAppBar(
      //         child: SizedBox(
      //           height: 80, // 65 se 80 kar do
      //           child: Row(
      //             mainAxisAlignment: MainAxisAlignment.spaceAround,
      //             children: [
      //
      //               _buildFilterItem("Filter",Icons.filter_list),
      //
      //               _buildSwitch(
      //                 'Tatkal',
      //                 isTatkal,
      //                     (value) => setState(() => isTatkal = value),
      //               ),
      //
      //               _buildSwitch(
      //                 'AC Only',
      //                 isAcOnly,
      //                     (value) => setState(() => isAcOnly = value),
      //               ),
      //
      //               _buildSwitch(
      //                 'Available',
      //                 isAvailable,
      //                     (value) => setState(() => isAvailable = value),
      //               ),
      //
      //               _buildFilterItem("Short",Icons.sort),
      //
      //             ],
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }

  // Widget _buildSwitch(
  //     String title,
  //     bool value,
  //     ValueChanged<bool> onChanged,
  //     ) {
  //   return Flexible(
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         SizedBox(
  //           height: 30,
  //           child: FittedBox(
  //             fit: BoxFit.scaleDown,
  //             child: Switch(
  //               value: value,
  //               onChanged: onChanged,
  //             ),
  //           ),
  //         ),
  //
  //         Text(
  //           title,
  //           maxLines: 1,
  //           overflow: TextOverflow.ellipsis,
  //           style: const TextStyle(fontSize: 10),
  //         ),
  //
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildFilterItem(
  //     String title,
  //     IconData icon
  //     ) {
  //   return Flexible(
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         SizedBox(
  //           height: 30,
  //           child: FittedBox(
  //             fit: BoxFit.scaleDown,
  //             child:  IconButton(
  //               onPressed: () {},
  //               icon: Icon(icon),
  //             ),
  //           ),
  //         ),
  //
  //         Text(
  //           title,
  //           maxLines: 1,
  //           overflow: TextOverflow.ellipsis,
  //           style: const TextStyle(fontSize: 10),
  //         ),
  //
  //       ],
  //     ),
  //   );
  // }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          Expanded(
            child: Obx(() {
              final response = searchResponse.value;

              final fromName = response?.from.name.isNotEmpty == true ? response!.from.name : widget.from.value.name;

              final toName = response?.to.name.isNotEmpty == true ? response!.to.name : widget.to.value.name;

              return InkWell(
                onTap: () => {isShowSearch.value = true},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$fromName → $toName',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "${widget.date.value.day.toString()}/${widget.date.value.month.toString()}/${widget.date.value.year.toString()}",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'booking':
                  Get.to(TrainBookingHistoryScreen());
                  break;

                case 'payment':
                  Get.to(TrainPaymentHistoryScreen());
                  break;

                case 'filter':
                  // Get.to(TrainPaymentHistoryScreen());

                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    useSafeArea: true,
                    builder: (context) => TrainFilterBottomSheet(
                      initialFilters: filter,
                      onApply: (filters) {
                        // Apply filters to train list
                        filter = filters;
                        applyTrainFilters(filter);
                      },
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'booking',
                child: Row(
                  children: [
                    Icon(Icons.visibility_outlined),
                    SizedBox(width: 10),
                    Text('My Booking'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'payment',
                child: Row(
                  children: [
                    Icon(Icons.monetization_on),
                    SizedBox(width: 10),
                    Text('All Payments'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'filter',
                child: Row(
                  children: [
                    Icon(Icons.filter_list),
                    SizedBox(width: 10),
                    Text('Filter'),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void applyTrainFilters(Map<String, dynamic> filters) {
    List<Train> filtered = allTrainList.map((train) {
      return train.copyWith(
        fares: train.fares.map((fare) {
          return fare.copyWith();
        }).toList(),
      );
    }).toList();

    // 1. Departure Time filter
    filtered = filtered.where((train) {
      return matchesTimeFilter(
        train.departure,
        filters['departureTime'] ?? 'Any Time',
      );
    }).toList();

    // 2. Arrival Time filter
    filtered = filtered.where((train) {
      return matchesTimeFilter(
        train.arrival,
        filters['arrivalTime'] ?? 'Any Time',
      );
    }).toList();

    // 3. AC Only filter
    if (filters['acOnly'] == true) {
      final allowedClasses = {'1A', '2A', '3A', '3E', 'CC', 'EC'};
      filtered = filtered.where((train) {
        // Train ke fares mein sirf allowed classes rakho
        train.fares.retainWhere(
          (fare) => allowedClasses.contains(
            fare.code.trim().toUpperCase(),
          ),
        );
        // Sirf wahi train rakho jisme AC fare available ho
        return train.fares.isNotEmpty;
      }).toList();
    }

    // 4. Sort
    switch (filters['sortBy']) {
      case 'Departure Time':
        filtered.sort(
          (a, b) => timeToMinutes(a.departure).compareTo(timeToMinutes(b.departure)),
        );
        break;

      case 'Arrival Time':
        filtered.sort(
          (a, b) => timeToMinutes(a.arrival).compareTo(timeToMinutes(b.arrival)),
        );
        break;

      case 'Duration':
        filtered.sort(
          (a, b) => a.travelMinutes.compareTo(b.travelMinutes),
        );
        break;

      case 'Train Name':
        filtered.sort(
          (a, b) => a.name.compareTo(b.name),
        );
        break;
    }

    // Update observable list
    trainList.assignAll(filtered);
  }

  int timeToMinutes(String time) {
    final parts = time.trim().split(':');

    if (parts.length < 2) return 0;

    final hour = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;

    return hour * 60 + minute;
  }

  bool matchesTimeFilter(String time, String filter) {
    if (filter == 'Any Time') return true;

    final minutes = timeToMinutes(time);

    switch (filter) {
      case 'Early Morning (00-06)':
        return minutes >= 0 && minutes < 360;

      case 'Morning (06-12)':
        return minutes >= 360 && minutes < 720;

      case 'Afternoon (12-18)':
        return minutes >= 720 && minutes < 1080;

      case 'Night (18-24)':
        return minutes >= 1080 && minutes < 1440;

      default:
        return true;
    }
  }

  // --------------------------------------------------
  // DATE SELECTOR
  // --------------------------------------------------

  Widget _buildDateSelector() {
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Transform.rotate(
              angle: 4.7124,
              child: Obx(() => Text(monthShort(widget.showMonth.value))),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: DemoData.dates.length,
              itemBuilder: (context, index) {
                final date = DemoData.dates[index];

                return Obx(
                  () => buildDateCard(
                    date,
                    selectedIndex.value == index,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final index = (_scrollController.offset / 70).round();

    if (index >= 0 && index < DemoData.dates.length) {
      final date = DemoData.dates[index];
     // final month = DateFormat('MMMM yyyy').format(date);

      if (widget.showMonth.value != date.month) {
        widget.showMonth.value = date.month;
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Widget buildDateCard(DateTime date, bool isSelected) {
    return GestureDetector(
      onTap: () {
        selectedIndex.value = DemoData.dates.indexOf(date);
        widget.date.value = date;
        searchTrain();
        // Note:
        // Actual API date search ke liye selected date ko
        // YYYY-MM-DD mein convert karke API dobara call karein.
      },
      child: Container(
        width: 80,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? Colors.blue : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Column(
          children: [
            Text(
              "${intChangeInWeekday(date.weekday)}, ${date.day}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blue : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              isSelected ? 'Selected' : 'View trains',
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? Colors.blue : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // TRAIN CARD
  // --------------------------------------------------

  Widget buildTrainCard(Train train) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 16,
        left: 12,
        right: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.blue.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 5,
            ),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(17),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: const Text(
              'Near by station',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TRAIN NAME AND NUMBER

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${train.number} - ${train.name}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (train.fullName.isNotEmpty && train.fullName != train.name)
                            Text(
                              train.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        train.type.isEmpty ? 'Train' : train.type,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // DEPARTURE AND ARRIVAL

                Row(
                  children: [
                    Expanded(
                      child: _buildStationTime(
                        time: train.departure,
                        code: train.fromCode,
                        name: train.fromName,
                        alignment: CrossAxisAlignment.start,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Text(
                            train.travelTime,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _dot(),
                              Expanded(
                                child: Container(
                                  height: 1.5,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                              const Icon(
                                Icons.train,
                                size: 18,
                                color: Colors.blue,
                              ),
                              Expanded(
                                child: Container(
                                  height: 1.5,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                              _dot(),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${train.distanceKm} km',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _buildStationTime(
                        time: train.arrival,
                        code: train.toCode,
                        name: train.toName,
                        alignment: CrossAxisAlignment.end,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // RUNNING DAYS

                if (train.runningDays.isNotEmpty)
                  Text(
                    'Runs: ${getSelectedDays(train.runningDays)}',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),

                const SizedBox(height: 8),

                // AVAILABLE CLASSES AND FARES

                if (train.fares.isEmpty)
                  const Text(
                    'Class information unavailable',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  )
                else
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: train.fares.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        //final classCode = train.classes[index];

                        // final fare = _findFare(
                        //   train,
                        //   classCode,
                        // );

                        final fare = train.fares[index];

                        return buildTrainClassCard(
                          classCode: fare.code,
                          fare: fare,
                          trainNumber: train.number,
                          from: train.fromCode,
                          to: train.toCode,
                          date: "${widget.date.value.day.toString()}/${widget.date.value.month.toString()}/${widget.date.value.year.toString()}",
                        );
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

  Widget _buildStationTime({
    required String time,
    required String code,
    required String name,
    required CrossAxisAlignment alignment,
  }) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          time,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          code,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _dot() {
    return Container(
      width: 7,
      height: 7,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF2563EB),
      ),
    );
  }

  // --------------------------------------------------
  // FIND FARE FOR CLASS
  // --------------------------------------------------

  Fare? _findFare(Train train, String classCode) {
    final fares = train.fares;

    if (fares == null || fares.isEmpty) {
      return null;
    }

    for (final fare in fares) {
      if (fare.code.toUpperCase() == classCode.toUpperCase()) {
        return fare;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // CLASS / FARE CARD
  // --------------------------------------------------

  Widget buildTrainClassCard({
    required String classCode,
    required Fare? fare,
    required String trainNumber,
    required String from,
    required String to,
    required String date,
  }) {
    final adultPrice = fare?.adult ?? 0;

    return Container(
      width: 130,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.orange.shade50,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  classCode,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(
                Icons.event_seat_outlined,
                size: 17,
                color: Colors.blue,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            fare == null ? 'Fare unavailable' : 'Adult: ₹$adultPrice',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fare == null ? Colors.grey : Colors.black87,
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 30,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: fare == null
                  ? null
                  : () {
                      Get.to(
                        () => AddPassengerScreen(
                          trainNumber: trainNumber,
                          from: from,
                          to: to,
                          date: date,
                          classCode: classCode,
                          price: adultPrice.toString(),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                minimumSize: Size.zero,
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Book',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget showSearchScreen(Rx<TrainStation> selectedStationFrom, Rx<TrainStation> selectedStationTo) {
    void swapStations() {
      final temp = selectedStationFrom.value;
      selectedStationFrom.value = selectedStationTo.value;
      selectedStationTo.value = temp;
    }

    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => {isShowSearch.value = false},
                  child: Icon(
                    Icons.cancel_sharp,
                    size: 30,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Text("Modify Your Search")
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Column(
                  children: [
                    Obx(
                      () => InfoRowCard(
                        onTapLeft: () async {
                          final result = await Get.bottomSheet<TrainStation>(
                            SearchStationScreen(
                              initialActiveFieldText: "",
                            ),
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            isDismissible: true,
                            enableDrag: true,
                          );

                          if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                            if (selectedStationTo.value.code == result.code) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: Source and Destination Station must not be same'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              selectedStationFrom.value = result;
                            }
                          }
                        },
                        title1: "From",
                        title2: selectedStationFrom.value.name,
                        leftIcon: Icons.pin_drop_outlined,
                      ),
                    ),
                    Obx(
                      () => InfoRowCard(
                        onTapLeft: () async {
                          final result = await Get.bottomSheet<TrainStation>(
                            SearchStationScreen(
                              initialActiveFieldText: "",
                            ),
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            isDismissible: true,
                            enableDrag: true,
                          );

                          if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                            if (selectedStationFrom.value.code == result.code) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: Source and Destination Station must not be same'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              selectedStationTo.value = result;
                            }
                          }
                        },
                        title1: "To",
                        leftIcon: Icons.pin_drop_outlined,
                        title2: selectedStationTo.value.name,
                      ),
                    ),
                  ],
                ),
                Positioned(
                  right: 20,
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 4,
                    child: IconButton(
                      onPressed: swapStations,
                      icon: const Icon(
                        Icons.swap_vert,
                        color: Colors.blue,
                      ),
                      tooltip: "Swap stations",
                    ),
                  ),
                ),
              ],
            ),
            Obx(
              () => InfoRowCard(
                  onTapLeft: () {
                    CommonButtonWidget.pickDate(context);
                  },
                  title1: "DATE",
                  title3: formatDate1(CommonButtonWidget.selectedDate.value),
                  leftIcon: Icons.calendar_month),
            ),
            SizedBox(height: 40),
            GradientButton(
              onPressed: () => {widget.to.value.code = selectedStationTo.value.code, widget.from.value.code = selectedStationFrom.value.code, widget.date.value = CommonButtonWidget.selectedDate.value, searchTrain(), isShowSearch.value = false},
              text: "SEARCH",
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

// @override
// void dispose() {
//   _scrollController.dispose();
//   super.dispose();
// }
}
