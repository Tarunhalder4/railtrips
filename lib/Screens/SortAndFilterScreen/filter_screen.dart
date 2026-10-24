import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/sort_and_filter_controller.dart';
import 'package:makeyourtripapp/FlightScreens/flight_helper.dart';
import 'package:makeyourtripapp/Model/ResponseModel/response_model.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/lists_widget.dart';
import 'package:makeyourtripapp/main.dart';
import '../Utills/UtillsFunction/utills.dart';

class FlightFilterResult {
  final List<ResultModel> departureFlights;
  final List<ResultModel>? returnFlights;

  FlightFilterResult({
    required this.departureFlights,
    this.returnFlights,
  });
}

class FilterScreen extends StatelessWidget {
  FilterScreen({
    Key? key,
    this.baseFlights,
    this.returnFlights,
    this.stopsTitle,
    this.departureTitle,
    this.arrivalTitle,
    this.showApplyButton = false,
    this.controllerTag,
  }) : super(key: key);

  final List<ResultModel>? baseFlights;
  final List<ResultModel>? returnFlights;
  final String? stopsTitle;
  final String? departureTitle;
  final String? arrivalTitle;
  final bool showApplyButton;
  final String? controllerTag;

  late final FilterController filterController =
      Get.isRegistered<FilterController>(tag: controllerTag)
          ? Get.find<FilterController>(tag: controllerTag)
          : Get.put(
              FilterController(),
              tag: controllerTag,
              permanent: true,
            );

  List<ResultModel> _applyFiltersToList(List<ResultModel> flights) {
    final selectedStopIndices = filterController.selectedStops;
    final selectedDepartureIndices = filterController.selectedDeparture;
    final selectedArrivalIndices = filterController.selectedArrival;
    final selectedAirlineIndices = filterController.selectedAirlines;
    final refundableOnly = filterController.select.value;

    final selectedAirlines = selectedAirlineIndices
        .where((index) =>
            index >= 0 && index < Lists.filterList3.length)
        .map((index) =>
            Lists.filterList3[index]["text1"]?.toString() ?? "")
        .where((name) => name.trim().isNotEmpty)
        .toList();

    bool matchesStop(ResultModel result) {
      if (selectedStopIndices.isEmpty) return true;
      final stops = result.segments.length - 1;
      return selectedStopIndices.any((index) {
        if (index == 0) return stops == 0;
        if (index == 1) return stops == 1;
        if (index == 2) return stops >= 2;
        return false;
      });
    }

    bool matchesDepartureTime(ResultModel result) {
      if (selectedDepartureIndices.isEmpty) return true;
      final dateAndTime = result.segments[0].origin.depTime ?? "";
      final dateAndTimeList = getDataTimeSeparated(dateAndTime);
      final depHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      final depHour = int.tryParse(depHourString) ?? 0;

      return selectedDepartureIndices.any((index) {
        if (index == 0) return depHour >= 0 && depHour < 6;
        if (index == 1) return depHour >= 6 && depHour < 12;
        if (index == 2) return depHour >= 12 && depHour < 18;
        if (index == 3) return depHour >= 18 && depHour < 24;
        return false;
      });
    }

    bool matchesArrivalTime(ResultModel result) {
      if (selectedArrivalIndices.isEmpty) return true;
      final dateAndTime = getDestination(result).destination.arrTime ?? "";
      final dateAndTimeList = getDataTimeSeparated(dateAndTime);
      final arrHourString =
          getHoursAndMinSeparated(dateAndTimeList?[1] ?? "")?[0] ?? "0";
      final arrHour = int.tryParse(arrHourString) ?? 0;

      return selectedArrivalIndices.any((index) {
        if (index == 0) return arrHour >= 0 && arrHour < 6;
        if (index == 1) return arrHour >= 6 && arrHour < 12;
        if (index == 2) return arrHour >= 12 && arrHour < 18;
        if (index == 3) return arrHour >= 18 && arrHour < 24;
        return false;
      });
    }

    bool matchesAirline(ResultModel result) {
      if (selectedAirlines.isEmpty) return true;
      final airlineName = result.segments[0].airline.airlineName ?? "";
      return selectedAirlines.any((airline) =>
          airlineName.toLowerCase().contains(airline.toLowerCase()));
    }

    bool matchesRefundable(ResultModel result) {
      if (!refundableOnly) return true;
      return result.isRefundable == true;
    }

    return flights.where((result) {
      return matchesStop(result) &&
          matchesDepartureTime(result) &&
          matchesArrivalTime(result) &&
          matchesAirline(result) &&
          matchesRefundable(result);
    }).toList();
  }

