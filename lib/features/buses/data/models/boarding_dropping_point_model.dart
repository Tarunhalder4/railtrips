class BoardingPoint {
  final String id;
  final String name;
  final String location;
  final String time;
  final String landmark;
  final bool isSelected;

  BoardingPoint({
    required this.id,
    required this.name,
    required this.location,
    required this.time,
    required this.landmark,
    this.isSelected = false,
  });

  BoardingPoint copyWith({
    String? id,
    String? name,
    String? location,
    String? time,
    String? landmark,
    bool? isSelected,
  }) {
    return BoardingPoint(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      time: time ?? this.time,
      landmark: landmark ?? this.landmark,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class DroppingPoint {
  final String id;
  final String name;
  final String location;
  final String time;
  final String landmark;
  final bool isSelected;

  DroppingPoint({
    required this.id,
    required this.name,
    required this.location,
    required this.time,
    required this.landmark,
    this.isSelected = false,
  });

  DroppingPoint copyWith({
    String? id,
    String? name,
    String? location,
    String? time,
    String? landmark,
    bool? isSelected,
  }) {
    return DroppingPoint(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      time: time ?? this.time,
      landmark: landmark ?? this.landmark,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
