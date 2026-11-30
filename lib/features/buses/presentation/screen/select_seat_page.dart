import 'dart:core';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/features/buses/presentation/screen/select_boarding_and_dropping_point_page.dart';
import '../controller/data_source_controller.dart';
import '../../../../core/network/bus_api.dart';
import '../../../../core/utils/utills.dart' as utils;
import '../../data/models/seat_model.dart';
import 'Seat/bus_seat_layout_response.dart';

class SelectSeatPage extends StatefulWidget {
  final String busType;
  final String travelName;
  final String routeId;
  final String traceId;
  final String resultIndex;
  final String origin;
  final String destination;
  final String journeyDate;

  const SelectSeatPage({
    Key? key,
    required this.busType,
    required this.travelName,
    required this.routeId,
    required this.traceId,
    required this.resultIndex,
    required this.origin,
    required this.destination,
    required this.journeyDate,
  }) : super(key: key);

  @override
  State<SelectSeatPage> createState() => _SelectSeatPageState();
}

class _SelectSeatPageState extends State<SelectSeatPage> {
  final RxList<String> selectedSeats = <String>[].obs;
  final RxMap<String, SeatDetail> selectedSeatsDetails =
      <String, SeatDetail>{}.obs;
  final RxDouble totalPrice = 0.0.obs;
  final RxMap<String, dynamic> seatLayoutData = <String, dynamic>{}.obs;
  final RxBool isLoading = true.obs;
  BusSeatLayoutResponse? busSeatLayoutResponse;
  final dataSourceController = Get.put(DataSourceController());

  @override
  void initState() {
    super.initState();
    _loadSeatLayoutData();
  }

