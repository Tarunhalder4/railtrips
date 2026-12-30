import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:makeyourtripapp/core/network/train_api.dart';
import 'package:makeyourtripapp/core/network/user_account_api.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import 'package:makeyourtripapp/core/utils/utilsModels/location_details.dart';
import '../../features/hotels/data/combined_hotel_data.dart';
import '../constants/url.dart';
import '../../features/flights/presentation/screens/traveller_selection_page.dart';
import 'function.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

Future<bool> isConnected() async {
  var connectivityResult = await Connectivity().checkConnectivity();
  return connectivityResult != ConnectivityResult.none;
}

Future<Map<String, dynamic>> readJsonFromAssets() async {
  String jsonString = await rootBundle.loadString('assets/json/data.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonFromRoundedTripAssets() async {
  String jsonString = await rootBundle
      .loadString('assets/json/rounded_city_search_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonPnrDetailsFromAssets() async {
  String jsonString =
      await rootBundle.loadString('assets/json/pnr_details_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonQuoteFromAssets() async {
  String jsonString =
      await rootBundle.loadString('assets/json/fare_quote_response1.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonSsrFromAssets() async {
  String jsonString =
      await rootBundle.loadString('assets/json/ssr_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonHotelBookingDetailFromAssets() async {
  String jsonString =
      await rootBundle.loadString('assets/json/hotel_booking_details.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readSeatLayoutUpperLowerJsonFromAssets() async {
  String jsonString =
      await rootBundle.loadString('assets/json/bus_seat_layout1.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

//// mumbai hotel list response
Future<Map<String, dynamic>> readJsonFromNewHotelList() async {
  String jsonString =
      await rootBundle.loadString('assets/json/new_hotel_list_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

///// mumbai search response
Future<Map<String, dynamic>> readJsonFromNewHotelSearch() async {
  String jsonString =
      await rootBundle.loadString('assets/json/new_hotel_search_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

///// mumbai detail search response
Future<Map<String, dynamic>> readJsonFromNewHotelDetail() async {
  String jsonString =
      await rootBundle.loadString('assets/json/new_hotel_detail_response.json');
  Map<String, dynamic> jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonFromAssetsSeats() async {
  String jsonString = await rootBundle.loadString('assets/json/seats.json');
  dynamic jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonFromAssetsBookingReport() async {
  String jsonString =
      await rootBundle.loadString('assets/json/booking_report.json');
  dynamic jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonFromAssetsBookingDetail() async {
  String jsonString =
      await rootBundle.loadString('assets/json/booking_detail.json');
  dynamic jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<Map<String, dynamic>> readJsonFromAssetsCancellationCharges() async {
  String jsonString = await rootBundle
      .loadString('assets/json/CancellationReissueCharges.json');
  dynamic jsonData = jsonDecode(jsonString);
  return jsonData;
}

Future<void> checkAndSaveFlightToken() async {
  var currentTime = DateTime.now().millisecondsSinceEpoch;
  var time = await SharedPref.getDataInt(SharedPref.FLIGHT_TOKEN_TIME);
  var duration = (currentTime - (time ?? 0));

  if (Url.user_account_token_expiry_duration < duration) {
    var token = await UserAccountApi.getGetToken();
    SharedPref.saveAgentId(token?.agentId ?? "");
    SharedPref.saveDataInString(SharedPref.FLIGHT_TOKEN, token?.token ?? "");
    SharedPref.saveDataInt(SharedPref.FLIGHT_TOKEN_TIME, currentTime);
  }
}

Future<void> checkAndSaveTrainToken() async {
  var currentTime = DateTime.now().millisecondsSinceEpoch;
  var time = await SharedPref.getDataInt(SharedPref.TRAIN_TOKEN_TIME);
  var duration = (currentTime - (time ?? 0));

  if (Url.user_account_token_expiry_duration < duration) {
    var token = await TrainApi.getGetToken();
    SharedPref.saveAgentId(token?.agentId ?? "");
    SharedPref.saveDataInString(SharedPref.TRAIN_TOKEN, token?.token ?? "");
    SharedPref.saveDataInt(SharedPref.TRAIN_TOKEN_TIME, currentTime);
  }
}

String formatTime(String time) {
  return time.substring(0, 5); // Get the first 5 characters (HH:mm)
}

String formatDuration(int minutes) {
  int hours = minutes ~/ 60; // Integer division to get the hours
  int remainingMinutes = minutes % 60; // Remainder gives us the minutes

  // Return the formatted string
  return "${hours}h ${remainingMinutes}m";
}

List<String> getList() {
  List<String> files = [
    "6E.gif",
    "9H.gif",
    "9W.gif",
    "aa.png",
    "AA1.gif",
    "AA2.png",
    "AF.gif",
    "AI.gif",
    "AK.gif",
    "AY.jpg",
    "AZ.gif",
    "B3.jpg",
    "BA.gif",
    "CO.gif",
    "CX.gif",
    "CZ.jpg",
    "D7.gif",
    "DL.gif",
    "DN.gif",
    "EK.gif",
    "ET.gif",
    "EY.gif",
    "FD.gif",
    "FR.jpg",
    "FZ.gif",
    "G8.gif",
    "G9.gif",
    "GF.gif",
    "I5.png",
    "I7.gif",
    "IC.gif",
    "IT.gif",
    "IX.JPG",
    "JL.png",
    "KL.gif",
    "KU.gif",
    "LB.gif",
    "LB.jpg",
    "LH.gif",
    "LX.gif",
    "MH.gif",
    "multi.gif",
    "NH.png",
    "nologo.gif",
    "Nologo.jpg",
    "OS.gif",
    "PG.jpg",
    "PR.png",
    "QF.gif",
    "QP.png",
    "QZ.gif",
    "RA.gif",
    "S2.gif",
    "s2.jpg",
    "SG.gif",
    "SN.jpg",
    "SQ.gif",
    "SU.gif",
    "SV.gif",
    "TG.gif",
    "TK.gif",
    "U2.jpg",
    "UA.gif",
    "UK.png",
    "UL.gif",
    "VS.gif",
    "wordspan.gif",
    "Z5.png",
    "ZS.jpg"
  ];

  return files;
}

String? findMatchingFile(String code, List<String> files) {
  // Iterate through the list of files
  for (var file in files) {
    // Check if the file name starts with the provided code
    if (file.startsWith(code)) {
      return file; // Return the matched file
    }
  }
  return null; // Return null if no match is found
}

List<String>? getDataTimeSeparated(String dateTime) {
  if (dateTime.isNotEmpty) {
    List<String> depParts = dateTime.split('T');
    depParts[1] = formatTime(depParts[1]);
    return depParts;
  }
  return null;
}

String formatDate(String inputDate) {
  try {
    inputDate = inputDate.trim();
    DateTime date = DateTime.parse(inputDate);
    // Format: 19 Oct, Sat
    return DateFormat("d MMM, EEE").format(date);
  } catch (e) {
    return "Invalid date";
  }
}

String formatDate1(DateTime d) {
  return "${d.day} ${monthShort(d.month)} '${d.year % 100}, ${intChangeInWeekday(d.weekday)}";
}

/////////////change this time  "9999-12-30T23:55:00" to  10-Jan-2025 11:25 AM
String formatDateTime(String dateTimeStr) {
  try {
    final inputFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
    final outputFormat = DateFormat("dd-MMM-yyyy hh:mm a");
    final dateTime = inputFormat.parse(dateTimeStr);
    return outputFormat.format(dateTime);
  } catch (e) {
    return "Invalid date";
  }
}

const String days = "MTWTFSS";

String getSelectedDays(String value) {
  return List.generate(
    value.length,
    (index) => value[index] == '1' ? days[index] : '',
  ).where((e) => e.isNotEmpty).join();
}

/////////////format new date format "5/27/2025 12:16:05 PM" to "27-May-2025 12:16 PM"
String formatNewDateTime(String dateTimeStr) {
  try {
    // Handle the new format: "5/27/2025 12:16:05 PM"
    final inputFormat = DateFormat("M/d/yyyy hh:mm:ss a");
    final outputFormat = DateFormat("dd-MMM-yyyy hh:mm a");
    final dateTime = inputFormat.parse(dateTimeStr);
    return outputFormat.format(dateTime);
  } catch (e) {
    try {
      // Fallback: try to parse as "6/5/2025 8:20:00 PM"
      final inputFormat = DateFormat("M/d/yyyy hh:mm:ss a");
      final outputFormat = DateFormat("dd-MMM-yyyy hh:mm a");
      final dateTime = inputFormat.parse(dateTimeStr);
      return outputFormat.format(dateTime);
    } catch (e2) {
      try {
        // Another fallback: try "2025-06-05" format
        final inputFormat = DateFormat("yyyy-MM-dd");
        final outputFormat = DateFormat("dd-MMM-yyyy");
        final dateTime = inputFormat.parse(dateTimeStr);
        return outputFormat.format(dateTime);
      } catch (e3) {
        return "Invalid date";
      }
    }
  }
}

String formatDateWithMonthName(String dateString) {
  try {
    // Try to parse the date string
    DateTime? date;

    // Handle different date formats
    if (dateString.contains('T')) {
      // ISO format: "2025-08-27T10:30:00"
      date = DateTime.tryParse(dateString);
    } else if (dateString.contains('-')) {
      // Date format: "2025-08-27"
      date = DateTime.tryParse(dateString);
    } else if (dateString.contains('/')) {
      // Date format: "27/08/2025"
      List<String> parts = dateString.split('/');
      if (parts.length == 3) {
        int day = int.tryParse(parts[0]) ?? 1;
        int month = int.tryParse(parts[1]) ?? 1;
        int year = int.tryParse(parts[2]) ?? 2025;
        date = DateTime(year, month, day);
      }
    }

    if (date != null) {
      // Format as "27/Aug/2025"
      List<String> months = [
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
        'Dec'
      ];

      String day = date.day.toString().padLeft(2, '0');
      String month = months[date.month - 1];
      String year = date.year.toString();

      return '$day/$month/$year';
    }

    return dateString; // Return original if parsing fails
  } catch (e) {
    return dateString; // Return original if any error occurs
  }
}

String formatFullDate(String dateString) {
  try {
    final dateTime = DateTime.parse(dateString);
    return DateFormat('EEEE, MMMM dd, yyyy')
        .format(dateTime); // Tuesday, February 04, 2025
  } catch (e) {
    return dateString;
  }
}

String formatChangeHrsAndMin(int minutes) {
  final h = minutes ~/ 60; // integer division
  final m = minutes % 60; // remainder
  if (h == 0) return "${m}m";
  if (m == 0) return "${h}h";
  return "${h}h ${m}m";
}

List<String>? getHoursAndMinSeparated(String time) {
  if (time.isNotEmpty) {
    List<String> depParts = time.split(':');
    //depParts[1] = formatTime(depParts[1]);
    return depParts;
  }
  return null;
}

int getCabinClassCode(String cabinClass) {
  if (TravellerAndCabinClass.FIRST_CLASS == cabinClass) {
    return 6;
  } else if (TravellerAndCabinClass.PREMIUM_ECONOMY == cabinClass) {
    return 3;
  } else if (TravellerAndCabinClass.BUSINESS_CLASS == cabinClass) {
    return 4;
  } else {
    return 1;
  }
}

double screenWidth(BuildContext context) {
  // return MediaQuery.of(context).size.width;
  return Get.width;
}

double screenHeight(BuildContext context) {
  //  return MediaQuery.of(context).size.height;
  return Get.height;
}

Future<void> shareApp() async {
  await SharePlus.instance.share(
    ShareParams(
      text: '''
Check out this amazing app!

Download now:
https://play.google.com/store/apps/details?id=com.tripelco.app
''',
      subject: 'Download Our App',
    ),
  );
}

Future<void> openGoogleMaps(
  double latitude,
  double longitude,
) async {
  final Uri googleMapsUrl = Uri.parse(
    "google.navigation:q=$latitude,$longitude&mode=d",
  );

  final Uri webUrl = Uri.parse(
    "https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude&travelmode=driving",
  );

  if (await canLaunchUrl(googleMapsUrl)) {
    await launchUrl(googleMapsUrl);
  } else {
    await launchUrl(
      webUrl,
      mode: LaunchMode.externalApplication,
    );
  }
}

List<double>? getCoordinates(String location) {
  try {
    final parts = location.split('|');

    if (parts.length != 2) return null;

    final latitude = double.parse(parts[0].trim());
    final longitude = double.parse(parts[1].trim());

    return [latitude, longitude];
  } catch (e) {
    return null;
  }
}

Future<Position> getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Check location service
  serviceEnabled = await Geolocator.isLocationServiceEnabled();

  if (!serviceEnabled) {
    throw Exception('Please enable location services');
  }

  // Check permission
  permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception('Location permission permanently denied');
  }

  // Get current location
  return await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
    ),
  );
}

// List<CombinedHotelData> sortHotelsByDistance(
//     List<CombinedHotelData> hotels,
//     Position currentPosition,
//     ) {
//   for (var item in hotels) {
//     final hotel = item.hotelDetails;
//
//     if (hotel?.map == null) {
//       continue;
//     }
//
//     final location = getCoordinates(hotel!.map!);
//
//     if (location == null || location.length < 2) {
//       continue;
//     }
//
//     final latitude = location[0];
//     final longitude = location[1];
//
//     if (latitude < -90 ||
//         latitude > 90 ||
//         longitude < -180 ||
//         longitude > 180) {
//       continue;
//     }
//
//     final distanceInMeters = Geolocator.distanceBetween(
//       currentPosition.latitude,
//       currentPosition.longitude,
//       latitude,
//       longitude,
//     );
//
//     item.distanceKm = distanceInMeters / 1000;
//   }
//
//   hotels.sort((a, b) {
//     final distanceA = a.distanceKm;
//     final distanceB = b.distanceKm;
//
//     if (distanceA == null) return 1;
//     if (distanceB == null) return -1;
//
//     return distanceA.compareTo(distanceB);
//   });
//
//   return hotels;
// }


void sortHotelsByDistance(
    List<CombinedHotelData> hotels,
    Position currentPosition,
    ) {
  for (var item in hotels) {
    final hotel = item.hotelDetails;

    if (hotel?.map == null) continue;

    final location = getCoordinates(hotel!.map!);

    if (location == null || location.length < 2) continue;

    final latitude = location[0];
    final longitude = location[1];

    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      continue;
    }

    final distanceInMeters = Geolocator.distanceBetween(
      currentPosition.latitude,
      currentPosition.longitude,
      latitude,
      longitude,
    );

    item.distanceKm = distanceInMeters / 1000;
  }

  hotels.sort((a, b) {
    final distanceA = a.distanceKm;
    final distanceB = b.distanceKm;

    if (distanceA == null) return 1;
    if (distanceB == null) return -1;

    return distanceA.compareTo(distanceB);
  });
}

Future<LocationDetails?> getCityFromPosition(
    Position position) async {
  try {
    List<Placemark> placemarks =
    await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isNotEmpty) {
      Placemark place = placemarks.first;

      return LocationDetails(
        city: place.locality,
        state: place.administrativeArea,
        country: place.country,
        pinCode: place.postalCode,
      );
    }

    return null;
  } catch (e) {
    print("Location Error: $e");
    return null;
  }
}