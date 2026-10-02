// TODO Implement this library.import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../Model/ResponseModel/ssr_response.dart';

class SeatSelectionScreen extends StatefulWidget {
  final SsrResponse ssrResponse;
  final SeatSelectionController seatController;
  final int totalNumberOfPerson;

  const SeatSelectionScreen(
      {super.key,
      required this.ssrResponse,
      required this.seatController,
      required this.totalNumberOfPerson});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    // Calculate maximum row length instead of hardcoding index 4
    int mRow = 0;
    final rowSeats = widget.ssrResponse.seatDynamic?.segmentSeat?[0].rowSeats;
    if (rowSeats != null && rowSeats.isNotEmpty) {
      // Find the row with maximum seats
      for (var row in rowSeats) {
        if (row.seats != null && row.seats!.length > mRow) {
          mRow = row.seats!.length;
        }
      }
    }

    int mCol = rowSeats?.length ?? 0;

    // Check if we have valid seat data
    final segmentSeat = widget.ssrResponse.seatDynamic?.segmentSeat;
    if (segmentSeat == null ||
        segmentSeat.isEmpty ||
        segmentSeat[0].rowSeats == null ||
        segmentSeat[0].rowSeats!.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Select Seats"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.event_seat, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                "No seat layout available",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Seats"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset("assets/images/FlightLogo/flightTop.png",
                        width: double.infinity, fit: BoxFit.fill),

                    // Top row seat numbers
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(""),
                        ...List.generate(mRow, (colIndex) {
                          // Find first row with enough seats to show this column
                          final rowSeats = widget.ssrResponse.seatDynamic
                              ?.segmentSeat?[0].rowSeats;
                          Seat? seat;
                          if (rowSeats != null && rowSeats.isNotEmpty) {
                            for (var row in rowSeats) {
                              if (row.seats != null &&
                                  row.seats!.length > colIndex) {
                                seat = row.seats![colIndex];
                                break;
                              }
                            }
                          }
                          return Text("${seat?.seatNo ?? ''}");
                        }),
                        const Text(""),
                      ],
                    ),

                    ListView.builder(
                      itemCount: mCol,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, rowIndex) {
                        final segmentSeat =
                            widget.ssrResponse.seatDynamic?.segmentSeat;
                        if (segmentSeat == null ||
                            segmentSeat.isEmpty ||
                            segmentSeat[0].rowSeats == null ||
                            rowIndex >= segmentSeat[0].rowSeats!.length) {
                          return const SizedBox.shrink();
                        }

                        final row = segmentSeat[0].rowSeats![rowIndex];
                        final rowNo =
                            (row.seats != null && row.seats!.isNotEmpty)
                                ? row.seats![0].rowNo ?? '${rowIndex + 1}'
                                : '${rowIndex + 1}';

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(rowNo),
                                  const SizedBox(width: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ...List.generate(row.seats?.length ?? 0,
                                          (colIndex) {
                                        final seat = row.seats?[colIndex];
                                        return getSeats(seat);
                                      }),
                                    ],
                                  ),
                                  const SizedBox(width: 8),
                                  Text(rowNo),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    ),

                    Image.asset("assets/images/FlightLogo/flightBottom.png",
                        width: double.infinity, fit: BoxFit.fill),
                  ],
                ),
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
                              "₹ ${widget.seatController.totalSeatPrice().toStringAsFixed(0)}",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${widget.seatController.selectedSeats.length} seat${widget.seatController.selectedSeats.length != 1 ? 's' : ''}",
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
                        Get.back(result: widget.seatController.selectedSeats);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4))),
                      child: Text("CONTINUE",
                          style: TextStyle(fontSize: 10, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget getSeats(Seat? seat) {
    if (seat == null) return const SizedBox();

    if (seat.availablityType == 1) {
      return Obx(() {
        bool isSelected = widget.seatController.isSelected(seat);

        return InkWell(
          onTap: () {
            widget.seatController.toggleSeat(seat, widget.totalNumberOfPerson);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            padding: isSelected ? EdgeInsets.zero : const EdgeInsets.all(8),
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue
                  : getSeatColor((seat.price ?? 0).toDouble()),
              borderRadius: BorderRadius.circular(4),
            ),
            child: isSelected
                ? Image.asset("assets/images/FlightLogo/select.jpeg",
                    fit: BoxFit.cover)
                : Center(
                    child: Text(
                      "${seat.price ?? 0.0}",
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                      ),
                    ),
                  ),
          ),
        );
      });
    } else {
      return InkWell(
        onTap: () {
          Fluttertoast.showToast(msg: "This seat is already booked");
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width:45,
          height: 45,
          child: Center(
            child: Image.asset("assets/images/FlightLogo/noSeat.png",
                fit: BoxFit.fill),
          ),
        ),
      );
    }
  }

  Color getSeatColor(double price) {
    if (price == 0) return Colors.green;

    const double maxPrice = 1000;
    double t = (price / maxPrice).clamp(0.0, 1.0);

    if (t <= 0.5) {
      return Color.lerp(Colors.orange[500], Colors.orange[900], t * 2)!;
    } else {
      return Color.lerp(Colors.red[500], Colors.red[900], (t - 0.5) * 2)!;
    }
  }
}

class SeatSelectionController extends GetxController {
  var selectedSeats = <Seat>[].obs;

  void toggleSeat(Seat seat, int totalNumberOfPerson) {
    if (isSelected(seat)) {
      selectedSeats.removeWhere((s) => s.code == seat.code);
    } else {
      if (selectedSeats.length >= totalNumberOfPerson) {
        Fluttertoast.showToast(msg: "only add $totalNumberOfPerson seats");
      } else {
        selectedSeats.add(seat);
      }
    }
  }

  void clearSeat(){
    selectedSeats.clear();
  }

  double totalSeatPrice() {
    double total = 0.0;
    for (var seat in selectedSeats) {
      if (seat.price != null) {
        total += seat.price!;
      }
    }
    return total;
  }

  bool isSelected(Seat seat) {
    return selectedSeats.any((s) => s.code == seat.code);
  }
}
