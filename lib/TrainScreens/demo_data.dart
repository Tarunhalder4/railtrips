import '../Model/TrainModel/train_search_response.dart';

class DemoData {
  // static final List<TrainData> trains = [
  //   TrainData(
  //     number: "13052",
  //     name: "Netaji Express",
  //     departure: "16:30",
  //     departureStation: "NDLS",
  //     arrival: "08:15",
  //     arrivalStation: "HWH",
  //     duration: "15h 45m",
  //     rating: "4.5",
  //     classes: [
  //       TrainClass(seatClass: "SL", type: "Tatkal", price: "₹840", waiting: "WL 78", chance: "38% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "General", price: "₹1,450", waiting: "RAC 12", chance: "72% Chance", delay: "1 day ago"),
  //       TrainClass(seatClass: "2A", type: "Tatkal", price: "₹2,150", waiting: "WL 18", chance: "85% Chance", delay: "5 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "14 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 day ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 day ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "12302",
  //     name: "Kolkata Rajdhani",
  //     departure: "17:00",
  //     departureStation: "NDLS",
  //     arrival: "10:00",
  //     arrivalStation: "HWH",
  //     duration: "17h 00m",
  //     rating: "4.7",
  //     classes: [
  //       TrainClass(seatClass: "3A", type: "General", price: "₹1,850", waiting: "AVL 24", chance: "Confirmed", delay: "1 min ago"),
  //       TrainClass(seatClass: "2A", type: "Tatkal", price: "₹2,750", waiting: "RAC 04", chance: "92% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 min ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "12260",
  //     name: "Sealdah Duronto",
  //     departure: "19:40",
  //     departureStation: "NDLS",
  //     arrival: "11:50",
  //     arrivalStation: "SDAH",
  //     duration: "16h 10m",
  //     rating: "4.4",
  //     classes: [
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 day ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 min ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 sec ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "13052",
  //     name: "Netaji Express",
  //     departure: "16:30",
  //     departureStation: "NDLS",
  //     arrival: "08:15",
  //     arrivalStation: "HWH",
  //     duration: "15h 45m",
  //     rating: "4.5",
  //     classes: [
  //       TrainClass(seatClass: "SL", type: "Tatkal", price: "₹840", waiting: "WL 78", chance: "38% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "General", price: "₹1,450", waiting: "RAC 12", chance: "72% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "2A", type: "Tatkal", price: "₹2,150", waiting: "WL 18", chance: "85% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "12302",
  //     name: "Kolkata Rajdhani",
  //     departure: "17:00",
  //     departureStation: "NDLS",
  //     arrival: "10:00",
  //     arrivalStation: "HWH",
  //     duration: "17h 00m",
  //     rating: "4.7",
  //     classes: [
  //       TrainClass(seatClass: "3A", type: "General", price: "₹1,850", waiting: "AVL 24", chance: "Confirmed", delay: "1 hour ago"),
  //       TrainClass(seatClass: "2A", type: "Tatkal", price: "₹2,750", waiting: "RAC 04", chance: "92% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "12260",
  //     name: "Sealdah Duronto",
  //     departure: "19:40",
  //     departureStation: "NDLS",
  //     arrival: "11:50",
  //     arrivalStation: "SDAH",
  //     duration: "16h 10m",
  //     rating: "4.4",
  //     classes: [
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 day ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  //   TrainData(
  //     number: "13052",
  //     name: "Netaji Express",
  //     departure: "16:30",
  //     departureStation: "NDLS",
  //     arrival: "08:15",
  //     arrivalStation: "HWH",
  //     duration: "15h 45m",
  //     rating: "4.5",
  //     classes: [
  //       TrainClass(seatClass: "SL", type: "Tatkal", price: "₹840", waiting: "WL 78", chance: "38% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "General", price: "₹1,450", waiting: "RAC 12", chance: "72% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "2A", type: "Tatkal", price: "₹2,150", waiting: "WL 18", chance: "85% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "SL", type: "General", price: "₹780", waiting: "WL 32", chance: "64% Chance", delay: "1 hour ago"),
  //       TrainClass(seatClass: "3A", type: "Tatkal", price: "₹1,620", waiting: "WL 08", chance: "89% Chance", delay: "1 hour ago"),
  //     ],
  //   ),
  // ];

  // static final List<String> dates = [
  //   "Tue, 01",
  //   "Wed, 02",
  //   "Thu, 03",
  //   "Fri, 04",
  //   "Sat, 05",
  //   "Sun, 06",
  //   "Mon, 07",
  //   "Tue, 08",
  //   "Wed, 09",
  //   "Thu, 10",
  //   "Fri, 11",
  //   "Sat, 12",
  //   "Sun, 13",
  //   "Mon, 14",
  //   "Tue, 15",
  //   "Wed, 16",
  //   "Thu, 17",
  //   "Fri, 18",
  //   "Sat, 19",
  //   "Sun, 20",
  //   "Mon, 21",
  //   "Tue, 22",
  //   "Wed, 23",
  //   "Thu, 24",
  //   "Fri, 25",
  //   "Sat, 26",
  //   "Sun, 27",
  //   "Mon, 28",
  //   "Tue, 29",
  //   "Wed, 30",
  // ];


  static final List<DateTime> dates = List.generate(
    30,
        (index) => DateTime.now().add(Duration(days: index + 1)),
  );


  static String formatDay(DateTime date) {
    const weekdays = [
      "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"
    ];

    final day = weekdays[date.weekday - 1];
    final dayNumber = date.day.toString().padLeft(2, '0');

    return "$day, $dayNumber";
  }


  static List<String> months = [
    "Jan", "Feb", "Mar", "Apr",
    "May", "Jun", "Jul", "Aug",
    "Sep", "Oct", "Nov", "Dec",
  ];


}


// class DateItem {
//   final String dayFormat;
//   final String dateFormat;
//
//   DateItem({
//     required this.dayFormat,
//     required this.dateFormat,
//   });
// }

class TrainData {
  final String originCode;
  final String destinationCode;
  final String number;
  final String name;
  final String departure;
  final String departureStation;
  final String arrival;
  final String arrivalStation;
  final String duration;
  final String rating;
  final List<TrainClass> classes;

  TrainData({
    required this.originCode,
    required this.destinationCode,
    required this.number,
    required this.name,
    required this.departure,
    required this.departureStation,
    required this.arrival,
    required this.arrivalStation,
    required this.duration,
    required this.rating,
    required this.classes,
  });

  factory TrainData.fromApi(Train train) {

    return TrainData(
      originCode :train.originCode,
      destinationCode: train.destinationCode,
      number: train.number,
      name: train.name,
      departure: train.departure,
      departureStation: train.fromName,
      arrival: train.arrival,
      arrivalStation: train.toName,
      duration: train.travelTime,
      rating: train.type,
      classes: train.fares
          .map(
            (fare) => TrainClass.fromApi(fare),
          )
          .toList(),
    );
  }
}

class TrainClass {
  final String seatClass;
  final String type;
  final String price;
  final String waiting;
  final String chance;
  final String delay;

  TrainClass({
    required this.seatClass,
    required this.type,
    required this.price,
    required this.waiting,
    required this.chance,
    required this.delay,
  });

  factory TrainClass.fromApi(Fare fare) {
    return TrainClass(
      seatClass: fare.code,
      type: fare.code,
      price: fare.adult.toString(),
      waiting: '-',
      chance: '-',
      delay: '-',
    );
  }
}
