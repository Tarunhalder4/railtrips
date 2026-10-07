import 'package:flutter/material.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_booking_request.dart';

class BookingReviewScreen extends StatelessWidget {
  final TrainBookingRequest request;

  const BookingReviewScreen({
    super.key,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Review Booking"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: request.passengers.length,
        itemBuilder: (context, index) {
          final passenger = request.passengers[index];

          return ListTile(
            title: Text(passenger.name),
            subtitle: Text(
              "Age: ${passenger.age}  | "
              "Gender: ${passenger.gender}  | "
              "Berth: ${passenger.berth}",
            ),
          );
        },
      ),
    );
  }
}
