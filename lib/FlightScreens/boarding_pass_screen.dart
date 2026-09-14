import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:makeyourtripapp/Controller/cab_search_controller.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BoardingPassScreen(),
  ));
}

class BoardingPassScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: ClipPath(
              clipper: TicketClipper(),
              child: Container(
                width: Get.width-20,
                padding: EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Center(
                    //   child: Container(
                    //     height: 50,
                    //     color: Colors.black,
                    //     width: double.infinity,
                    //     margin: EdgeInsets.only(bottom: 10),
                    //   ),
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Emirates", style: TextStyle(fontSize: 18 +2, fontWeight: FontWeight.bold)),
                        Text("Wed, Dec 27 2023", style: TextStyle(fontSize: 14+2)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("New Delhi", style: TextStyle(fontSize: 16+2, fontWeight: FontWeight.bold)),
                            Text("09:00", style: TextStyle(fontSize: 24+2, fontWeight: FontWeight.bold)),
                            Text("DEL", style: TextStyle(fontSize: 16+2)),
                          ],
                        ),
                        Icon(Icons.airplanemode_active, size: 40+5, color: Colors.blue),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text("Mumbai", style: TextStyle(fontSize: 16+2, fontWeight: FontWeight.bold)),
                            Text("16:30", style: TextStyle(fontSize: 24+2, fontWeight: FontWeight.bold)),
                            Text("BOM", style: TextStyle(fontSize: 16+2)),
                          ],
                        ),
                      ],
                    ),
                    Divider(height: 20, thickness: 1),
                    Text("Passenger Name", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Mr. Tarun Halder"),
                    SizedBox(height: 5),
                    Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("tarunahdler9@gmail.com"),
                    SizedBox(height: 5),
                    Text("Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("8700592711"),
                    SizedBox(height: 5),
                    Text("Class", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Economy"),
                    SizedBox(height: 5),
                    Text("Booking ID", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("BKG75642895"),
                    SizedBox(height: 5),
                    Text("Flight Number", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("6E202"),
                    SizedBox(height: 5),
                    Text("Gate", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("25"),
                    SizedBox(height: 5),
                    Text("Seat Number", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("B2"),
                    SizedBox(height: 10),
                    Center(
                      child: Text("www.goToTrip.", style: TextStyle(color: Colors.blue)),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Watermark Text
          Transform.rotate(
            angle: -0.7854, // 45 degrees in radians
            child: Text(
              "Ticket Preview",
              style: TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Colors.red.withOpacity(0.3), // Semi-transparent red
              ),
            ),
          )
        ],
      )


    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double radius = 20;

    path.moveTo(0, radius);
    path.quadraticBezierTo(0, 0, radius, 0);
    path.lineTo(size.width - radius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, radius);
    path.lineTo(size.width, size.height - radius);
    path.quadraticBezierTo(size.width, size.height, size.width - radius, size.height);
    path.lineTo(radius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - radius);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
