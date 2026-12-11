import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';

bool emailValidation(String email, RxString emailError) {
  if (email.isEmpty) {
    emailError.value = "Email is required.";
    return false;
  }

  // Validate email format
  if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(email)) {
    emailError.value = "Please enter a valid email address.";
    return false;
  }

  return true;
}

bool emailValidationWithOptional(String email, RxString emailError) {
  if (email.isEmpty) {
    return true;
  } else {
    // Validate email format
    if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(email)) {
      emailError.value = "Please enter a valid email address.";
      return false;
    }
  }
  return true;
}

bool mobileValidation(String mobileNumber, RxString mobileNumberError) {
  if (mobileNumber.isEmpty) {
    mobileNumberError.value = "Mobile number is required.";
    return false;
  }

  // if (mobileNumber.length != 10) {
  //   mobileNumberError.value = "Invalid Mobile number";
  //   return false;
  // }

  // Validate mobile number format (10-digit numbers, optional country code)
  if (!RegExp(r"^[0-9]{10}$").hasMatch(mobileNumber)) {
    mobileNumberError.value = "Please enter a valid 10-digit mobile number.";
    return false;
  }

  return true;
}

bool mobileValidationWithOptional(String mobileNumber, RxString mobileNumberError) {
  if (mobileNumber.isEmpty) {
    return true;
  }

  // Validate mobile number format (10-digit numbers, optional country code)
  if (!RegExp(r"^[0-9]{10}$").hasMatch(mobileNumber)) {
    mobileNumberError.value = "Please enter a valid 10-digit mobile number.";
    return false;
  }

  return true;
}

Future<File?> pickImage() async {
  final ImagePicker picker = ImagePicker();
  final XFile? image = await picker.pickImage(source: ImageSource.gallery);

  if (image != null) {
    return File(image.path); // Convert XFile to File
  }
  return null;
}

final String upiUri = 'upi://pay?pa=yespay.acfsATA089047@yesbankltd&pn=Ashwanikumar&am=10.00&cu=INR&tr=DGFN87c1d07';

Future<void> launchUPI() async {
  final uri = Uri.parse(upiUri);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication); // Use external app
  } else {
    throw 'Could not launch UPI app';
  }
}

String convertToDateOnly(String inputDateTime) {
  final dateTime = DateTime.parse(inputDateTime);
  final formattedDate = "${dateTime.year.toString().padLeft(4, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
  return formattedDate;
}

Future<void> openUrl(String url1) async {
  final Uri url = Uri.parse(url1);

  if (await canLaunchUrl(url)) {
    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }
}

String intChangeInWeekday(int weekday) {
  print("tarun $weekday");
  const days = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  return days[weekday - 1];
}

String monthShort(int month) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return months[month - 1];
}

String formatDate(DateTime d) {
  return "${d.day} ${monthShort(d.month)} '${d.year % 100}, ${intChangeInWeekday(d.weekday)}";
}

void showSToast(String massage) {
  Fluttertoast.showToast(
    msg: massage,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.TOP,
    backgroundColor: Colors.green,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

void showEToast(String massage) {
  Fluttertoast.showToast(
    msg: massage,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.TOP,
    backgroundColor: Colors.red,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

void showESnack(String title, String massage) {
  Get.snackbar(
    title,
    massage,
    backgroundColor: Colors.red,
    colorText: Colors.white,
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.all(16),
  );
}

void showSSnack(String title, String massage) {
  Get.snackbar(
    title,
    massage,
    backgroundColor: Colors.green,
    colorText: Colors.white,
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.all(16),
  );
}

bool isValidCompanyEmail(String email) {
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  return emailRegex.hasMatch(email.trim());
}

bool isValidContactNumber(String number) {
  final phoneRegex = RegExp(r'^[6-9][0-9]{9}$');
  return phoneRegex.hasMatch(number);
}

Future<void> launchPrivacyPolicy(String urls) async {
  final Uri url = Uri.parse(urls);
  if (!await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  )) {
    throw Exception('Could not launch Privacy Policy');
  }
}

Future<void> shareApp() async {
  await SharePlus.instance.share(
    ShareParams(
      text: '''
Check out this amazing app!

Download now:
https://play.google.com/store/apps/details?id=com.railtips.travelapp
''',
      subject: 'Download Our App',
    ),
  );
}
