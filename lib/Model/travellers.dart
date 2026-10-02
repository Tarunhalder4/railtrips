class Travellers {
  final int adult;
  final int child;
  final int infant;

  Travellers({
    required this.adult,
    required this.child,
    required this.infant,
  });


  @override
  String toString() {
    return 'Travellers(adult: $adult, child: $child, infant: $infant)';
  }
}
