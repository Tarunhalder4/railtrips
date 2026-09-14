// import 'package:get/get.dart';
// import 'package:makeyourtripapp/Model/BusModel/seat_model.dart';
// import 'package:makeyourtripapp/Model/BusModel/seat_layout_response.dart'
//     as api;
// import 'package:makeyourtripapp/NetWork/ApiCalling/bus_api.dart';
//
// class SeatSelectionController extends GetxController {
//   final RxList<SelectedSeat> selectedSeats = <SelectedSeat>[].obs;
//   final Rx<SeatLayout?> seatLayout = Rx<SeatLayout?>(null);
//   final RxBool isLoading = false.obs;
//   final RxString selectedGender = 'Male'.obs;
//   final RxInt totalPrice = 0.obs;
//
//   // Initialize seat layout from API
//   void initializeSeatLayout(
//       String busType, String traceId, String resultIndex) async {
//     isLoading.value = true;
//
//     try {
//       final response = await BusApi.getSeatLayout(
//         agentId: "GTA101",
//         traceId: traceId,
//         resultIndex: resultIndex,
//       );
//
//       if (response.getBusSeatLayoutResult.responseStatus == 1) {
//         final apiSeatLayout =
//             response.getBusSeatLayoutResult.seatLayoutDetails.seatLayout;
//         final seats = _convertApiSeatsToLocalSeats(apiSeatLayout);
//
//         seatLayout.value = SeatLayout(
//           seats: seats,
//           totalRows: apiSeatLayout.noOfRows,
//           seatsPerRow: apiSeatLayout.noOfColumns,
//           busType: busType,
//           layoutType: _determineLayoutType(apiSeatLayout),
//         );
//       } else {
//         // Fallback to sample data if API fails
//        //_loadSampleData(busType);
//       }
//     } catch (e) {
//       print('Error loading seat layout: $e');
//       // Fallback to sample data
//      // _loadSampleData(busType);
//     }
//
//     isLoading.value = false;
//   }
//
//   // Fallback method for sample data
//   void _loadSampleData(String busType) {
//     List<List<SeatModel?>> seats = [];
//
//     if (busType.contains('2+2')) {
//       seats = _create2Plus2Layout();
//     } else if (busType.contains('2+1')) {
//       seats = _create2Plus1Layout();
//     } else if (busType.contains('1+1')) {
//       seats = _create1Plus1Layout();
//     } else {
//       seats = _create2Plus2Layout();
//     }
//
//     seatLayout.value = SeatLayout(
//       seats: seats,
//       totalRows: seats.length,
//       seatsPerRow: seats.isNotEmpty ? seats[0].length : 4,
//       busType: busType,
//       layoutType: busType.contains('2+2')
//           ? '2+2'
//           : busType.contains('2+1')
//               ? '2+1'
//               : '1+1',
//     );
//   }
//
//   // Convert API seat data to local seat models
//   List<List<SeatModel?>> _convertApiSeatsToLocalSeats(
//       api.SeatLayout apiLayout) {
//     List<List<SeatModel?>> seats = [];
//
//     for (int row = 0; row < apiLayout.seatDetails.length; row++) {
//       List<SeatModel?> rowSeats = [];
//
//       for (int col = 0; col < apiLayout.seatDetails[row].length; col++) {
//         final seatDetail = apiLayout.seatDetails[row][col];
//
//         rowSeats.add(SeatModel(
//           seatNumber: seatDetail.seatName,
//           seatType: seatDetail.isUpper ? 'upper' : 'lower',
//           isAvailable: seatDetail.seatStatus,
//           isFemale: seatDetail.isLadiesSeat,
//           isMale: seatDetail.isMalesSeat,
//           price: seatDetail.price.publishedPrice,
//           isLadiesSeat: seatDetail.isLadiesSeat,
//           isWindowSeat: _isWindowSeat(col, apiLayout.noOfColumns),
//           isAisleSeat: _isAisleSeat(col, apiLayout.noOfColumns),
//         ));
//       }
//
//       seats.add(rowSeats);
//     }
//
//     return seats;
//   }
//
//   bool _isWindowSeat(int col, int totalColumns) {
//     // First and last columns are typically window seats
//     return col == 0 || col == totalColumns - 1;
//   }
//
//   bool _isAisleSeat(int col, int totalColumns) {
//     // Middle columns are typically aisle seats
//     return col == (totalColumns / 2).floor() ||
//         col == (totalColumns / 2).floor() - 1;
//   }
//
//   String _determineLayoutType(api.SeatLayout apiLayout) {
//     // Determine layout type based on number of columns
//     if (apiLayout.noOfColumns >= 6) return '2+2';
//     if (apiLayout.noOfColumns >= 4) return '2+1';
//     return '1+1';
//   }
//
//   List<List<SeatModel?>> _create2Plus2Layout() {
//     List<List<SeatModel?>> seats = [];
//
//     for (int row = 1; row <= 12; row++) {
//       List<SeatModel?> rowSeats = [];
//
//       // Left side (2 seats)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}L',
//         seatType: 'lower',
//         isAvailable: row % 3 != 0, // Some seats unavailable
//         isWindowSeat: true,
//         price: 500.0,
//       ));
//
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}UL',
//         seatType: 'upper',
//         isAvailable: row % 4 != 0,
//         price: 500.0,
//       ));
//
//       // Aisle
//       rowSeats.add(null);
//
//       // Right side (2 seats)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}R',
//         seatType: 'lower',
//         isAvailable: row % 5 != 0,
//         isWindowSeat: true,
//         price: 500.0,
//       ));
//
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}UR',
//         seatType: 'upper',
//         isAvailable: row % 6 != 0,
//         price: 500.0,
//       ));
//
//       seats.add(rowSeats);
//     }
//
//     return seats;
//   }
//
//   List<List<SeatModel?>> _create2Plus1Layout() {
//     List<List<SeatModel?>> seats = [];
//
//     for (int row = 1; row <= 12; row++) {
//       List<SeatModel?> rowSeats = [];
//
//       // Left side (2 seats)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}L',
//         seatType: 'lower',
//         isAvailable: row % 3 != 0,
//         isWindowSeat: true,
//         price: 600.0,
//       ));
//
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}UL',
//         seatType: 'upper',
//         isAvailable: row % 4 != 0,
//         price: 600.0,
//       ));
//
//       // Aisle
//       rowSeats.add(null);
//
//       // Right side (1 seat)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}R',
//         seatType: 'lower',
//         isAvailable: row % 5 != 0,
//         isWindowSeat: true,
//         price: 600.0,
//       ));
//
//       seats.add(rowSeats);
//     }
//
//     return seats;
//   }
//
//   List<List<SeatModel?>> _create1Plus1Layout() {
//     List<List<SeatModel?>> seats = [];
//
//     for (int row = 1; row <= 12; row++) {
//       List<SeatModel?> rowSeats = [];
//
//       // Left side (1 seat)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}L',
//         seatType: 'lower',
//         isAvailable: row % 3 != 0,
//         isWindowSeat: true,
//         price: 700.0,
//       ));
//
//       // Aisle
//       rowSeats.add(null);
//
//       // Right side (1 seat)
//       rowSeats.add(SeatModel(
//         seatNumber: '${row}R',
//         seatType: 'lower',
//         isAvailable: row % 5 != 0,
//         isWindowSeat: true,
//         price: 700.0,
//       ));
//
//       seats.add(rowSeats);
//     }
//
//     return seats;
//   }
//
//   // Toggle seat selection
//   void toggleSeatSelection(int row, int col) {
//     if (seatLayout.value == null) return;
//
//     final seats = seatLayout.value!.seats;
//     if (row >= seats.length ||
//         col >= seats[row].length ||
//         seats[row][col] == null) return;
//
//     final seat = seats[row][col]!;
//     if (!seat.isAvailable) return;
//
//     if (seat.isSelected) {
//       // Deselect seat
//       seats[row][col] = seat.copyWith(isSelected: false);
//       selectedSeats.removeWhere((s) => s.seatNumber == seat.seatNumber);
//     } else {
//       // Select seat
//       seats[row][col] = seat.copyWith(isSelected: true);
//       selectedSeats.add(SelectedSeat(
//         seatNumber: seat.seatNumber,
//         seatType: seat.seatType,
//         price: seat.price,
//         passengerName: '',
//         gender: selectedGender.value,
//         age: 25,
//       ));
//     }
//
//     _calculateTotalPrice();
//     seatLayout.refresh();
//   }
//
//   void _calculateTotalPrice() {
//     totalPrice.value =
//         selectedSeats.fold(0, (sum, seat) => sum + seat.price.toInt());
//   }
//
//   // Clear all selections
//   void clearSelections() {
//     selectedSeats.clear();
//     totalPrice.value = 0;
//
//     if (seatLayout.value != null) {
//       for (int row = 0; row < seatLayout.value!.seats.length; row++) {
//         for (int col = 0; col < seatLayout.value!.seats[row].length; col++) {
//           if (seatLayout.value!.seats[row][col] != null) {
//             seatLayout.value!.seats[row][col] =
//                 seatLayout.value!.seats[row][col]!.copyWith(isSelected: false);
//           }
//         }
//       }
//       seatLayout.refresh();
//     }
//   }
//
//   // Get seat status for display
//   String getSeatStatus(SeatModel seat) {
//     if (!seat.isAvailable) return 'Unavailable';
//     if (seat.isSelected) return 'Selected';
//     if (seat.isFemale) return 'Female';
//     if (seat.isMale) return 'Male';
//     return 'Available';
//   }
// }
