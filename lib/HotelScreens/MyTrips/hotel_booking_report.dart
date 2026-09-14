import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../FlightScreens/MyTrips/booking_report_item.dart';
import '../../FlightScreens/MyTrips/show_filter_dialog.dart';
import '../../Model/ResponseModel/booking_report_model.dart';
import '../../Screens/MyTripScreen/my_trip_screen.dart';
import 'hotel_booking_report_controller.dart';

class HotelBookingReport extends StatefulWidget {
  final String? statusFilter;

  HotelBookingReport({super.key, this.statusFilter});

  @override
  State<HotelBookingReport> createState() => _HotelBookingReportState();

  static RxList<BookingData> filter(
      RxList<BookingData> allBookings, String? statusFilter, bool isHotel) {
    // If no filter is applied, return all bookings
    if (statusFilter == null || statusFilter.isEmpty) {
      return allBookings;
    }

    DateFormat inputFormat = DateFormat("MM/dd/yyyy HH:mm:ss");

    if (!isHotel) {
      inputFormat = DateFormat("dd-MMM-yyyy");
    }

    final now = DateTime.now();

    if (statusFilter == MyTripScreen.CONFIRMED ||
        statusFilter == MyTripScreen.CANCELLED) {
      final filtered = allBookings
          .where((booking) => booking.bookingStatus == statusFilter)
          .toList();

      return RxList<BookingData>.from(filtered);
    } else if (statusFilter == MyTripScreen.UNSUCCESSFUL) {
      final filtered = allBookings
          .where((booking) => booking.bookingStatus == statusFilter)
          .toList();

      return RxList<BookingData>.from(filtered);
    } else if (statusFilter == MyTripScreen.UPCOMING) {
      List<BookingData> upcomingList = [];

      for (var book in allBookings) {
        try {
          if (book.departureDate.isNotEmpty) {
            final inputDate = inputFormat.parse(book.departureDate);
            if (inputDate.isAfter(now)) {
              upcomingList.add(book);
            }
          }
        } catch (e) {
          print("Invalid date format for ${book.departureDate}");
        }
      }

      return RxList<BookingData>.from(upcomingList);
    } else if (statusFilter == MyTripScreen.COMPLETED) {
      List<BookingData> completedList = [];

      for (var book in allBookings) {
        try {
          if (book.departureDate.isNotEmpty) {
            final inputDate = inputFormat.parse(book.departureDate);
            if (inputDate.isBefore(now)) {
              completedList.add(book);
            }
          }
        } catch (e) {
          print("Invalid date format for ${book.departureDate}");
        }
      }

      return RxList<BookingData>.from(completedList);
    } else if (statusFilter == MyTripScreen.CONFIRMED) {
      for (var book in allBookings) {
        print("tarun1: ${book.departureDate}");
      }

      return RxList<BookingData>.from(allBookings);
    } else {
      return allBookings;
    }
    // Filter bookings where bookingStatus matches the given filter
  }
}

class _HotelBookingReportState extends State<HotelBookingReport> {
  final HotelBookingReportController controller =
      Get.put(HotelBookingReportController());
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
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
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
              Icon(
                Icons.hotel,
                color: Colors.purple.shade700,
                size: 24,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Hotel Booking Reports',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade800,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  showFilterDialog(context, controller);
                },
                icon: Icon(
                  Icons.filter_list,
                  color: Colors.purple.shade700,
                  size: 24,
                ),
                tooltip: 'Filter Bookings',
              ),
            ],
          ),
        ),

        // Results count (reactive)
        Obx(() {
          print(
              "tarun1 controller.allBookings ${controller.allBookings.length}");
          List<BookingData> data = [];
          data.addAll(HotelBookingReport.filter(
              controller.allBookings, widget.statusFilter, true));
          print("tarun1 data ${data.length}");

          final int currentLength = data.length;

          return (currentLength != data.length)
              ? Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: Colors.purple.shade50,
                  child: Text(
                    'Showing $currentLength of $currentLength bookings',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.purple.shade700,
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
            data.addAll(HotelBookingReport.filter(
                controller.allBookings, widget.statusFilter, true));
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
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
                  ],
                ),
              );
            }
            return ListView.builder(
              controller: _scrollController,
              shrinkWrap: true,
              itemCount: data.length +
                  (controller.isLoadingMore.value ? 1 : 0) +
                  (!controller.hasMoreData.value &&
                          controller.allBookings.isNotEmpty
                      ? 1
                      : 0),
              itemBuilder: (context, index) {
                // Show loading indicator at the end
                if (index == data.length) {
                  if (controller.isLoadingMore.value) {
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
                                    Colors.purple.shade700),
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

                // Hotel bookings
                return bookReportItem(data[index], isBus: false, isHotel: true);
              },
            );
          }),
        ),
      ],
    );
  }
}

