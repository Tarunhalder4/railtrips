import 'package:flutter/material.dart';
import 'base_booking_report_controller.dart';

void showFilterDialog(
    BuildContext context, BaseBookingReportController controller) {
  // Create temporary controllers for the dialog
  final tempBookingRefController = TextEditingController();
  final tempPnrController = TextEditingController();
  DateTime? tempFromDate;
  DateTime? tempToDate;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.filter_list, color: Theme.of(context).primaryColor),
                SizedBox(width: 8),
                Text(
                  'Filter Bookings',
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Booking Reference Filter
                  Text(
                    'Booking Reference',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    controller: tempBookingRefController,
                    decoration: InputDecoration(
                      hintText: 'Enter Booking Reference',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon:
                          Icon(Icons.receipt, color: Colors.grey.shade600),
                    ),
                  ),
                  SizedBox(height: 16),

                  // PNR Filter
                  Text(
                    'PNR',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    controller: tempPnrController,
                    decoration: InputDecoration(
                      hintText: 'Enter PNR',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: Icon(Icons.confirmation_number,
                          color: Colors.grey.shade600),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Date Range Filter
                  Text(
                    'Date Range',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: tempFromDate ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (date != null) {
                              setDialogState(() {
                                tempFromDate = date;
                              });
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 16),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    color: Colors.grey.shade600, size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    tempFromDate != null
                                        ? (() {
                                            final d = tempFromDate!;
                                            return '${d.day}/${d.month}/${d.year}';
                                          }())
                                        : 'From Date',
                                    style: TextStyle(
                                      color: tempFromDate != null
                                          ? Colors.black
                                          : Colors.grey.shade600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: tempToDate ?? DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (date != null) {
                              setDialogState(() {
                                tempToDate = date;
                              });
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 16),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    color: Colors.grey.shade600, size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    tempToDate != null
                                        ? (() {
                                            final d = tempToDate!;
                                            return '${d.day}/${d.month}/${d.year}';
                                          }())
                                        : 'To Date',
                                    style: TextStyle(
                                      color: tempToDate != null
                                          ? Colors.black
                                          : Colors.grey.shade600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  // Clear temporary controllers
                  tempBookingRefController.clear();
                  tempPnrController.clear();
                  tempFromDate = null;
                  tempToDate = null;
                  setDialogState(() {}); // Update dialog UI
                },
                child: Text(
                  'Clear All',
                  style: TextStyle(color: Colors.red.shade600),
                ),
              ),
              TextButton(
                onPressed: () {
                  // Dispose temporary controllers
                  tempBookingRefController.dispose();
                  tempPnrController.dispose();
                  Navigator.of(context).pop();
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  // Apply filters and close dialog
                  await _applyFiltersAndCallAPI(
                      controller,
                      tempBookingRefController,
                      tempPnrController,
                      tempFromDate,
                      tempToDate);
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                ),
                child: Text('Apply Filters'),
              ),
            ],
          );
        },
      );
    },
  );
}

Future<void> _applyFiltersAndCallAPI(
    BaseBookingReportController controller,
    TextEditingController bookingRefController,
    TextEditingController pnrController,
    DateTime? fromDate,
    DateTime? toDate) async {
  // Convert DateTime to string format (YYYY-MM-DD)
  String? fromDateStr;
  String? toDateStr;

  if (fromDate != null) {
    fromDateStr =
        "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
  }

  if (toDate != null) {
    toDateStr =
        "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
  }

  // Call the API with filter parameters and reset pagination
  await controller.refreshBookings(
    fromDate: fromDateStr,
    toDate: toDateStr,
    refNum:
        bookingRefController.text.isNotEmpty ? bookingRefController.text : null,
    txnStatus: pnrController.text.isNotEmpty ? pnrController.text : null,
    page: "1", // Reset to first page when applying filters
  );
}