  Widget _buildContent(BuildContext context) {
    final stopsLabel = stopsTitle ?? "Stops From New Delhi";
    final departureLabel = departureTitle ?? "Departure From New Delhi";
    final arrivalLabel = arrivalTitle ?? "Arrival at Mumbai";
    print("debug filter screen show");

    return ScrollConfiguration(
      behavior: MyBehavior(),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CommonTextWidget.PoppinsLight(
                text: stopsLabel,
                color: grey717,
                fontSize: 18,
              ),
            ),
            SizedBox(
              height: 135,
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: GetBuilder<FilterController>(
                  init: filterController,
                  tag: controllerTag,
                  builder: (controller) => ListView.builder(
                    itemCount: Lists.filterList1.length,
                    padding: EdgeInsets.only(
                        left: 24, right: 24, top: 15, bottom: 25),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: InkWell(
                        onTap: () {
                          controller.toggleStop(index);
                        },
                        child: Container(
                          height: 135,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: controller.selectedStops.contains(index)
                                ? Theme.of(context).primaryColor
                                : white,
                            boxShadow: [
                              BoxShadow(
                                color: grey7B7.withOpacity(0.25),
                                offset: Offset(0, 1),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(left: 24, right: 24),
                            child: Column(
                              children: [
                                SizedBox(height: 5),
                                CommonTextWidget.PoppinsMedium(
                                  text: Lists.filterList1[index]["text1"],
                                  color: controller.selectedStops.contains(index)
                                      ? white
                                      : black2E2,
                                  fontSize: 25,
                                ),
                                CommonTextWidget.PoppinsRegular(
                                  text: Lists.filterList1[index]["text2"],
                                  color: controller.selectedStops.contains(index)
                                      ? white
                                      : black2E2,
                                  fontSize: 12,
                                ),
                                CommonTextWidget.PoppinsRegular(
                                  text: Lists.filterList1[index]["text3"],
                                  color: controller.selectedStops.contains(index)
                                      ? white
                                      : grey717,
                                  fontSize: 12,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Divider(thickness: 1, color: greyEEE),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CommonTextWidget.PoppinsLight(
                text: departureLabel,
                color: grey717,
                fontSize: 18,
              ),
            ),
            GetBuilder<FilterController>(
              init: filterController,
              tag: controllerTag,
              builder: (controller) => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio:
                      MediaQuery.of(context).size.aspectRatio * 2 / 0.3,
                ),
                shrinkWrap: true,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                padding:
                    EdgeInsets.only(left: 24, right: 24, top: 15, bottom: 20),
                itemCount: Lists.filterList2.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      controller.toggleDeparture(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color:
                            controller.selectedDeparture.contains(index)
                                ? Theme.of(context).primaryColor
                                : white,
                        boxShadow: [
                          BoxShadow(
                            color: grey7B7.withOpacity(0.25),
                            offset: Offset(0, 1),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Center(
                        child: CommonTextWidget.PoppinsRegular(
                          text: Lists.filterList2[index],
                          color: controller.selectedDeparture.contains(index)
                              ? white
                              : grey717,
                          fontSize: 12,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Divider(thickness: 1, color: greyEEE),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CommonTextWidget.PoppinsLight(
                text: arrivalLabel,
                color: grey717,
                fontSize: 18,
              ),
            ),
            GetBuilder<FilterController>(
              init: filterController,
              tag: controllerTag,
              builder: (controller) => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio:
                      MediaQuery.of(context).size.aspectRatio * 2 / 0.3,
                ),
                shrinkWrap: true,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                padding:
                    EdgeInsets.only(left: 24, right: 24, top: 15, bottom: 20),
                itemCount: Lists.filterList2.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      controller.toggleArrival(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color:
                            controller.selectedArrival.contains(index)
                                ? Theme.of(context).primaryColor
                                : white,
                        boxShadow: [
                          BoxShadow(
                            color: grey7B7.withOpacity(0.25),
                            offset: Offset(0, 1),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Center(
                        child: CommonTextWidget.PoppinsRegular(
                          text: Lists.filterList2[index],
                          color: controller.selectedArrival.contains(index)
                              ? white
                              : grey717,
                          fontSize: 12,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Divider(thickness: 1, color: greyEEE),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CommonTextWidget.PoppinsLight(
                text: "Airline",
                color: grey717,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 15),
            GetBuilder<FilterController>(
              init: filterController,
              tag: controllerTag,
              builder: (controller) => ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemCount: Lists.filterList3.length,
                itemBuilder: (context, index) => Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              Lists.filterList3[index]["image"],
                              height: 30,
                              width: 30,
                            ),
                            SizedBox(width: 15),
                            CommonTextWidget.PoppinsRegular(
                              text: Lists.filterList3[index]["text1"],
                              color: black2E2,
                              fontSize: 14,
                            ),
                          ],
                        ),
                        title: CommonTextWidget.PoppinsRegular(
                          text: Lists.filterList3[index]["text2"],
                          color: grey717,
                          fontSize: 14,
                        ),
                        trailing: InkWell(
                          onTap: () {
                            controller.toggleAirline(index);
                          },
                          child: Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: controller.selectedAirlines.contains(index)
                                  ? Theme.of(context).primaryColor
                                  : white,
                              border: Border.all(
                                color:
                                    controller.selectedAirlines.contains(index)
                                    ? Theme.of(context).primaryColor
                                    : grey717,
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check,
                                color: white,
                                size: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Divider(thickness: 1, color: greyEEE),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CommonTextWidget.PoppinsLight(
                text: "Other filter",
                color: grey717,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 22),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonTextWidget.PoppinsRegular(
                    text: "Refundable Fares",
                    color: black2E2,
                    fontSize: 14,
                  ),
                  Obx(
                    () => InkWell(
                      onTap: () {
                        filterController.toggleRefundable();
                      },
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color:
                              filterController.select.isTrue ? redCA0 : white,
                          border: Border.all(
                            color: filterController.select.isTrue
                                ? Theme.of(context).primaryColor
                                : grey717,
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.check,
                            color: Theme.of(context).colorScheme.primary,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 18),
            Divider(thickness: 1, color: greyEEE),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!showApplyButton) {
      return _buildContent(context);
    }

    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: CommonTextWidget.PoppinsSemiBold(
          text: "Filters",
          color: Theme.of(context).colorScheme.onPrimary,
          fontSize: 18,
        ),
        actions: [
          Obx(() => filterController.isSelected.value
              ? InkWell(
                  onTap: () {
                    filterController.clearAll();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Center(
                      child: CommonTextWidget.PoppinsMedium(
                        text: "Clear",
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink())
        ],
      ),
      body: _buildContent(context),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                final base = baseFlights ?? <ResultModel>[];
                final filteredDeparture = _applyFiltersToList(base);
                List<ResultModel>? filteredReturn;
                if (returnFlights != null) {
                  filteredReturn = _applyFiltersToList(returnFlights!);
                }
                Get.back(
                  result: FlightFilterResult(
                    departureFlights: filteredDeparture,
                    returnFlights: filteredReturn,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Apply"),
            ),
          ),
        ),
      ),
    );
  }
}
