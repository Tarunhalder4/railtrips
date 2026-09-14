import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/flight_constants.dart';
import 'package:makeyourtripapp/FlightScreens/traveller_selection_page.dart';
import 'package:makeyourtripapp/Model/ResponseModel/response_model.dart';
import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
import '../Constants/colors.dart';
import '../Screens/Utills/common_button_widget.dart';
import 'FlightDetail/one_way_flight_details_page.dart';

class FlightCarryBag extends StatelessWidget {
  final List<ResultModel> resultModel;
  final int index;
  final TravellerAndCabinClass travellerAndCabinClass;

  FlightCarryBag(
      {required this.resultModel,
      required this.index,
      required this.travellerAndCabinClass});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth(context),
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            resultModel[index].segments[0].supplierFareClass
                ?? "Fare Classification",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Text(
                "Fare offered by airline.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              Spacer(),
              Text(
                "${FlightConstant.price_symbol} ${resultModel[index].fare.publishedFare.toString()}",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    fareDetailRow(
                        icon: Icons.card_travel,
                        label:"Cabin bag",
                        value: resultModel[index].segments[0].cabinBaggage ?? ""),
                    fareDetailRow(
                        icon: Icons.luggage,
                        label: "Check-in",
                        value: resultModel[index].segments[0].baggage ?? ""),

                    fareDetailRow(
                        icon: Icons.money,
                        label: resultModel[index].isRefundable == true ? "Refundable" : "Not Refundable",
                        value: ""),

                    fareDetailRow(
                        icon: Icons.airline_seat_recline_extra,
                        label: "No of seat available",
                        value: resultModel[index]
                            .segments[0]
                            .noOfSeatAvailable
                            .toString()),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${FlightConstant.price_symbol} ${resultModel[index].fare.publishedFare.toString()}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CommonButtonWidget.simpleButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FlightDetailsPage(
                            resultModel: resultModel[index],
                            travellerAndCabinClass: travellerAndCabinClass)),
                  );
                },
                buttonColor: blue1F9,
                text: "Book Now",
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget fareDetailRow(
      {required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.teal),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SelectableFlightCarryBag extends StatelessWidget {
  final List<ResultModel> resultModel;
  final int index;
  final bool selected;
  final TravellerAndCabinClass travellerAndCabinClass;

  SelectableFlightCarryBag(
      {required this.resultModel,
      required this.index,
      required this.selected,
      required this.travellerAndCabinClass});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Container(
        width: Get.width,
        padding: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: CupertinoColors.activeBlue.withOpacity(selected ? 0.1 : 0.0),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: selected
                ? CupertinoColors.activeBlue
                : Colors.grey, // Border color
            width: selected ? 1.5 : 1.0, // Border width
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resultModel[index].fareClassification.type,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Row(
              children: [
                Text(
                  "Fare offered by airline.",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Spacer(),
                Text(
                  "${FlightConstant.price_symbol} ${resultModel[index].fare.publishedFare.toString()}",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2),
            Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    fareDetailRow(
                        icon: Icons.card_travel,
                        label:"Cabin bag",
                        value: resultModel[index].segments[0].cabinBaggage ?? ""),
                    fareDetailRow(
                        icon: Icons.luggage,
                        label: "Check-in",
                        value: resultModel[index].segments[0].baggage ?? ""),

                    fareDetailRow(
                        icon: Icons.money,
                        label: resultModel[index].isRefundable == true ? "Refundable" : "Not Refundable",
                        value: ""),

                    fareDetailRow(
                        icon: Icons.airline_seat_recline_extra,
                        label: "No of seat available",
                        value: resultModel[index]
                            .segments[0]
                            .noOfSeatAvailable
                            .toString()),
                  ],
                )),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Price",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(
                  flex: 1,
                ),
                Text(
                  "${FlightConstant.price_symbol} ${resultModel[index].fare.publishedFare.toString()}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget fareDetailRow(
      {required IconData icon, required String label, required String value}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          child: Row(
            children: [
              Icon(icon, size: 16, color: CupertinoColors.activeBlue),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
