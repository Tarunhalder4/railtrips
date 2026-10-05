import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_station.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/train_api.dart';
import 'package:makeyourtripapp/TrainScreens/search_station_screen.dart';
import 'package:makeyourtripapp/TrainScreens/tarun_test_screen.dart';
import 'package:makeyourtripapp/TrainScreens/train_search_result_screen.dart';
import '../Constants/colors.dart';
import '../FlightScreens/flight_search_screen2.dart';
import '../Screens/Utills/common_button_widget.dart';
import '../Utils/function.dart';

class TrainSearchScreen extends StatelessWidget {
  TrainSearchScreen({super.key});

  final Rx<TrainStation> selectedStationTo = TrainStation(
    code: "DLI",
    name: "Delhi"
  ).obs;

  final Rx<TrainStation> selectedStationFrom = TrainStation(
      code: "DLI",
      name: "Delhi"
  ).obs;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Obx(
                () =>
                    InfoRowCard(
                  onTapLeft: () async {
                    selectedStationFrom.value = await Get.to(
                      () => SearchStationScreen(
                        isDeparture: false,
                      ),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 500),
                    );
                  },
                  title1: "From",
                  title2: selectedStationFrom.value.name,
                  leftIcon: Icons.pin_drop_outlined,
                ),
              ),
              Obx(
                () =>
                    InfoRowCard(
                  onTapLeft: () async {
                    selectedStationTo.value = await Get.to(
                      () => SearchStationScreen(
                        isDeparture: false,
                      ),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 500),
                    );
                  },
                  title1: "To",
                  leftIcon: Icons.pin_drop_outlined,
                  title2: selectedStationTo.value.name,
                ),
              ),
              Obx(
                () =>
                    InfoRowCard(
                    onTapLeft: () {
                      CommonButtonWidget.pickDate(context);
                    },
                    title1: "DATE",
                    title2: "${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}",
                   // title3: dowShort(CommonButtonWidget.selectedDate.value.weekday),
                    title3: formatDate(CommonButtonWidget.selectedDate.value),
                    leftIcon: Icons.calendar_month),
              ),
              SizedBox(height: 40),
              GradientButton(
                onPressed: () => {
                  Get.to(TrainSearchResultScreen(from: "DLI", to: "GWL",date:
                  "10/10/2026"))
                  //"${CommonButtonWidget.selectedDate.value.day.toString()}/${CommonButtonWidget.selectedDate.value.month.toString()}/${CommonButtonWidget.selectedDate.value.year.toString()}"))
                }
                ,
                text: "SEARCH",
              ),

              SizedBox(height: 20,),

              GradientButton(
                onPressed: () => {
                  Get.to( TrainTestScreen())
                }
                ,
                text: "Train Test Screen",
              ),
            ],
          ),
        ));
  }
}
