import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../Utils/comman_widget/comman_widget.dart';
import '../../Utils/shared_pref.dart';
import '../../web_flight_search_result.dart';

Widget searchButton() {
  return GestureDetector(
      onTap: () {
        Get.to(() => WebFlightSearchResult());
      },
      child: Container(
        width: 250, // Full width
        height: 60, // Button height
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.7),
                blurRadius: 5,
                spreadRadius: 2,
                offset: Offset(4, 4)),
          ],
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple], // Gradient colors
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text(
            "Search",
            style: TextStyle(
              decoration: TextDecoration.none, // Removes underline
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ));
}

Widget loginButton(BuildContext context) {
  return GestureDetector(
      onTap: () async {
        Map<String, dynamic>? userData = await SharedPref.getUserData();
        print(userData);
        showLoginDialog(context);
      },
      child: Container(
        width: 100, // Full width
        height: 40, // Button height
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 5.r,
                spreadRadius: 2.r,
                offset: Offset(4, 4)),
          ],
          gradient: LinearGradient(
            colors: [Color(0xFF1FA2FF), Color(0xFF12D8FA), Color(0xFFA6FFCB)],
            // Gradient colors
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text(
            textAlign: TextAlign.center,
            "Login & Resistor",
            style: TextStyle(
              decoration: TextDecoration.none, // Removes underline
              color: Colors.black.withOpacity(0.7),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ));
}