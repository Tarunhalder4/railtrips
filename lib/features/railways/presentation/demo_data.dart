import '../data/train_search_response.dart';

class DemoData {
  static List<DateTime> get dates {
    final today = DateTime.now();
    return List.generate(
      45,
          (index) => DateTime(
        today.year,
        today.month,
        today.day + index + 2,
      ),
    );
  }
}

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
