import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Model/BusModel/seat_model.dart';
import 'package:makeyourtripapp/Model/BusModel/boarding_dropping_point_model.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/bus_api.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/common_button_widget.dart';
import 'package:makeyourtripapp/BusScreens/passenger_information_page.dart';

class SelectBoardingAndDroppingPointPage extends StatefulWidget {
  final List<SelectedSeat> selectedSeats;
  final String busType;
  final String travelName;
  final String routeId;
  final String traceId;
  final String resultIndex;
  final String origin;
  final String destination;
  final String journeyDate;

  const SelectBoardingAndDroppingPointPage({
    Key? key,
    required this.selectedSeats,
    required this.busType,
    required this.travelName,
    required this.routeId,
    required this.traceId,
    required this.resultIndex,
    required this.origin,
    required this.destination,
    required this.journeyDate,
  }) : super(key: key);

  @override
  SelectBoardingAndDroppingPointPageState createState() =>
      SelectBoardingAndDroppingPointPageState();
}

class SelectBoardingAndDroppingPointPageState
    extends State<SelectBoardingAndDroppingPointPage> {
  final RxList<BoardingPoint> boardingPoints = <BoardingPoint>[].obs;
  final RxList<DroppingPoint> droppingPoints = <DroppingPoint>[].obs;
  final Rx<BoardingPoint?> selectedBoardingPoint = Rx<BoardingPoint?>(null);
  final Rx<DroppingPoint?> selectedDroppingPoint = Rx<DroppingPoint?>(null);
  final RxBool isLoading = false.obs;

  @override
  void initState() {
    super.initState();
    _loadBoardingAndDroppingPoints();
  }

  void _loadBoardingAndDroppingPoints() async {
    isLoading.value = true;

    try {
      final response = await BusApi.getBoardingPoints(
        traceId: widget.traceId,
        resultIndex: widget.resultIndex,
      );

      if (response.getBusRouteDetailResult.responseStatus == 1) {
        // Load boarding points from API
        boardingPoints.clear();
        for (var point
            in response.getBusRouteDetailResult.boardingPointsDetails) {
          boardingPoints.add(BoardingPoint(
            id: point.cityPointIndex.toString(),
            name: point.cityPointName,
            location: point.cityPointLocation,
            time: _formatTime(point.cityPointTime),
            landmark: point.cityPointLandmark,
          ));
        }

        // Load dropping points from API
        droppingPoints.clear();
        for (var point
            in response.getBusRouteDetailResult.droppingPointsDetails) {
          droppingPoints.add(DroppingPoint(
            id: point.cityPointIndex.toString(),
            name: point.cityPointName,
            location: point.cityPointLocation,
            time: _formatTime(point.cityPointTime),
            landmark: '', // Dropping points don't have landmark in API
          ));
        }
      } else {
        // Fallback to sample data if API fails
        _loadSampleData();
      }
    } catch (e) {
      print('Error loading boarding points: $e');
      // Fallback to sample data
      _loadSampleData();
    }

    isLoading.value = false;
  }

  void _loadSampleData() {
    // Sample boarding points
    boardingPoints.addAll([
      BoardingPoint(
        id: '1',
        name: 'MGBS Bus Station',
        location: 'Mahatma Gandhi Bus Station',
        time: '20:00',
        landmark: 'Near Metro Station',
      ),
      BoardingPoint(
        id: '2',
        name: 'Ameerpet',
        location: 'Ameerpet Junction',
        time: '20:30',
        landmark: 'Near Metro Station',
      ),
      BoardingPoint(
        id: '3',
        name: 'Begumpet',
        location: 'Begumpet Bus Stop',
        time: '21:00',
        landmark: 'Near Airport',
      ),
      BoardingPoint(
        id: '4',
        name: 'Kukatpally',
        location: 'Kukatpally Bus Stop',
        time: '21:30',
        landmark: 'Near Mall',
      ),
    ]);

    // Sample dropping points
    droppingPoints.addAll([
      DroppingPoint(
        id: '1',
        name: 'Majestic',
        location: 'Kempegowda Bus Station',
        time: '06:00',
        landmark: 'Near Railway Station',
      ),
      DroppingPoint(
        id: '2',
        name: 'Domlur',
        location: 'Domlur Bus Stop',
        time: '06:30',
        landmark: 'Near IT Park',
      ),
      DroppingPoint(
        id: '3',
        name: 'Marathahalli',
        location: 'Marathahalli Bridge',
        time: '07:00',
        landmark: 'Near Metro Station',
      ),
      DroppingPoint(
        id: '4',
        name: 'HSR Layout',
        location: 'HSR Layout BDA Complex',
        time: '07:30',
        landmark: 'Near Tech Park',
      ),
    ]);
  }

  String _formatTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return '00:00';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: redCA0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: CommonTextWidget.PoppinsBold(
          text: 'Boarding & Dropping Points',
          color: Colors.white,
          fontSize: 18,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Bus info header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: whiteF2F,
                border: Border(bottom: BorderSide(color: greyE9E)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsBold(
                    text: widget.travelName,
                    fontSize: 16,
                    color: black2E2,
                  ),
                  const SizedBox(height: 4),
                  CommonTextWidget.PoppinsRegular(
                    text: widget.busType,
                    fontSize: 14,
                    color: grey717,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.event_seat, color: redCA0, size: 16),
                      const SizedBox(width: 4),
                      CommonTextWidget.PoppinsMedium(
                        text: 'Selected Seats: ${widget.selectedSeats.length}',
                        fontSize: 12,
                        color: grey717,
                      ),
                    ],
                  ),
                ],
              ),
            ),
        
            Expanded(
              child: Obx(() {
                if (isLoading.value) {
                  return const Center(
                      child: CircularProgressIndicator(color: redCA0));
                }
        
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Boarding Points Section
                      _buildSectionHeader(
                          'Select Boarding Point', Icons.location_on),
                      const SizedBox(height: 12),
                      _buildBoardingPointsList(),
        
                      const SizedBox(height: 24),
        
                      // Dropping Points Section
                      _buildSectionHeader(
                          'Select Dropping Point', Icons.location_off),
                      const SizedBox(height: 12),
                      _buildDroppingPointsList(),
                    ],
                  ),
                );
              }),
            ),
        
            // Bottom bar
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: redCA0, size: 20),
        const SizedBox(width: 8),
        CommonTextWidget.PoppinsBold(
          text: title,
          fontSize: 16,
          color: black2E2,
        ),
      ],
    );
  }

  Widget _buildBoardingPointsList() {
    return Obx(() => Column(
          children: boardingPoints
              .map((point) => _buildBoardingPointCard(point))
              .toList(),
        ));
  }

  Widget _buildDroppingPointsList() {
    return Obx(() => Column(
          children: droppingPoints
              .map((point) => _buildDroppingPointCard(point))
              .toList(),
        ));
  }

  Widget _buildBoardingPointCard(BoardingPoint point) {
    final isSelected = selectedBoardingPoint.value?.id == point.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSelected ? redCA0.withValues(alpha: 0.1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? redCA0 : greyE9E,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          selectedBoardingPoint.value = point;
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isSelected ? redCA0 : greyE9E,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: point.name,
                      fontSize: 16,
                      color: black2E2,
                    ),
                    const SizedBox(height: 4),
                    CommonTextWidget.PoppinsRegular(
                      text: point.location,
                      fontSize: 14,
                      color: grey717,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.access_time, size: 14, color: greyA1A),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonTextWidget.PoppinsMedium(
                            text: 'Boarding Time: ${point.time}',
                            fontSize: 12,
                            color: greyA1A,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.place, size: 14, color: greyA1A),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonTextWidget.PoppinsMedium(
                            text: point.landmark,
                            fontSize: 12,
                            color: greyA1A,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isSelected) Icon(Icons.check_circle, color: redCA0, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDroppingPointCard(DroppingPoint point) {
    final isSelected = selectedDroppingPoint.value?.id == point.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSelected ? redCA0.withValues(alpha: 0.1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? redCA0 : greyE9E,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          selectedDroppingPoint.value = point;
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isSelected ? redCA0 : greyE9E,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextWidget.PoppinsBold(
                      text: point.name,
                      fontSize: 16,
                      color: black2E2,
                    ),
                    const SizedBox(height: 4),
                    CommonTextWidget.PoppinsRegular(
                      text: point.location,
                      fontSize: 14,
                      color: grey717,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.access_time, size: 14, color: greyA1A),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonTextWidget.PoppinsMedium(
                            text: 'Dropping Time: ${point.time}',
                            fontSize: 12,
                            color: greyA1A,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.place, size: 14, color: greyA1A),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonTextWidget.PoppinsMedium(
                            text: point.landmark,
                            fontSize: 12,
                            color: greyA1A,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isSelected) Icon(Icons.check_circle, color: redCA0, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            if (selectedBoardingPoint.value == null ||
                selectedDroppingPoint.value == null) {
              return CommonTextWidget.PoppinsMedium(
                text: 'Please select both boarding and dropping points',
                fontSize: 14,
                color: grey717,
              );
            }

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonTextWidget.PoppinsMedium(
                            text:
                                'Boarding: ${selectedBoardingPoint.value!.name}',
                            fontSize: 12,
                            color: black2E2,
                          ),
                          CommonTextWidget.PoppinsMedium(
                            text:
                                'Dropping: ${selectedDroppingPoint.value!.name}',
                            fontSize: 12,
                            color: black2E2,
                          ),
                        ],
                      ),
                    ),
                    CommonTextWidget.PoppinsBold(
                      text: '₹${_calculateTotalPrice()}',
                      fontSize: 16,
                      color: redCA0,
                    ),
                  ],
                ),
              ],
            );
          }),
          const SizedBox(height: 16),
          Obx(() => CommonButtonWidget.button(
                text: 'Continue to Passenger Details',
                buttonColor: (selectedBoardingPoint.value != null &&
                        selectedDroppingPoint.value != null)
                    ? redCA0
                    : greyA1A,
                onTap: (selectedBoardingPoint.value != null &&
                        selectedDroppingPoint.value != null)
                    ? _continueToNextStep
                    : null,
              )),
        ],
      ),
    );
  }

  int _calculateTotalPrice() {
    return widget.selectedSeats
        .fold(0, (sum, seat) => sum + seat.price.toInt());
  }

  void _continueToNextStep() {
    if (selectedBoardingPoint.value != null &&
        selectedDroppingPoint.value != null) {
      Get.to(() => PassengerInformationPage(
            selectedSeats: widget.selectedSeats,
            busType: widget.busType,
            travelName: widget.travelName,
            routeId: widget.routeId,
            boardingPoint: selectedBoardingPoint.value!,
            droppingPoint: selectedDroppingPoint.value!,
            traceId: widget.traceId,
            resultIndex: widget.resultIndex,
            origin: widget.origin,
            destination: widget.destination,
            journeyDate: widget.journeyDate,
          ));
    }
  }
}
