import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final Widget? child; // Accepts any widget inside the container
  final VoidCallback? onTap;
  final double padding;

  const CustomContainer({
    Key? key,
    this.width = 200, // Default width
    this.height = 100, // Default height
    this.color = Colors.white, // Default color
    this.child, // Custom child widget
    this.onTap, // Tap action (optional)
    this.padding = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              spreadRadius: 1,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: child ??
            Center(
                child: Text("Default Text",
                    style: TextStyle(color: Colors.white, fontSize: 16))),
      ),
    );
  }
}
