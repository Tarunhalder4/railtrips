import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/colors.dart';
import 'package:makeyourtripapp/core/network/train_api.dart';
import 'package:makeyourtripapp/features/railways/presentation/search_station_screen.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_booking_result.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_payment_result.dart';
import 'package:makeyourtripapp/features/railways/presentation/show_train_route.dart';
import 'package:makeyourtripapp/features/railways/presentation/train_filter_bottom_sheet.dart';
import '../../../core/widgets/utils/common_date_selector.dart';
import '../../flights/presentation/screens/flight_search_screen2.dart';
import '../../../core/utils/utills.dart';
import '../../../core/widgets/utils/common_button_widget.dart';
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
  //final ScrollController _scrollController = ScrollController();

  // bool _showBottomBar = true;
  // double _lastOffset = 0;
  // bool isTatkal = false;
  // bool isAcOnly = false;
  // bool isAvailable = false;

  final Rxn<TrainSearchResponse> searchResponse = Rxn<TrainSearchResponse>();
  late CommonDateSelector dateSelector;

  @override
  void initState() {
    super.initState();
    dateSelector = CommonDateSelector(
      dates: DemoData.dates,
      selectedIndex: selectedIndex,
      selectedDate: widget.date,
      showMonth: widget.showMonth,
      selectedText: 'Selected',
      unselectedText: 'View trains',
      onDateSelected: (date) {
        searchTrain();
      },
    );
    searchTrain();
   // _scrollController.addListener(_onScroll);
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

            dateSelector.build(),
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
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 4),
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

    trainList.assignAll(filtered);
  }

  @override
  void dispose() {
    dateSelector.dispose();
    super.dispose();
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
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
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

}
