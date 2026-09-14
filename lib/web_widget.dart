import 'package:flutter/material.dart';

Widget TextWidget(String data,
    {double fontSize = 12.0, bool bold = false, Color color = Colors.grey}) {
  return Text(
      textAlign: TextAlign.center,
      data,
      style: TextStyle(
          decoration: TextDecoration.none,
          fontSize: fontSize,
          color: color,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal));
}
