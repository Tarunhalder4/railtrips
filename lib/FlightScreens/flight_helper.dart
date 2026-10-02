import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:makeyourtripapp/Model/ResponseModel/response_model.dart';
import '../Screens/Utills/UtillsFunction/utills.dart';

List<ResultModel>? filter(List<ResultModel>? resultModels,
    {bool? isNonStop = false,
    bool? isRefundable = false,
    String? airlineCode = "",
    bool? lateDepartures = false,
    bool? morningDepartures = false,
    bool? afternoonDepartures = false,
    bool? earlyMorningDepartures = false}) {
  if (resultModels == null) {
    return null;
  } else if (isRefundable != null &&
      isNonStop != null &&
      ((lateDepartures != null) ||
          (afternoonDepartures != null) ||
          (morningDepartures != null) ||
          (earlyMorningDepartures != null))) {
    return resultModels.where((result) {
      bool nonStop = result.segments.length == 1;
      final dateAndTime = result.segments[0].origin.depTime ?? "";
      var dateAndTimeList = getDataTimeSeparated(dateAndTime);
      var depHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      var depHour = int.parse(depHourString);

      if (((result.isRefundable == isRefundable && nonStop) &&
          ((lateDepartures == true && (depHour >= 18 && depHour < 24)) ||
              (afternoonDepartures == true &&
                  (depHour >= 12 && depHour < 18)) ||
              (morningDepartures == true && (depHour >= 6 && depHour < 12)) ||
              (earlyMorningDepartures == true &&
                  (depHour >= 0 && depHour < 6))))) {
        return true;
      }

      return false;
    }).toList();
  } else if (isRefundable != null &&
      ((lateDepartures != null) ||
          (afternoonDepartures != null) ||
          (morningDepartures != null) ||
          (earlyMorningDepartures != null))) {
    return resultModels.where((result) {
      //bool nonStop = result.segments.length == 1;
      final dateAndTime = result.segments[0].origin.depTime ?? "";
      var dateAndTimeList = getDataTimeSeparated(dateAndTime);
      var depHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      var depHour = int.parse(depHourString);

      //(airlineCode != "" && result.segments[0].airline.airlineName == airlineCode) ||
      //Airline filter
      if (((result.isRefundable == isRefundable) &&
          ((lateDepartures == true && (depHour >= 18 && depHour < 24)) ||
              (afternoonDepartures == true &&
                  (depHour >= 12 && depHour < 18)) ||
              (morningDepartures == true && (depHour >= 6 && depHour < 12)) ||
              (earlyMorningDepartures == true &&
                  (depHour >= 0 && depHour < 6))))) {
        return true;
      }

      return false;
    }).toList();
  } else if (isNonStop != null &&
      ((lateDepartures != null) ||
          (afternoonDepartures != null) ||
          (morningDepartures != null) ||
          (earlyMorningDepartures != null))) {
    return resultModels.where((result) {
      bool nonStop = result.segments.length == 1;
      final dateAndTime = result.segments[0].origin.depTime ?? "";
      var dateAndTimeList = getDataTimeSeparated(dateAndTime);
      var depHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      var depHour = int.parse(depHourString);

      //(airlineCode != "" && result.segments[0].airline.airlineName == airlineCode) ||

      // print("tarun ${result.segments[0].airline.airlineName}");
      //Airline filter
      if (((nonStop) &&
          ((lateDepartures == true && (depHour >= 18 && depHour < 24)) ||
              (afternoonDepartures == true &&
                  (depHour >= 12 && depHour < 18)) ||
              (morningDepartures == true && (depHour >= 6 && depHour < 12)) ||
              (earlyMorningDepartures == true &&
                  (depHour >= 0 && depHour < 6))))) {
        return true;
      }

      return false;
    }).toList();
  } else if ((lateDepartures != null) ||
      (afternoonDepartures != null) ||
      (morningDepartures != null) ||
      (earlyMorningDepartures != null)) {
    var data =  resultModels.where((result) {
      final dateAndTime = result.segments[0].origin.depTime ?? "";
      var dateAndTimeList = getDataTimeSeparated(dateAndTime);
      var depHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      var depHour = int.parse(depHourString);

      //(airlineCode != "" && result.segments[0].airline.airlineName == airlineCode) ||

      // print("tarun ${result.segments[0].airline.airlineName}");
      //Airline filter
      if ((lateDepartures == true && (depHour >= 18 && depHour < 24)) ||
          (afternoonDepartures == true && (depHour >= 12 && depHour < 18)) ||
          (morningDepartures == true && (depHour >= 6 && depHour < 12)) ||
          (earlyMorningDepartures == true && (depHour >= 0 && depHour < 6))) {
        // print("tarun 5");
        return true;
      }

      return false;
    }).toList();
    return data;
  } else if ((isRefundable != null && isNonStop != null)) {
    return resultModels.where((result) {
      bool nonStop = result.segments.length == 1;
      if (result.isRefundable == isRefundable && nonStop) {
        return true;
      }

      return false;
    }).toList();
  } else if (isRefundable != null) {
    return resultModels.where((result) {
      if (result.isRefundable == isRefundable) {
        // print("tarun 5");
        return true;
      }

      return false;
    }).toList();
  } else if (isNonStop != null) {
    return resultModels.where((result) {
      bool nonStop = result.segments.length == 1;
      if (nonStop) {
        // print("tarun 5");
        return true;
      }

      return false;
    }).toList();
  }

  return null;
}

