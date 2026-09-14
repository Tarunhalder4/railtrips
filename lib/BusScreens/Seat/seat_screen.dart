// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class SeatScreen extends StatefulWidget {
//   final Map<String, dynamic> seatResponse;
//
//   const SeatScreen({
//     Key? key,
//     required this.seatResponse,
//   }) : super(key: key);
//
//   @override
//   State<SeatScreen> createState() => _SeatScreenState();
// }
//
// class _SeatScreenState extends State<SeatScreen> {
//   final RxList<String> selectedSeats = <String>[].obs;
//   final RxDouble totalPrice = 0.0.obs;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Select Seats'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Route header
//           _buildRouteHeader(),
//
//           // Seat layout
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   // Double deck layout
//                   _buildDoubleDeckLayout(),
//
//                   // Bus service info
//                   _buildBusServiceInfo(),
//                 ],
//               ),
//             ),
//           ),
//
//           // Bottom summary
//           _buildBottomSummary(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRouteHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
//       ),
//       child: Row(
//         children: [
//           const Icon(Icons.arrow_back, size: 20),
//           const SizedBox(width: 8),
//           const Text(
//             'Bhopal → Gwalior',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDoubleDeckLayout() {
//     final seatDetails =
//         widget.seatResponse['SeatDetails'] as List<dynamic>? ?? [];
//
//     // Separate upper and lower deck seats
//     List<List<dynamic>> lowerDeckSeats = [];
//     List<List<dynamic>> upperDeckSeats = [];
//
//     for (var row in seatDetails) {
//       if (row is List) {
//         List<dynamic> lowerRow = [];
//         List<dynamic> upperRow = [];
//
//         for (var seat in row) {
//           if (seat['IsUpper'] == true) {
//             upperRow.add(seat);
//           } else {
//             lowerRow.add(seat);
//           }
//         }
//
//         if (lowerRow.isNotEmpty) lowerDeckSeats.add(lowerRow);
//         if (upperRow.isNotEmpty) upperDeckSeats.add(upperRow);
//       }
//     }
//
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Lower Deck
//         Expanded(
//           child: _buildDeckSection('Lower deck', lowerDeckSeats, false),
//         ),
//         const SizedBox(width: 16),
//         // Upper Deck
//         Expanded(
//           child: _buildDeckSection('Upper deck', upperDeckSeats, true),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDeckSection(
//       String title, List<List<dynamic>> deckSeats, bool isUpperDeck) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Deck title with steering wheel for lower deck
//         Row(
//           children: [
//             if (!isUpperDeck) ...[
//               const Icon(Icons.directions_bus, size: 20, color: Colors.grey),
//               const SizedBox(width: 8),
//             ],
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//
//         // Seat rows
//         ...deckSeats.map((row) => _buildSeatRow(row, isUpperDeck)).toList(),
//       ],
//     );
//   }
//
//   Widget _buildSeatRow(List<dynamic> seats, bool isUpperDeck) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children:
//               seats.map((seat) => _buildSeatWidget(seat, isUpperDeck)).toList(),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSeatWidget(Map<String, dynamic> seat, bool isUpperDeck) {
//     final seatName = seat['SeatName'] as String;
//     final seatStatus = seat['SeatStatus'] as bool;
//     final isLadiesSeat = seat['IsLadiesSeat'] as bool;
//     final isMalesSeat = seat['IsMalesSeat'] as bool;
//     final seatType = seat['SeatType'] as int;
//     final width = seat['Width'] as int;
//     final height = seat['Height'] as int;
//     final price = seat['Price']['PublishedPrice'] as double;
//
//     return Obx(() {
//       final isSelected = selectedSeats.contains(seatName);
//       final isAvailable = !seatStatus; // SeatStatus false means available
//
//       return GestureDetector(
//         onTap: isAvailable ? () => _toggleSeat(seatName, price) : null,
//         child: Container(
//           // width: width > 1 ? 90 : 90, // Wider for berth seats
//           // height: height > 1 ? 90 : 90, // Taller for berth seats
//           margin: const EdgeInsets.symmetric(horizontal: 2),
//           decoration: BoxDecoration(
//             color: _getSeatColor(isSelected, isAvailable, isLadiesSeat,
//                 isMalesSeat, isUpperDeck),
//             borderRadius: BorderRadius.circular(6),
//             border: Border.all(
//               color: isSelected ? Colors.blue : Colors.grey.shade300,
//               width: 1.5,
//             ),
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Ladies/Men indicator
//               if (isLadiesSeat || isMalesSeat)
//                 Icon(
//                   isLadiesSeat ? Icons.female : Icons.male,
//                   size: 12,
//                   color: isSelected ? Colors.white : Colors.pink,
//                 ),
//
//               // Seat name
//               Text(
//                 seatName,
//                 style: TextStyle(
//                   fontSize: width > 1 ? 14 : 12,
//                   fontWeight: FontWeight.bold,
//                   color: isSelected ? Colors.white : Colors.black87,
//                 ),
//               ),
//
//               // Price
//               if (isAvailable)
//                 Text(
//                   '₹${price.toInt()}',
//                   style: TextStyle(
//                     fontSize: 8,
//                     color: isSelected ? Colors.white70 : Colors.grey.shade600,
//                   ),
//                 ),
//
//               // Seat type indicator
//               if (seatType == 1 && width > 1)
//                 Text(
//                   'Berth',
//                   style: TextStyle(
//                     fontSize: 8,
//                     color: isSelected ? Colors.white70 : Colors.grey.shade600,
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
//
//   Color _getSeatColor(bool isSelected, bool isAvailable, bool isLadiesSeat,
//       bool isMalesSeat, bool isUpperDeck) {
//     if (!isAvailable) {
//       return Colors.grey.shade300;
//     }
//     if (isSelected) {
//       return Colors.blue;
//     }
//     if (isLadiesSeat) {
//       return Colors.pink.shade100;
//     }
//     if (isMalesSeat) {
//       return Colors.blue.shade100;
//     }
//     if (isUpperDeck) {
//       return Colors.orange.shade100;
//     }
//     return Colors.green.shade100;
//   }
//
//   Widget _buildBusServiceInfo() {
//     return Container(
//       margin: const EdgeInsets.only(top: 20),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: Colors.pink.shade200,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 child: const Icon(Icons.directions_bus,
//                     color: Colors.pink, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Demo Bus Travels',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       '21:15 - 06:05',
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       'Tue, 30 Sept',
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 children: [
//                   Row(
//                     children: [
//                       const Icon(Icons.star, color: Colors.yellow, size: 16),
//                       const SizedBox(width: 4),
//                       const Text(
//                         '3.4',
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const Text(
//                     '114',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 16),
//
//           // Legend
//           _buildLegend(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildLegend() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Legend',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Wrap(
//           spacing: 16,
//           runSpacing: 8,
//           children: [
//             _buildLegendItem('Available (Lower)', Colors.green.shade100),
//             _buildLegendItem('Available (Upper)', Colors.orange.shade100),
//             _buildLegendItem('Ladies Seat', Colors.pink.shade100),
//             _buildLegendItem('Men Seat', Colors.blue.shade100),
//             _buildLegendItem('Selected', Colors.blue),
//             _buildLegendItem('Booked', Colors.grey.shade300),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildLegendItem(String label, Color color) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           width: 16,
//           height: 16,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(3),
//             border: Border.all(color: Colors.grey.shade300),
//           ),
//         ),
//         const SizedBox(width: 6),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 12),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildBottomSummary() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Obx(() => Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       '₹ ${totalPrice.value.toStringAsFixed(0)}',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                     Text(
//                       '${selectedSeats.length} seat${selectedSeats.length != 1 ? 's' : ''}',
//                       style: const TextStyle(
//                         color: Colors.white54,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 )),
//           ),
//           ElevatedButton(
//             onPressed: selectedSeats.isNotEmpty
//                 ? () {
//                     _showSelectedSeats();
//                   }
//                 : null,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.blue,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(4),
//               ),
//             ),
//             child: const Text(
//               'CONTINUE',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _toggleSeat(String seatName, double price) {
//     if (selectedSeats.contains(seatName)) {
//       selectedSeats.remove(seatName);
//       totalPrice.value -= price;
//     } else {
//       selectedSeats.add(seatName);
//       totalPrice.value += price;
//     }
//   }
//
//   void _showSelectedSeats() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Selected Seats'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Seats: ${selectedSeats.join(', ')}'),
//             const SizedBox(height: 8),
//             Text('Total Price: ₹${totalPrice.value.toStringAsFixed(0)}'),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               Get.back(result: {
//                 'seats': selectedSeats.toList(),
//                 'totalPrice': totalPrice.value,
//               });
//             },
//             child: const Text('Continue'),
//           ),
//         ],
//       ),
//     );
//   }
// }
