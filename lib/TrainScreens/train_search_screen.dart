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
              Obx(
                () => InfoRowCard(
                  onTapLeft: () async {
                    TrainStation value = await Get.to(
                      () => SearchStationScreen(),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 500),
                    );

                    if (selectedStationTo.value.code == value.code) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error: Source and Destination Station must not be same'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      selectedStationFrom.value = value;
                    }
                  },
                  title1: "From",
                  title2: selectedStationFrom.value.name,
                  leftIcon: Icons.pin_drop_outlined,
                ),
              ),
              Obx(
                () => InfoRowCard(
                  onTapLeft: () async {
                    TrainStation value = await Get.to(
                      () => SearchStationScreen(),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 500),
                    );

                    if (selectedStationFrom.value.code == value.code) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error: Source and Destination Station must not be same'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      selectedStationTo.value = value;
                    }
                  },
                  title1: "To",
                  leftIcon: Icons.pin_drop_outlined,
                  title2: selectedStationTo.value.name,
                ),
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
                  Get.to(TrainSearchResultScreen(
                      // from: "DLI",
                      // to: "GWL",
                      // date: "10/10/2026")

                      from: selectedStationTo.value.code,
                      to: selectedStationFrom.value.code,
                      date: CommonButtonWidget.selectedDate.value,))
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
}
