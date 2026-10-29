import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

import 'UtillsFunction/utills.dart';

class CommonButtonWidget {

  Future<DateTime> nonStaticPickDate(BuildContext context) async {
    DateTime nonStaticSelectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: nonStaticSelectedDate ?? DateTime.now(),
      firstDate: DateTime(2000), // Earliest date
      lastDate: DateTime(2100), // Latest date
    );
    if (picked != null && picked != nonStaticSelectedDate) {
      return nonStaticSelectedDate = picked;
    }else{
      return nonStaticSelectedDate;
    }
  }

  static button({ onTap, text, buttonColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: MaterialButton(
        onPressed: onTap,
        height: 50,
        minWidth: Get.width,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
        color: buttonColor,
        child: CommonTextWidget.PoppinsSemiBold(
          fontSize: 16.sp,
          text: text,
          color: white,
        ),
      ),
    );
  }

  static simpleButton({onTap, text, buttonColor}) {
    return MaterialButton(
      onPressed: onTap,
      height: 24,
      minWidth: Get.width / 12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      color: buttonColor,
      child: CommonTextWidget.PoppinsSemiBold(
        fontSize: 12,
        text: text,
        color: white,
      ),
    );
  }

  static Rx<DateTime> selectedDate = DateTime.now().add(Duration(days: 2)).obs;
  static Rx<DateTime> returnDate = DateTime.now().add(Duration(days: 4)).obs;

  // static Future<void> pickDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: selectedDate.value ?? DateTime.now(),
  //     firstDate: DateTime(2000), // Earliest date
  //     lastDate: DateTime(2100), // Latest date
  //   );
  //   if (picked != null && picked != selectedDate) {
  //     selectedDate.value = picked;
  //   }
  // }

  static Rx<DateTime> selectedDatePast = DateTime(1900, 1, 1).obs;
  static Future<void> pickDatePast(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900, 1, 1), // Past dates allowed
      lastDate: DateTime.now(),        // Future dates not allowed
    );

    if (pickedDate != null) {
      selectedDatePast.value = pickedDate;
    }
  }

  static Future<void> pickDate(BuildContext context) async {
    final DateTime today = DateUtils.dateOnly(DateTime.now());

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: !selectedDate.value.isBefore(today)
          ? selectedDate.value
          : today,
      firstDate: today, // Past dates disabled
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }


  // static Future<void> returnPickDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: returnDate.value ?? DateTime.now(),
  //     firstDate: DateTime(2000), // Earliest date
  //     lastDate: DateTime(2100), // Latest date
  //   );
  //   if (picked != null && picked != selectedDate) {
  //     returnDate.value = picked;
  //   }
  // }


}
