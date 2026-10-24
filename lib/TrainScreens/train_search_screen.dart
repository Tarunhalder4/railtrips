import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_station.dart';
import 'package:makeyourtripapp/TrainScreens/search_station_screen.dart';
import 'package:makeyourtripapp/TrainScreens/train_search_result_screen.dart';
import '../Constants/colors.dart';
import '../FlightScreens/flight_search_screen2.dart';
import '../Screens/Utills/common_button_widget.dart';
import '../Utils/function.dart';

class TrainSearchScreen extends StatelessWidget {
  TrainSearchScreen({super.key});

  final Rx<TrainStation> selectedStationTo = TrainStation(code: "GWL", name: "Gwalior").obs;

  final Rx<TrainStation> selectedStationFrom = TrainStation(code: "DLI", name: "Delhi").obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Column(
                    children: [
                      Obx(
                        () => InfoRowCard(
                          onTapLeft:() => showSSnack("Massage", "Coming Soon"),
                          // async {
                          //   final result = await Get.bottomSheet<TrainStation>(
                          //     SearchStationScreen(
                          //       initialActiveFieldText: "",
                          //     ),
                          //     isScrollControlled: true,
                          //     backgroundColor: Colors.transparent,
                          //     isDismissible: true,
                          //     enableDrag: true,
                          //   );
                          //
                          //   if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                          //     if (selectedStationTo.value.code == result.code) {
                          //       ScaffoldMessenger.of(context).showSnackBar(
                          //         SnackBar(
                          //           content: Text('Error: Source and Destination Station must not be same'),
                          //           backgroundColor: Colors.red,
                          //         ),
                          //       );
                          //     } else {
                          //       selectedStationFrom.value = result;
                          //     }
                          //   }
                          // },
                          title1: "From",
                          title2: selectedStationFrom.value.name,
                          leftIcon: Icons.pin_drop_outlined,
                        ),
                      ),
                      Obx(
                        () => InfoRowCard(
                          onTapLeft: () => showSSnack("Massage", "Coming Soon"),
                          // async {
                          //   final result = await Get.bottomSheet<TrainStation>(
                          //     SearchStationScreen(
                          //       initialActiveFieldText: "",
                          //     ),
                          //     isScrollControlled: true,
                          //     backgroundColor: Colors.transparent,
                          //     isDismissible: true,
                          //     enableDrag: true,
                          //   );
                          //
                          //   if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                          //     if (selectedStationFrom.value.code == result.code) {
                          //       ScaffoldMessenger.of(context).showSnackBar(
                          //         SnackBar(
                          //           content: Text('Error: Source and Destination Station must not be same'),
                          //           backgroundColor: Colors.red,
                          //         ),
                          //       );
                          //     } else {
                          //       selectedStationTo.value = result;
                          //     }
                          //   }
                          // },
                          title1: "To",
                          leftIcon: Icons.pin_drop_outlined,
                          title2: selectedStationTo.value.name,
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    right: 20,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: IconButton(
                        onPressed: swapStations,
                        icon: const Icon(
                          Icons.swap_vert,
                          color: Colors.blue,
                        ),
                        tooltip: "Swap stations",
                      ),
                    ),
                  ),
                ],
              ),
              Obx(
                () => InfoRowCard(
                    onTapLeft: () {
                      CommonButtonWidget.pickDate(context);
                    },
                    title1: "DATE",
                    title3: formatDate(CommonButtonWidget.selectedDate.value),
                    leftIcon: Icons.calendar_month),
              ),
              SizedBox(height: 40),
              GradientButton(
                onPressed: () => {
                  showSSnack("Massage", "Coming Soon")
                  // Get.to(TrainSearchResultScreen(
                  //   // from: "DLI",
                  //   // to: "GWL",
                  //   // date: "10/10/2026")
                  //
                  //   from: Rx(selectedStationFrom.value),
                  //   to: Rx(selectedStationTo.value),
                  //   date: CommonButtonWidget.selectedDate.value,
                  // ))
                  //date: "${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}"))
                },
                text: "SEARCH",
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ));
  }

  void swapStations() {
    final temp = selectedStationFrom.value;

    selectedStationFrom.value = selectedStationTo.value;
    selectedStationTo.value = temp;
  }
}
