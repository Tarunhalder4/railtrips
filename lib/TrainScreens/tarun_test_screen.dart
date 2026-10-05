import 'package:flutter/material.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/train_api.dart';

class TrainTestScreen extends StatelessWidget {
  TrainTestScreen({super.key});

  final nameController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Padding(
      padding: const EdgeInsets.only(top: 200),
      child: Column(
        children: [


          ElevatedButton(onPressed: () =>
          {
            TrainApi.loginOrSignup("", "")
          }, child: Text("send otp")),

          SizedBox(height: 20,),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: 'Enter Otp',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () =>
          {
            TrainApi.verifyOtp("", nameController.text)
          }, child: Text("verifiy Otp")),

          SizedBox(height: 20,),
          ElevatedButton(onPressed: () =>
          {
            TrainApi.getCustomersBookings()
          }, child: Text("get Booking")),

          SizedBox(height: 20,),
          ElevatedButton(onPressed: () =>
          {
            TrainApi.customersPayments()
          }, child: Text("get payment"))

        ],
      ),
    ));
  }
}
