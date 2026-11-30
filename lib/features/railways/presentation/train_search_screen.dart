import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/features/railways/presentation/search_station_screen.dart';
import 'package:makeyourtripapp/features/railways/presentation/train_search_result_screen.dart';
import '../../../app/theme/colors.dart';
import '../../flights/presentation/screens/flight_search_screen2.dart';
import '../../../core/widgets/utils/common_button_widget.dart';
import '../../../core/utils/function.dart';
import '../data/train_station.dart';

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
                          onTapLeft: () async {
                            if(Url.featureDiable){
                              final result = await Get.bottomSheet<TrainStation>(
                                SearchStationScreen(
                                  initialActiveFieldText: "",
                                ),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                isDismissible: true,
                                enableDrag: true,
                              );

                              if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                                if (selectedStationTo.value.code == result.code) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error: Source and Destination Station must not be same'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  selectedStationFrom.value = result;
                                }
                              }
                            }else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  duration: Duration(milliseconds: 2000),
                                  content: Text('coming Soon'),
                                  backgroundColor: Colors.green,
                                ),
                              );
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
                            if(Url.featureDiable){
                              final result = await Get.bottomSheet<TrainStation>(
                                SearchStationScreen(
                                  initialActiveFieldText: "",
                                ),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                isDismissible: true,
                                enableDrag: true,
                              );

                              if (result != null && result.name.isNotEmpty && result.code.isNotEmpty) {
                                if (selectedStationFrom.value.code == result.code) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      duration: Duration(milliseconds: 1000),
                                      content: Text('Error: Source and Destination Station must not be same'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  selectedStationTo.value = result;
                                }
                              }
                            }else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  duration: Duration(milliseconds: 1000),
                                  content: Text('coming Soon'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }

                          },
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
                  if(Url.featureDiable){
                    Get.to(TrainSearchResultScreen(
                      // from: "DLI",
                      // to: "GWL",
                      // date: "10/10/2026")

                      from: Rx(selectedStationFrom.value),
                      to: Rx(selectedStationTo.value),
                      date: CommonButtonWidget.selectedDate.value,
                    ))
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(milliseconds: 1000),
                        content: Text('coming Soon'),
                        backgroundColor: Colors.green,
                      ),
                    )
                  }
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
