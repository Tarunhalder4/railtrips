import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/FlightScreens/MyTrips/show_filter_dialog.dart';
import '../../BusScreens/MyTrips/bus_booking_report.dart';
import '../../Model/ResponseModel/booking_report_model.dart';
import 'booking_report_controller.dart';
import 'booking_report_item.dart';

class FlightBookingReport extends StatefulWidget {
  final String? statusFilter;

  FlightBookingReport({super.key, this.statusFilter});

  @override
  State<FlightBookingReport> createState() => _FlightBookingReportState();
}

class _FlightBookingReportState extends State<FlightBookingReport> {
  final BookingReportController controller = Get.put(BookingReportController());
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more data when user is 200 pixels from bottom
      controller.loadMoreBookings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter Header
        Container(
          padding: EdgeInsets.all(8),
          decoration:
          // BoxDecoration(
          //   boxShadow: [
          //     BoxShadow(
          //       //color: Theme.of(context).primaryColor,
          //       blurRadius: 4,
          //       offset: Offset(0, 2),
          //     ),
          //   ],
          // ),

          BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),

          child: Row(
            children: [
              SizedBox(width: 8),
              Icon(
                Icons.flight,
                color: Colors.blue.shade700,
                size: 24,
              ),
              SizedBox(width: 8),

              Expanded(
                child: Text(
                  'Booking Reports',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  //val value =
                  showFilterDialog(context, controller);
                },
                icon: Icon(
                  Icons.filter_list,
                  color: Colors.blue.shade700,
                  size: 24,
                ),
                tooltip: 'Filter Bookings',
              ),
            ],
          ),
        ),

        // Results count (reactive)
        Obx(() {
          List<BookingData> data = [];
          // data = filter(controller.allBookings, widget.statusFilter);
          data.addAll(BusBookingReport.filter(controller.allBookings, widget.statusFilter, false));
          //final int currentLength = controller.allBookings.length;
          final int currentLength = data.length;

          // if (controller.isLoading.value) {
          //   return Center(child: CircularProgressIndicator());
          // }

         // final int currentLength = controller.allBookings.length;
         // return (currentLength != controller.allBookingLength)
          return (currentLength != data.length)
              ? Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: Colors.blue.shade50,
                  child: Text(
                    'Showing $currentLength of $currentLength bookings',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              : SizedBox.shrink();
        }),

        // Bookings List (reactive)
        Expanded(
          child: Obx(() {

            List<BookingData> data = [];
            // data = filter(controller.allBookings, widget.statusFilter);
            data.addAll(BusBookingReport.filter(controller.allBookings, widget.statusFilter, false));
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }

           // if (controller.allBookings.isEmpty) {
            if (data.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.search_off,
                      size: 64,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No bookings found',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Try adjusting your filters',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                      ),
                    ),

                    SizedBox(height: 8),
                    ElevatedButton(onPressed:() {controller.loadMoreBookings();}, child: Text("Retry"))

                  ],
                ),
              );
            }
            return ListView.builder(
              controller: _scrollController,
              shrinkWrap: true,
              itemCount: data.length +
                  (controller.isLoading.value ? 1 : 0) +
                  (!controller.hasMoreData.value &&
                          controller.allBookings.isNotEmpty
                      ? 1
                      : 0),

              // controller.allBookings.length +
              //     (controller.isLoadingMore.value ? 1 : 0) +
              //     (!controller.hasMoreData.value &&
              //         controller.allBookings.isNotEmpty
              //         ? 1
              //         : 0),
              itemBuilder: (context, index) {
                // Show loading indicator at the end
               // if (index == controller.allBookings.length) {
                if (index == data.length) {
                  if (controller.isLoading.value) {
                    return Container(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.blue.shade700),
                              ),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Loading more bookings...',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (!controller.hasMoreData.value &&
                      data.isNotEmpty) {
                     // controller.allBookings.isNotEmpty) {
                    return Container(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              color: Colors.green.shade600,
                              size: 32,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'No more items',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'You\'ve reached the end of the list',
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                }

                // Determine if booking is bus, flight, or hotel based on apiName
               // final booking = controller.allBookings[index];
                final booking = data[index];
                final bool isBusBooking =
                    booking.apiName.toLowerCase().contains('bus');
                final bool isHotelBooking =
                    booking.apiName.toLowerCase().contains('hotel');

                return bookReportItem(booking, isBus: isBusBooking, isHotel: isHotelBooking);
              },
            );
          }),
        ),
      ],
    );
  }
}