  Future<void> _loadSeatLayoutData() async {
    try {
      if (dataSourceController.useLiveData.value) {
        final data = await BusApi.getSeatLayout(
          traceId: widget.traceId,
          resultIndex: widget.resultIndex,
        );
        // For now mark loaded
        final model = BusSeatLayoutResponse.fromJson(data);
        busSeatLayoutResponse = model;
        isLoading.value = false;
      } else {
        print('tarun Loaded1');
        final data = await utils.readSeatLayoutUpperLowerJsonFromAssets();
        print('tarun Loaded2');
        final model = BusSeatLayoutResponse.fromJson(data);
        busSeatLayoutResponse = model;
        isLoading.value = false;
      }
    } catch (e) {
      print('tarun Error loading seat layout data: $e');
      isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Obx(() {
        if (isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return SafeArea(
          child: Column(
            children: [
              // Route header
              _buildRouteHeader(),
          
              // Seat layout
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Double deck layout
                      if (busSeatLayoutResponse != null)
                        _buildDoubleDeckLayout(busSeatLayoutResponse!),
          
          
                    ],
                  ),
                ),
              ),
          
              // Bus service info
              _buildBusServiceInfo(),
              // Bottom summary
              _buildBottomSummary(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildRouteHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Text(
            '${widget.origin} → ${widget.destination}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoubleDeckLayout(BusSeatLayoutResponse busSeatLayoutResponse) {
    List<SeatDetail> lowerDeckSeats = [];
    List<SeatDetail> upperDeckSeats = [];

    for (var row in busSeatLayoutResponse
        .getBusSeatLayOutResult.seatLayoutDetails.seatLayout.seatDetails) {
      for (var seatDetail in row) {
        if (seatDetail.isUpper == true) {
          upperDeckSeats.add(seatDetail);
        } else {
          lowerDeckSeats.add(seatDetail);
        }
      }
    }

    // Check if we have both upper and lower deck seats
    bool hasUpperDeck = upperDeckSeats.isNotEmpty;
    bool hasLowerDeck = lowerDeckSeats.isNotEmpty;

    if (hasUpperDeck && hasLowerDeck) {
      // Both decks available
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lower Deck
          _buildDeckSection('Lower deck', lowerDeckSeats, false),
          const SizedBox(height: 16),
          // Upper Deck
          _buildDeckSection('Upper deck', upperDeckSeats, true),
        ],
      );
    } else if (hasLowerDeck) {
      // Only lower deck available
      return _buildDeckSection('Lower deck', lowerDeckSeats, false);
    } else if (hasUpperDeck) {
      // Only upper deck available
      return _buildDeckSection('Upper deck', upperDeckSeats, true);
    } else {
      // No seats available
      return const Center(
        child: Text('No seats available'),
      );
    }
  }

  Widget _buildDeckSection(
      String title, List<SeatDetail> deckSeats, bool isUpperDeck) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // Seat rows
          _buildSeatRow(deckSeats, isUpperDeck),
        ],
      ),
    );
  }

  Widget _buildSeatRow(List<SeatDetail> seats, bool isUpperDeck) {
    // Group seats by row number
    Map<String, List<SeatDetail>> seatsByRow = {};
    for (var seat in seats) {
      if (!seatsByRow.containsKey(seat.rowNo)) {
        seatsByRow[seat.rowNo] = [];
      }
      seatsByRow[seat.rowNo]!.add(seat);
    }

    // Get all row numbers and sort them
    var allRowNumbers = seatsByRow.keys.toList()
      ..sort((a, b) =>
          int.tryParse(a)?.compareTo(int.tryParse(b) ?? 0) ?? a.compareTo(b));

    // Find min and max row numbers to create complete range
    int minRow = int.tryParse(allRowNumbers.first) ?? 0;
    int maxRow = int.tryParse(allRowNumbers.last) ?? 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Flexible(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(maxRow - minRow + 1, (index) {
              int currentRow = minRow + index;
              String rowKey = currentRow
                  .toString()
                  .padLeft(3, '0'); // Format as "001", "002", etc.

              // Check if this row has seats
              bool hasSeats = seatsByRow.containsKey(rowKey);

              if (hasSeats) {
                // Sort seats within this row by column number
                var rowSeats = seatsByRow[rowKey]!
                  ..sort((a, b) =>
                      int.tryParse(a.columnNo)
                          ?.compareTo(int.tryParse(b.columnNo) ?? 0) ??
                      a.columnNo.compareTo(b.columnNo));

                return Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // // Row number label
                      // Container(
                      //   width: 30,
                      //   child: Text(
                      //     'R$rowKey',
                      //     style:
                      //         TextStyle(fontSize: 10, color: Colors.grey[600]),
                      //     textAlign: TextAlign.center,
                      //   ),
                      // ),
                      // const SizedBox(height: 4),
                      // Seats in this row
                      ...rowSeats
                          .map((seat) => Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 2.0),
                                child: _buildSeatWidget(seat, isUpperDeck),
                              ))
                          .toList(),
                    ],
                  ),
                );
              } else {
                // Empty row - add spacing for missing row
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Row number label for empty row
                      // Container(
                      //   width: 30,
                      //   child: Text(
                      //     'R$rowKey',
                      //     style:
                      //         TextStyle(fontSize: 10, color: Colors.grey[400]),
                      //     textAlign: TextAlign.center,
                      //   ),
                      // ),
                      const SizedBox(height: 4),
                      // Empty space indicator for missing row
                      SizedBox(
                        width: 30,
                        height: 30,
                        // decoration: BoxDecoration(
                        //   color: Colors.grey.shade100,
                        //   borderRadius: BorderRadius.circular(4),
                        //   border: Border.all(color: Colors.grey.shade300),
                        // ),
                        // child: Center(
                        //   child: Text(
                        //   ,
                        //     style:
                        //         TextStyle(fontSize: 8, color: Colors.grey[400]),
                        //   ),
                        // ),
                      ),
                    ],
                  ),
                );
              }
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildSeatWidget(SeatDetail seat, bool isUpperDeck) {
    return Obx(() {
      final isSelected = selectedSeats.contains(seat.seatName);
      final isAvailable = seat.seatStatus; // SeatStatus false means available

      return GestureDetector(
        onTap: isAvailable ? () => _toggleSeat(seat) : null,
        child: Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: Container(
            width: seat.width > 1 ? 80 : 45,
            // Wider for berth seats
            height: seat.height > 1 ? 80 : 50,
            // Taller for berth seats
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: _getSeatColor(isSelected, isAvailable, seat.isLadiesSeat,
                  seat.isMalesSeat, isUpperDeck),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey.shade300,
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ladies/Men indicator
                if (seat.isLadiesSeat || seat.isMalesSeat)
                  Icon(
                    seat.isLadiesSeat ? Icons.female : Icons.male,
                    size: 12,
                    color: isSelected ? Colors.white : Colors.pink,
                  ),

                // Seat name
                Text(
                  seat.seatName,
                  style: TextStyle(
                    fontSize: seat.width > 1 ? 14 : 12,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),

                // Price
                if (isAvailable)
                  Text(
                    '₹${seat.price.publishedPriceRoundedOff.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 8,
                      color: isSelected ? Colors.white70 : Colors.grey.shade600,
                    ),
                  ),

                // Seat type indicator
                if (seat.seatType == 1 && seat.width > 1)
                  Text(
                    'Berth',
                    style: TextStyle(
                      fontSize: 8,
                      color: isSelected ? Colors.white70 : Colors.grey.shade600,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Color _getSeatColor(bool isSelected, bool isAvailable, bool isLadiesSeat,
      bool isMalesSeat, bool isUpperDeck) {
    if (!isAvailable) {
      return Colors.grey.shade300;
    }
    if (isSelected) {
      return Colors.blue;
    }
    if (isLadiesSeat) {
      return Colors.pink.shade100;
    }
    if (isMalesSeat) {
      return Colors.blue.shade100;
    }
    if (isUpperDeck) {
      return Colors.orange.shade100;
    }
    return Colors.green.shade100;
  }

  Widget _buildBusServiceInfo() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row(
          //   children: [
          //     Container(
          //       width: 40,
          //       height: 40,
          //       decoration: BoxDecoration(
          //         color: Colors.pink.shade200,
          //         borderRadius: BorderRadius.circular(4),
          //       ),
          //       child: const Icon(Icons.directions_bus,
          //           color: Colors.pink, size: 20),
          //     ),
          //     const SizedBox(width: 12),
          //     Expanded(
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           const Text(
          //             'Demo Bus Travels',
          //             style: TextStyle(
          //               fontSize: 16,
          //               fontWeight: FontWeight.bold,
          //               color: Colors.black87,
          //             ),
          //           ),
          //           const SizedBox(height: 4),
          //           const Text(
          //             '21:15 - 06:05',
          //             style: TextStyle(
          //               fontSize: 14,
          //               color: Colors.grey,
          //             ),
          //           ),
          //           const SizedBox(height: 4),
          //           const Text(
          //             'Tue, 30 Sept',
          //             style: TextStyle(
          //               fontSize: 14,
          //               color: Colors.grey,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //     Column(
          //       children: [
          //         Row(
          //           children: [
          //             const Icon(Icons.star, color: Colors.yellow, size: 16),
          //             const SizedBox(width: 4),
          //             const Text(
          //               '3.4',
          //               style: TextStyle(
          //                 fontSize: 14,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           ],
          //         ),
          //         const Text(
          //           '114',
          //           style: TextStyle(
          //             fontSize: 12,
          //             color: Colors.grey,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ],
          // ),
          //
          // const SizedBox(height: 16),

          // Legend
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Legend',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _buildLegendItem('Available (Lower)', Colors.green.shade100),
            _buildLegendItem('Available (Upper)', Colors.orange.shade100),
            _buildLegendItem('Ladies Seat', Colors.pink.shade100),
            _buildLegendItem('Men Seat', Colors.blue.shade100),
            _buildLegendItem('Selected', Colors.blue),
            _buildLegendItem('Booked', Colors.grey.shade300),
          ],
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: Colors.grey.shade300),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildBottomSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '₹ ${totalPrice.value.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      '${selectedSeats.length} seat${selectedSeats.length != 1 ? 's' : ''}',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )),
          ),
          ElevatedButton(
            onPressed: selectedSeats.isNotEmpty
                ? () {
                    _continueToSelectBoardingPoint();
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text(
              'CONTINUE',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleSeat(SeatDetail seat) {
    if (selectedSeats.contains(seat.seatName)) {
      selectedSeats.remove(seat.seatName);
      selectedSeatsDetails.remove(seat.seatName);
      totalPrice.value -= seat.price.publishedPriceRoundedOff;
    } else {
      selectedSeats.add(seat.seatName);
      selectedSeatsDetails[seat.seatName] = seat;
      totalPrice.value += seat.price.publishedPriceRoundedOff;
    }
  }

  void _continueToSelectBoardingPoint() {
    // Convert selected seats to SelectedSeat objects with full SeatDetail
    List<SelectedSeat> selectedSeatsList =
        selectedSeatsDetails.values.map((seatDetail) {
      return SelectedSeat(
        seatNumber: seatDetail.seatName,
        seatType: seatDetail.isUpper ? 'Upper' : 'Lower',
        price: seatDetail.price.publishedPriceRoundedOff,
        passengerName: '', // Will be filled in PassengerInformationPage
        gender: '', // Will be filled in PassengerInformationPage
        age: 0, // Will be filled in PassengerInformationPage
        seatDetail: seatDetail, // Pass complete SeatDetail with pricing info
      );
    }).toList();

    // Navigate to SelectBoardingAndDroppingPointPage
    Get.to(() => SelectBoardingAndDroppingPointPage(
          selectedSeats: selectedSeatsList,
          busType: widget.busType,
          travelName: widget.travelName,
          routeId: widget.routeId,
          traceId: widget.traceId,
          resultIndex: widget.resultIndex,
          origin: widget.origin,
          destination: widget.destination,
          journeyDate: widget.journeyDate,
        ));
  }
}
