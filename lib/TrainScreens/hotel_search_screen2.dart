import 'package:flutter/material.dart';
import '../Constants/colors.dart';
import '../FlightScreens/flight_search_screen2.dart';

class TrainSearchScreen extends StatelessWidget {
  const TrainSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              InkWell(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: const Text("Coming Soon"),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      )),
                  child: InfoRowCard(
                    title1: "From",
                    title2: "Delhi",
                    leftIcon: Icons.pin_drop_outlined,
                  )),
              InkWell(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: const Text("Coming Soon"),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      )),
                  child: InfoRowCard(
                    title1: "To",
                    leftIcon: Icons.pin_drop_outlined,
                    title2: "Mumbai",
                  )),
              InkWell(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: const Text("Coming Soon"),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      )),
                  child: InfoRowCard(title1: "DATE", title2: "25/10/2026", title3: "SUNDAY", leftIcon: Icons.calendar_month)),
              SizedBox(height: 40),
              GradientButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: const Text("Coming Soon"),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                )),
                text: "SEARCH",
              ),
            ],
          ),
        ));
  }
}
