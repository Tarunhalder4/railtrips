import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/TrainScreens/add_passenger_Screen/passenger_card.dart';
import 'package:makeyourtripapp/TrainScreens/add_passenger_Screen/passenger_controller.dart';
import '../booking_review_screen.dart';
import '../show_account_dialog.dart';

class AddPassengerScreen extends StatelessWidget {
  final String trainNumber;
  final String from;
  final String to;
  final String date;
  final String classCode;
  final String mobile;

  AddPassengerScreen({
    super.key,
    required this.trainNumber,
    required this.from,
    required this.to,
    required this.date,
    required this.classCode,
    required this.mobile,
  });

  final PassengerController controller = Get.put(PassengerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Passenger Details"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.passengers.length,
                itemBuilder: (context, index) {
                  final passenger = controller.passengers[index];

                  return PassengerCard(
                    index: index,
                    passenger: passenger,
                    controller: controller,
                  );
                },
              ),
            ),
          ),

          // Mobile Number
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextFormField(
             // key: mobileValidationKey,
              controller: controller.mobileController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Mobile Number",
                hintText: "Enter Mobile Number",
                prefixIcon: const Icon(
                  Icons.phone_android,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),



          // Add Passenger button
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              8,
              16,
              32,
            ),
            child: Obx(
              () => OutlinedButton.icon(
                onPressed: controller.passengers.length >= 6 ? null : controller.addPassenger,
                icon: const Icon(Icons.add),
                label: Text(
                  controller.passengers.length >= 6 ? "Maximum 6 Passengers" : "Add Passenger",
                ),
              ),
            ),
          ),

          // Continue button
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              0,
              16,
              20,
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                // style: ElevatedButton.styleFrom(
                //   backgroundColor: Colors.blue,
                //   foregroundColor: Colors.white,
                //   elevation: 2,
                //   padding: const EdgeInsets.symmetric(
                //     vertical: 14,
                //     horizontal: 24,
                //   ),
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                // ),

                onPressed: () {

                  {

                    if (!controller.validatePassengers()) {
                      return;
                    }

                    final request = controller.createBookingRequest(
                      trainNumber: trainNumber,
                      from: from,
                      to: to,
                      date: date,
                      classCode: classCode,
                      mobile: mobile,
                    );


                        showAccountDialog();

                      //     BookingReviewScreen(
                      //   request: request,
                      // )


                  }
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  // String? validateMobile(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return 'Mobile number is required';
  //   }
  //
  //   final mobile = value.trim();
  //
  //   if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(mobile)) {
  //     return 'Enter a valid 10-digit mobile number';
  //   }
  //
  //   return null;
  // }

}


