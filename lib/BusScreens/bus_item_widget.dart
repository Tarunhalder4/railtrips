import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Controller/bus_search_controller.dart';
import 'package:makeyourtripapp/Model/BusModel/bus_search_response.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

class BusItemWidget extends StatelessWidget {
  final BusResult busResult;
  final VoidCallback? onTap;
  final bool isSelected;

  const BusItemWidget({
    Key? key,
    required this.busResult,
    this.onTap,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BusSearchController>();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: isSelected
            ? Border.all(color: redCA0, width: 2)
            : Border.all(color: greyE9E, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with operator and bus type
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTextWidget.PoppinsBold(
                          text: busResult.travelName,
                          fontSize: 16,
                          color: black2E2,
                        ),
                        const SizedBox(height: 4),
                        CommonTextWidget.PoppinsRegular(
                          text: busResult.busType,
                          fontSize: 12,
                          color: grey717,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: busResult.availableSeats > 10
                          ? green00A.withOpacity(0.1)
                          : orangeFFB.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CommonTextWidget.PoppinsMedium(
                      text: '${busResult.availableSeats} seats',
                      fontSize: 10,
                      color:
                          busResult.availableSeats > 10 ? green00A : orangeEB9,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Timing and route information
              Row(
                children: [
                  // Departure
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTextWidget.PoppinsBold(
                          text: controller
                              .getFormattedTime(busResult.departureTime),
                          fontSize: 18,
                          color: black2E2,
                        ),
                        const SizedBox(height: 4),
                        CommonTextWidget.PoppinsRegular(
                          text: busResult.boardingPointsDetails.isNotEmpty
                              ? busResult
                                  .boardingPointsDetails.first.cityPointName
                              : 'Boarding Point',
                          fontSize: 12,
                          color: grey717,
                        ),
                        CommonTextWidget.PoppinsRegular(
                          text: controller
                              .getFormattedDate(busResult.departureTime),
                          fontSize: 10,
                          color: greyA1A,
                        ),
                      ],
                    ),
                  ),

                  // Duration and route line
                  Expanded(
                    child: Column(
                      children: [
                        CommonTextWidget.PoppinsMedium(
                          text: controller.getFormattedDuration(
                            busResult.departureTime,
                            busResult.arrivalTime,
                          ),
                          fontSize: 12,
                          color: green00A,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 1,
                          color: greyD8D,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 1,
                                  color: greyD8D,
                                ),
                              ),
                              Positioned(
                                left: 0,
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: redCA0,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: redCA0,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        CommonTextWidget.PoppinsRegular(
                          text: 'Direct',
                          fontSize: 10,
                          color: greyA1A,
                        ),
                      ],
                    ),
                  ),

                  // Arrival
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CommonTextWidget.PoppinsBold(
                          text: controller
                              .getFormattedTime(busResult.arrivalTime),
                          fontSize: 18,
                          color: black2E2,
                        ),
                        const SizedBox(height: 4),
                        CommonTextWidget.PoppinsRegular(
                          text: busResult.droppingPointsDetails.isNotEmpty
                              ? busResult
                                  .droppingPointsDetails.first.cityPointName
                              : 'Dropping Point',
                          fontSize: 12,
                          color: grey717,
                          textAlign: TextAlign.end,
                        ),
                        CommonTextWidget.PoppinsRegular(
                          text: controller
                              .getFormattedDate(busResult.arrivalTime),
                          fontSize: 10,
                          color: greyA1A,
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Price and amenities
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Amenities
                  Expanded(
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        if (busResult.mTicketEnabled)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: green00A.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: CommonTextWidget.PoppinsRegular(
                              text: 'M-Ticket',
                              fontSize: 8,
                              color: green00A,
                            ),
                          ),
                        if (busResult.liveTrackingAvailable)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: blue1F9.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: CommonTextWidget.PoppinsRegular(
                              text: 'Live Track',
                              fontSize: 8,
                              color: blue1F9,
                            ),
                          ),
                        if (busResult.partialCancellationAllowed)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: orangeFFB.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: CommonTextWidget.PoppinsRegular(
                              text: 'Partial Cancel',
                              fontSize: 8,
                              color: orangeEB9,
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonTextWidget.PoppinsBold(
                        text: '₹${busResult.busPrice.publishedPriceRoundedOff}',
                        fontSize: 18,
                        color: redCA0,
                      ),
                      CommonTextWidget.PoppinsRegular(
                        text: 'per seat',
                        fontSize: 10,
                        color: greyA1A,
                      ),
                    ],
                  ),
                ],
              ),

              // Cancellation policy preview
              if (busResult.cancellationPolicies.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: whiteF2F,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 14,
                        color: grey717,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: CommonTextWidget.PoppinsRegular(
                          text:
                              'Cancellation: ${busResult.cancellationPolicies.first.policyString}',
                          fontSize: 10,
                          color: grey717,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
