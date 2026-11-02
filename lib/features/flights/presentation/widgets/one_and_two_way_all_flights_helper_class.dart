import 'package:flutter/material.dart';
import 'package:makeyourtripapp/features/flights/presentation/screens/traveller_selection_page.dart';
import '../../data/models/ResponseModel/response_model.dart';
import '../screens/rounded_flight_detail.dart';

void showSelectDepartureAndReturnFlightWithDifferentPrice(
  BuildContext context,
  List<ResultModel> departureFlight,
  List<ResultModel> returnFlight,
  int index,
  TravellerAndCabinClass travellerAndCabinClass,
) {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
    ),
    builder: (context) {
      return RoundedFlightDetail(
        departureFlight: departureFlight,
        returnFlight: returnFlight,
        travellerAndCabinClass: travellerAndCabinClass,
      );
    },
  );
}