String getFlightDirectOrNot(ResultModel resultModel) {
  resultModel.segments;
  if (resultModel.segments.length > 1) {
    return "${resultModel.segments.length - 1} stop";
  } else {
    return "Non stop";
  }
}

SegmentModel getDestination(ResultModel resultModel) {
  SegmentModel segmentModel =
      resultModel.segments[resultModel.segments.length - 1];
  return segmentModel;
}

// int getDuration(ResultModel resultModel){
//   int totalDuration = 0;
//   for(var segment in resultModel.segments){
//     totalDuration = totalDuration + segment.duration + segment.groundTime;
//   }
//   print("tarun ${totalDuration/60}");
//   return totalDuration;
// }

int getDurationInMinutes(String startTime, String endTime) {
  // Parse the ISO 8601 time strings into DateTime objects
  DateTime start = DateTime.parse(startTime);
  DateTime end = DateTime.parse(endTime);

  // Calculate the difference between the two DateTime objects
  Duration difference = end.difference(start);
  // Return the difference in minutes
  return difference.inMinutes;
}

List<ResultModel>? shortByTime(List<ResultModel>? list) {
  list?.sort((a, b) {
    List<String>? dateAndTimeA =
        getDataTimeSeparated(a.segments[0].origin.depTime ?? "");
    List<String>? dateAndTimeB =
        getDataTimeSeparated(b.segments[0].origin.depTime ?? "");
    int minutesA = convertToMinutes(dateAndTimeA?[1] ?? "");
    int minutesB = convertToMinutes(dateAndTimeB?[1] ?? "");
    return minutesA.compareTo(minutesB);
  });
  return list;
}

List<ResultModel>? shortByPublishedFare(List<ResultModel>? list) {
  list?.sort((a, b) {
    double fareA = a.fare.publishedFare;
    double fareB = b.fare.publishedFare;
    return fareA.compareTo(fareB);
  });
  return list;
}

int convertToMinutes(String time) {
  // Splitting the time string into hours and minutes
  List<String> parts = time.split(':');
  int hours = int.parse(parts[0]);
  int minutes = int.parse(parts[1]);
  return hours * 60 + minutes;
}

dynamic getFilterValue(List<FilterModel> list, String filterTitle) {
  for (var item in list) {
    if (item.tag == filterTitle) {
      return item.value;
    }
  }
  return null;
}

dynamic getFilterValue1(List<FilterModelWeb> list, String filterTitle) {
  for (var item in list) {
    if (item.tag == filterTitle) {
      print("${item.value}");
      return item.value;
    }
  }
  return null;
}

List<List<ResultModel>> groupingFlight(List<ResultModel> flightList) {
  Map<String, List<ResultModel>> flightMap = {};
  for (var flight in flightList) {
    String flightNumber = flight.segments[0].airline.flightNumber ?? "";
    if (!flightMap.containsKey(flightNumber)) {
      flightMap[flightNumber] = [];
    }
    flightMap[flightNumber]?.add(flight);
  }
  List<List<ResultModel>> groupedFlights = flightMap.values.toList();
  return groupedFlights;
}

List<List<ResultModel>> groupingSubFlight(List<ResultModel> flightList) {
  Map<String, List<ResultModel>> flightMap = {};
  for (var flight in flightList) {
    if (flight.segments.length > 1) {
      String flightNumber = flight.segments[1].airline.flightNumber ?? "";
      if (!flightMap.containsKey(flightNumber)) {
        flightMap[flightNumber] = [];
      }
      flightMap[flightNumber]?.add(flight);
    }
  }
  List<List<ResultModel>> groupedFlights = flightMap.values.toList();
  return groupedFlights;
}

class FilterVariables {
  static String nonStop = "Non Stop";
  static String oneStop = "One Stop";
  static String refundableFares = "Refundable Fares";
  static String lateDepartures = "Late Departures";
  static String morningDepartures = "Morning Departures";
  static String afternoonDepartures = "Afternoon Departures";
  static String earlyMorningDepartures = "Early Morning Departures";

  static String indigo = "Indigo";
  static String airIndia = "Air India";
  static String airIndiaExpress = "Air India Express";
  static String akasaAir = "Akasa Air";
  static String allianceAir = "Alliance Air";
  static String spiceJet = "SpiceJet";
}

class FilterModel {
  String tag = "";
  RxBool isSelected = false.obs;
  dynamic value;

  FilterModel({required this.tag, required this.isSelected, this.value});
}

class FilterModelWeb {
  String tag = "";
  dynamic value;

  FilterModelWeb({required this.tag, required this.value});
}
