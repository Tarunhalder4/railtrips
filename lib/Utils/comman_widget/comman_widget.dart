import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:makeyourtripapp/Controller/FlightController/user_profile_data_controller.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';
import '../../Constants/colors.dart';
import '../../Model/ResponseModel/pnr_details_model.dart';
import '../../Model/HotelModel/ResponseModel/hotel_booking_detail_response.dart';
import '../../NetWork/ApiCalling/user_account_api.dart';
import '../../Screens/Utills/UtillsFunction/utills.dart';
import '../../web_widget.dart';
import '../function.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';

void showLoginDialog(BuildContext context) {
  RxInt selectedTab = 0.obs;
  TextEditingController emailAndPhoneController = TextEditingController();
  RxString emailAndPhoneError = "".obs;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SizedBox(
            width: 455,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Tab Selection
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _tabButton("Mobile Number", 0, selectedTab),
                      _tabButton("Email Address", 1, selectedTab),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Mobile Number Input
                Obx(() => Align(
                      alignment: Alignment.centerLeft,
                      child: selectedTab == 0
                          ? Text("Mobile Number",
                              style: TextStyle(fontSize: 16))
                          : Text("Email Address",
                              style: TextStyle(fontSize: 16)),
                    )),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Obx(
                        () => TextField(
                          controller: emailAndPhoneController,
                          maxLength: selectedTab == 0 ? 10 : 50,
                          keyboardType: selectedTab == 0
                              ? TextInputType.number
                              : TextInputType.emailAddress,
                          inputFormatters: selectedTab == 0
                              ? [FilteringTextInputFormatter.digitsOnly]
                              : [],
                          // No restriction for email input
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                            hintText: selectedTab == 0
                                ? "Enter mobile number"
                                : "Enter Email Address",
                            errorText:
                                emailAndPhoneError.value.isNotEmpty
                                    ? emailAndPhoneError.value
                                    : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Continue Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redCA0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () async {
                      var value = selectedTab == 0
                          ? mobileValidation(
                              emailAndPhoneController.text, emailAndPhoneError)
                          : emailValidation(
                              emailAndPhoneController.text, emailAndPhoneError);

                      if (value) {
                        Center(
                          child: SizedBox(
                            width: 50, // Set a width
                            height: 50, // Set a height
                            child: CircularProgressIndicator(),
                          ),
                        );

                        var response = await UserAccountApi.sendOTP(
                            selectedTab == 0 ? "mobile" : "email",
                            emailAndPhoneController.value.text);

                        String status = response["Status"];
                        // String message = response["ErrorMsg"]; // Unused variable

                        if (status == "1") {
                          Navigator.pop(context);
                          showOtpDialog(
                              context,
                              selectedTab == 0
                                  ? "Mobile Number"
                                  : "Email Address",
                              emailAndPhoneController.value.text);
                        }
                      }
                    },
                    child: Text("CONTINUE",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
                SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redCA0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("CANCEL",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _tabButton(String text, int index, RxInt selectedTab) {
  return Expanded(
    child: GestureDetector(
        onTap: () => {selectedTab.value = index},
        child: Obx(
          () => Container(
            padding: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selectedTab == index ? redCA0 : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                color: selectedTab == index ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        )),
  );
}

void showOtpDialog(BuildContext context, String type, String mobileOrEmail) {
  TextEditingController OTPController = TextEditingController();
  RxString OTPError = "".obs;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SizedBox(
            width: 455,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Tab Selection
                TextWidget("$type OTP verification",
                    fontSize: 20, color: Colors.black, bold: true),
                SizedBox(height: 20),
                Obx(
                  () => TextField(
                    controller: OTPController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      hintText: "Enter $type OTP",
                      errorText: OTPError.value.isNotEmpty
                          ? OTPError.value
                          : null,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Continue Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redCA0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () async {
                      CircularProgressIndicator();

                      Future<Map<String, dynamic>>? verifyResponse;
                      if (type == "Email Address") {
                        verifyResponse = UserAccountApi.verifyOTP(
                            "email", mobileOrEmail, OTPController.value.text);
                      } else if (type == "Mobile Number") {
                        verifyResponse = UserAccountApi.verifyOTP(
                            "mobile", mobileOrEmail, OTPController.value.text);
                      }

                      Map<String, dynamic>? message =
                          await verifyResponse; // Await the future

                      if (message?["Status"] == "1") {
                        Future<Map<String, dynamic>?> customerProfileResponse =
                            UserAccountApi.customerProfile(message?["user_id"]);
                        Map<String, dynamic>? profileResponse =
                            await customerProfileResponse;

                        if (profileResponse?["Status"] == "1") {
                          SharedPref.saveUserData(profileResponse!);
                          UserProfileDataController userProfileController;

                          // Controller is always initialized in main.dart
                            userProfileController =
                                Get.find<UserProfileDataController>();

                          userProfileController
                              .updateFromResponse(profileResponse);

                          Navigator.pop(context);
                        } else {
                          Fluttertoast.showToast(
                              msg: profileResponse?["ErrorMsg"]);
                        }
                      }

                      // AlertDialog(
                      //   title: Text("---- Login ----"),
                      //   content: Text("${message?["ErrorMsg"]}"),
                      //   actions: [
                      //     TextButton(
                      //       onPressed: () => Navigator.pop(context),
                      //       child: Text("OK"),
                      //     ),
                      //   ],
                      // );
                    },
                    child: Text("LOGIN",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
                SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redCA0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("CANCEL",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class FileSaver {
  static const platform = MethodChannel('com.tarun.flutter/save_pdf');

  static Future<void> savePdfToDownloads(
      String fileName, Uint8List bytes) async {
    await platform.invokeMethod('savePdfToDownloads', {
      'fileName': fileName,
      'bytes': bytes,
    });
  }
}

Future<void> downloadTicket(FlightItinerary flightItinerary) async {
  final pdf = pw.Document();
  final notoFont =
      pw.Font.ttf(await rootBundle.load('assets/fonts/lato.regular.ttf'));
  final mainFont =
      pw.Font.ttf(await rootBundle.load("assets/fonts/Poppins-Bold.ttf"));
  final logoImage = pw.MemoryImage(
    (await rootBundle.load('assets/images/flight_between.png'))
        .buffer
        .asUint8List(),
  );
  pdf.addPage(
    pw.Page(
      // pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Container(
          width: double.infinity,
          height: double.infinity,
          // padding: const pw.EdgeInsets.all(4),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header Info
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text("Flight Ticket", style: pw.TextStyle(fontSize: 16)),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text("Booking ID: ${flightItinerary.bookingId}",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text(
                          "Booked on: ${formatDateTime(flightItinerary.lastTicketDate ?? "")}"),
                      pw.Text("Agency: GLOBAL TRAVEL SERVICES"),
                      pw.Text("Email: acvishva.team@gmail.com"),
                      pw.Text("Mobile: 8016617532"),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 16),
              // Route & Date

              ...flightItinerary.segments?.map((segment) {
                    return pw.Row(
                      children: [
                        pw.Text(
                          "${segment.origin?.airport?.cityName ?? ''} (${segment.origin?.airport?.countryName ?? ''})",
                          style: pw.TextStyle(font: mainFont, fontSize: 20),
                        ),
                        pw.SizedBox(width: 16),
                        pw.Image(logoImage, width: 80, height: 30),
                        pw.SizedBox(width: 16),
                        pw.Text(
                          "${segment.destination?.airport?.cityName ?? ''} (${segment.destination?.airport?.countryName ?? ''})",
                          style: pw.TextStyle(font: mainFont, fontSize: 20),
                        ),
                      ],
                    );
                  }).toList() ??
                  [],

              //pw.Text("Tuesday, February 04, 2025"),
              pw.Text(
                formatFullDate(
                    flightItinerary.segments?.first.origin?.depTime ?? ""),
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 8),
              pw.Text("PNR: ${flightItinerary.pNR}",
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),

              pw.SizedBox(height: 12),

              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: flightItinerary.segments?.map((segment) {
                      final origin = segment.origin?.airport;
                      final destination = segment.destination?.airport;
                      final depTime = segment.origin?.depTime;
                      final arrTime = segment.destination?.arrTime;

                      final depDate = depTime != null
                          ? DateFormat('EEE dd-MMM-yyyy')
                              .format(DateTime.parse(depTime))
                          : '';
                      final arrDate = arrTime != null
                          ? DateFormat('EEE dd-MMM-yyyy')
                              .format(DateTime.parse(arrTime))
                          : '';

                      final depTimeOnly = depTime != null
                          ? DateFormat('HH:mm').format(DateTime.parse(depTime))
                          : '';
                      final arrTimeOnly = arrTime != null
                          ? DateFormat('HH:mm').format(DateTime.parse(arrTime))
                          : '';

                      return pw.Container(
                        margin: const pw.EdgeInsets.only(bottom: 8),
                        padding: const pw.EdgeInsets.all(8),
                        decoration: pw.BoxDecoration(
                          border:
                              pw.Border.all(color: PdfColors.blue, width: 1),
                          borderRadius: pw.BorderRadius.circular(4),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "${segment.airline?.airlineName ?? ''} ${segment.airline?.flightNumber ?? ''}, Craft: ${segment.craft ?? ''}",
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                                "(Operated by: ${segment.airline?.airlineCode ?? ''})"),
                            pw.SizedBox(height: 4),
                            pw.Row(
                              mainAxisAlignment:
                                  pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Column(children: [
                                  pw.Text(depDate),
                                  pw.Text(
                                      "${origin?.cityCode ?? ''} $depTimeOnly",
                                      style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold)),
                                  pw.Text("${origin?.airportName ?? ''}"),
                                ]),
                                pw.Column(children: [
                                  pw.Text("Duration"),
                                  pw.Text(
                                      "${(segment.duration! ~/ 60).toString().padLeft(2, '0')}H:${(segment.duration! % 60).toString().padLeft(2, '0')}M"),
                                ]),
                                pw.Column(children: [
                                  pw.Text(arrDate),
                                  pw.Text(
                                      "${destination?.cityCode ?? ''} $arrTimeOnly",
                                      style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold)),
                                  pw.Text("${destination?.airportName ?? ''}"),
                                ]),
                              ],
                            ),
                            pw.SizedBox(height: 4),
                            pw.Text(
                                "Baggage: ${segment.baggage ?? '15KG'} | Cabin: ${segment.cabinBaggage ?? '7KG'} | Class: Economy"),
                          ],
                        ),
                      );
                    }).toList() ??
                    [],
              ),

              pw.SizedBox(height: 16),

              // Traveller Details Table
              pw.Text("Traveller Details",
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.TableHelper.fromTextArray(
                headers: [
                  'Passenger',
                  'Airline PNR',
                  'Ticket No',
                  'Insurance',
                  'Seat',
                  'Meal',
                  'Baggage',
                  'Status'
                ],
                // data: [
                //   ['Mrs Vinodini Barman', 'PUNHWI', 'Not Confirmed', '-', '-', '-', '-', ''],
                // ],

                data: flightItinerary.passenger?.map((p) {
                      return [
                        "${p.title ?? ''} ${p.firstName ?? ''} ${p.lastName ?? ''}",
                        p.ticket?.validatingAirline ?? '',
                        p.ticket?.ticketNumber ?? 'Not Confirmed',
                        '-',
                        p.segmentAdditionalInfo?.firstOrNull?.seat ?? '-',
                        p.segmentAdditionalInfo?.firstOrNull?.meal ?? '-',
                        p.segmentAdditionalInfo?.firstOrNull?.baggage ?? '-',
                        p.ticket?.status ?? '',
                      ];
                    }).toList() ??
                    [],

                border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey),
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
                cellPadding: const pw.EdgeInsets.all(4),
              ),

              pw.SizedBox(height: 20),
              pw.Center(
                  child:
                      pw.Text("Thank you for booking with tourquest.travel")),

              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Title
                  pw.Text("Fare Summary",
                      style: pw.TextStyle(
                          fontSize: 16, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),

                  // Payment message
                  pw.Text(
                    "Thank you for making the payment of \u20B9 6456. Fare detail are mentioned below",
                    style: pw.TextStyle(fontSize: 12, font: notoFont),
                  ),
                  pw.SizedBox(height: 10),

                  pw.TableHelper.fromTextArray(
                    headers: ['Fare Details', 'Amount \u20B9'],
                    data: [
                      [
                        'Basic Fare',
                        '\u20B9 ${flightItinerary.fare?.baseFare ?? 0}'
                      ],
                      ['Taxes', '\u20B9 ${flightItinerary.fare?.tax ?? 0}'],
                      ['K3', '\u20B9 ${flightItinerary.fare?.yQTax ?? 0}'],
                      [
                        'Discount',
                        '\u20B9 ${flightItinerary.fare?.discount?.toStringAsFixed(2) ?? "0.00"}'
                      ],
                      [
                        'Total',
                        '\u20B9 ${flightItinerary.fare?.offeredFare?.toStringAsFixed(2) ?? "0.00"}'
                      ],
                    ],
                    headerStyle: pw.TextStyle(
                        font: notoFont, fontWeight: pw.FontWeight.bold),
                    cellStyle: pw.TextStyle(
                        font: notoFont, fontWeight: pw.FontWeight.bold),
                    headerDecoration:
                        pw.BoxDecoration(color: PdfColors.grey200),
                    cellPadding: const pw.EdgeInsets.all(8),
                    border:
                        pw.TableBorder.all(width: 0.5, color: PdfColors.grey),
                  ),

                  pw.SizedBox(height: 12),

                  // Footer note with icon
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      // pw.Text("📄 ", style: pw.TextStyle(fontSize: 12)), // fallback font needed if icon not visible
                      pw.Expanded(
                        child: pw.Text(
                          "You can always view, change or cancel your booking online at: tourquest.travel (https://tourquest.travel)",
                          style: pw.TextStyle(
                              fontSize: 10, fontWeight: pw.FontWeight.bold),
                        ),
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        );
      },
    ),
  );

  final Uint8List pdfBytes = await pdf.save();

  await FileSaver.savePdfToDownloads("example.pdf", pdfBytes);
  Fluttertoast.showToast(msg: "Ticket Download successfully");
}

// New download function for the new response format
Future<void> downloadTicketNew(
    NewBookingResponse bookingData, bool isBus) async {
  final pdf = pw.Document();
  final notoFont =
      pw.Font.ttf(await rootBundle.load('assets/fonts/lato.regular.ttf'));

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Container(
          width: double.infinity,
          height: double.infinity,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header Info
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(isBus ? "Bus Ticket" : "Flight Ticket",
                      style: pw.TextStyle(fontSize: 16)),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text("Booking ID: ${bookingData.bookingId ?? ""}",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text("PNR: ${bookingData.pnr ?? ""}",
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blue700)),
                      pw.Text(
                          "Booked on: ${formatNewDateTime(bookingData.bookingDate ?? "")}"),
                      pw.Text("Agency: GLOBAL TRAVEL SERVICES"),
                      pw.Text("Email: acvishva.team@gmail.com"),
                      pw.Text("Mobile: 8016617532"),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 16),

              // Route & Date
              ...bookingData.segments?.map((segment) {
                    return pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // Route Header
                        pw.Container(
                          width: double.infinity,
                          padding: const pw.EdgeInsets.all(12),
                          decoration: pw.BoxDecoration(
                            color:
                                isBus ? PdfColors.orange50 : PdfColors.grey100,
                            border: pw.Border.all(
                                color: isBus
                                    ? PdfColors.orange300
                                    : PdfColors.grey300),
                          ),
                          child: pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    "${bookingData.origin ?? ""} → ${bookingData.destination ?? ""}",
                                    style: pw.TextStyle(
                                        fontWeight: pw.FontWeight.bold,
                                        fontSize: 14,
                                        font: notoFont),
                                  ),
                                  pw.Text("${segment.operator ?? ""}",
                                      style: pw.TextStyle(
                                          fontSize: 12,
                                          color: PdfColors.grey700)),
                                ],
                              ),
                              pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.end,
                                children: [
                                  pw.Text("${segment.sector ?? ""}",
                                      style: pw.TextStyle(
                                          fontWeight: pw.FontWeight.bold,
                                          fontSize: 14)),
                                  pw.Text(
                                      isBus
                                          ? "Type: ${segment.classType ?? ""}"
                                          : "Class: ${segment.classType ?? ""}",
                                      style: pw.TextStyle(
                                          fontSize: 12,
                                          color: PdfColors.grey700)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 12),

                        // Flight Details
                        pw.Container(
                          width: double.infinity,
                          padding: const pw.EdgeInsets.all(12),
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(color: PdfColors.grey300),
                          ),
                          child: pw.Column(
                            children: [
                              // Departure and Arrival
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Expanded(
                                    flex: 2,
                                    child: pw.Column(
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Text(
                                            isBus ? "BOARDING" : "DEPARTURE",
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.grey600)),
                                        pw.Text(
                                            "${formatNewDateTime(segment.pickupTime ?? "")}",
                                            style: pw.TextStyle(
                                                fontWeight: pw.FontWeight.bold,
                                                fontSize: 14)),
                                        pw.SizedBox(height: 4),
                                        pw.Text(segment.origin ?? "",
                                            style: pw.TextStyle(fontSize: 10),
                                            maxLines: 3),
                                      ],
                                    ),
                                  ),
                                  pw.Expanded(
                                    flex: 1,
                                    child: pw.Column(
                                      children: [
                                        pw.Text("${segment.duration ?? ""}",
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.grey600)),
                                        pw.SizedBox(height: 4),
                                        pw.Container(
                                          width: 60,
                                          height: 1,
                                          color: PdfColors.grey400,
                                        ),
                                        pw.SizedBox(height: 4),
                                        pw.Text("Direct",
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.grey600)),
                                      ],
                                    ),
                                  ),
                                  pw.Expanded(
                                    flex: 2,
                                    child: pw.Column(
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.end,
                                      children: [
                                        pw.Text(isBus ? "DROPPING" : "ARRIVAL",
                                            style: pw.TextStyle(
                                                fontSize: 10,
                                                color: PdfColors.grey600)),
                                        pw.Text(
                                            "${formatNewDateTime(segment.dropTime ?? "")}",
                                            style: pw.TextStyle(
                                                fontWeight: pw.FontWeight.bold,
                                                fontSize: 14)),
                                        pw.SizedBox(height: 4),
                                        pw.Text(segment.destination ?? "",
                                            style: pw.TextStyle(fontSize: 10),
                                            maxLines: 3,
                                            textAlign: pw.TextAlign.right),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 12),
                      ],
                    );
                  }).toList() ??
                  [],

              pw.SizedBox(height: 16),

              // Passenger Details
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("PASSENGER DETAILS",
                        style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold, fontSize: 12)),
                    pw.SizedBox(height: 8),
                    pw.Table(
                      columnWidths: {
                        0: pw.FlexColumnWidth(3), // Name column - wider
                        1: pw.FlexColumnWidth(1), // Type column
                        2: pw.FlexColumnWidth(1), // Gender column
                        3: pw.FlexColumnWidth(1), // Seat column
                      },
                      children: [
                        pw.TableRow(
                          decoration:
                              pw.BoxDecoration(color: PdfColors.grey200),
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text("Name",
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 9)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text("Type",
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 9)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text("Gender",
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 9)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text("Seat",
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 9)),
                            ),
                          ],
                        ),
                        ...bookingData.passengers?.map((passenger) {
                              return pw.TableRow(
                                children: [
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.all(6),
                                    child: pw.Text(
                                        "${passenger.title ?? ""} ${passenger.firstName ?? ""} ${passenger.lastName ?? ""}",
                                        style: pw.TextStyle(fontSize: 9),
                                        maxLines: 1),
                                  ),
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.all(6),
                                    child: pw.Text(passenger.paxType ?? "",
                                        style: pw.TextStyle(fontSize: 9)),
                                  ),
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.all(6),
                                    child: pw.Text(passenger.gender ?? "",
                                        style: pw.TextStyle(fontSize: 9)),
                                  ),
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.all(6),
                                    child: pw.Text(passenger.seatNo ?? "",
                                        style: pw.TextStyle(fontSize: 9)),
                                  ),
                                ],
                              );
                            }).toList() ??
                            [],
                      ],
                      border:
                          pw.TableBorder.all(width: 0.5, color: PdfColors.grey),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 16),

              // Fare Details
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("FARE DETAILS",
                        style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold, fontSize: 12)),
                    pw.SizedBox(height: 8),
                    pw.Table(
                      children: [
                        pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text("Base Fare:",
                                  style: pw.TextStyle(fontSize: 10)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  "\u20B9${bookingData.baseFare ?? "0"}",
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.bold,
                                      font: notoFont)),
                            ),
                          ],
                        ),
                        pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text("Taxes & Fees:",
                                  style: pw.TextStyle(fontSize: 10)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  " \u20B9 ${bookingData.tax ?? "0"}",
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.bold,
                                      font: notoFont)),
                            ),
                          ],
                        ),
                        pw.TableRow(
                          decoration:
                              pw.BoxDecoration(color: PdfColors.grey100),
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text("Total Amount:",
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.bold,
                                      font: notoFont)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  "\u20B9${bookingData.debitAmount ?? "0"}",
                                  style: pw.TextStyle(
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold,
                                      font: notoFont)),
                            ),
                          ],
                        ),
                      ],
                      border:
                          pw.TableBorder.all(width: 0.5, color: PdfColors.grey),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 12),

              // Important Information
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: isBus ? PdfColors.orange50 : PdfColors.yellow50,
                  border: pw.Border.all(
                      color: isBus ? PdfColors.orange200 : PdfColors.yellow200),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("IMPORTANT INFORMATION",
                        style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 12,
                            color: isBus
                                ? PdfColors.orange800
                                : PdfColors.orange800)),
                    pw.SizedBox(height: 8),
                    if (isBus) ...[
                      pw.Text(
                          "\u2022 Please arrive at the bus stand at least 30 minutes before departure",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      pw.Text(
                          "\u2022 Carry a valid ID proof and this ticket for boarding",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      pw.Text(
                          "\u2022 Boarding Point: ${bookingData.segments?.isNotEmpty == true ? bookingData.segments!.first.origin ?? "Check booking details" : "Check booking details"}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      pw.Text(
                          "\u2022 Dropping Point: ${bookingData.segments?.isNotEmpty == true ? bookingData.segments!.first.destination ?? "Check booking details" : "Check booking details"}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                    ] else ...[
                      pw.Text(
                          "\u2022 Please arrive at the airport at least 2 hours before departure",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      pw.Text(
                          "\u2022 Carry a valid ID proof and this ticket for check-in",
                          style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      if (bookingData.segments?.isNotEmpty == true) ...[
                        pw.Text(
                            "\u2022 Baggage: ${bookingData.segments!.first.baggage ?? "Check with airline"}",
                            style: pw.TextStyle(fontSize: 10, font: notoFont)),
                      ],
                    ],
                    pw.Text("\u2022 PNR: ${bookingData.pnr ?? ""}",
                        style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont)),
                    pw.Text(
                        "\u2022 Booking Status: ${bookingData.bookingStatus ?? ""}",
                        style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont)),
                  ],
                ),
              ),

              pw.SizedBox(height: 12),

              // Footer note
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      "You can always view, change or cancel your booking online at: tourquest.travel (https://tourquest.travel)",
                      style: pw.TextStyle(
                          fontSize: 10, fontWeight: pw.FontWeight.bold),
                    ),
                  )
                ],
              )
            ],
          ),
        );
      },
    ),
  );

  final Uint8List pdfBytes = await pdf.save();
  await FileSaver.savePdfToDownloads(
      "${isBus ? "bus" : "flight"}_ticket_${bookingData.bookingId ?? "ticket"}.pdf",
      pdfBytes);
  Fluttertoast.showToast(
      msg: "${isBus ? "Bus" : "Flight"} Ticket Downloaded successfully");
}

// Hotel Voucher Download Function
Future<void> downloadHotelVoucher(
    HotelBookingDetailResponse bookingData) async
{
  final pdf = pw.Document();
  final notoFont =
      pw.Font.ttf(await rootBundle.load('assets/fonts/lato.regular.ttf'));

  final result = bookingData.getBookingDetailResult;
  if (result == null) {
    Fluttertoast.showToast(msg: "Hotel booking details not available");
    return;
  }

  // Helper function to format date
  String formatHotelDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  // Helper function to format date with time
  String formatHotelDateTime(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd-MMM-yyyy hh:mm a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Container(
          width: double.infinity,
          height: double.infinity,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Title
              pw.Center(
                child: pw.Text(
                  "Hotel Voucher",
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    font: notoFont,
                  ),
                ),
              ),
              pw.SizedBox(height: 16),

              // Header Row with Booking Status Table
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Booking Information
                  pw.Expanded(
                    flex: 2,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Booking Information",
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont,
                          ),
                        ),
                        pw.SizedBox(height: 8),
                        pw.Text(
                          "Booking ID: ${result.bookingId ?? 'N/A'}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        pw.Text(
                          "Booked on: ${formatHotelDateTime(result.bookingDate)}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        pw.Text(
                          "Agency Name: ${SharedPref.agentId}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        pw.Text(
                          "Email: acvishva.team@gmail.com",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        pw.Text(
                          "Mobile: 8016617532",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                      ],
                    ),
                  ),
                  // Status Table
                  pw.Expanded(
                    flex: 1,
                    child: pw.Container(
                      padding: const pw.EdgeInsets.all(8),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Table(
                        columnWidths: {
                          0: pw.FlexColumnWidth(1),
                          1: pw.FlexColumnWidth(1.5),
                        },
                        children: [
                          pw.TableRow(
                            children: [
                              pw.Padding(
                                padding: const pw.EdgeInsets.all(4),
                                child: pw.Text(
                                  "Status:",
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    fontWeight: pw.FontWeight.bold,
                                    font: notoFont,
                                  ),
                                ),
                              ),
                              pw.Padding(
                                padding: const pw.EdgeInsets.all(4),
                                child: pw.Text(
                                  result.hotelBookingStatus ?? 'N/A',
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    font: notoFont,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.TableRow(
                            children: [
                              pw.Padding(
                                padding: const pw.EdgeInsets.all(4),
                                child: pw.Text(
                                  "Voucher Status:",
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    fontWeight: pw.FontWeight.bold,
                                    font: notoFont,
                                  ),
                                ),
                              ),
                              pw.Padding(
                                padding: const pw.EdgeInsets.all(4),
                                child: pw.Text(
                                  result.voucherStatus == true ? "true" : "false",
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    font: notoFont,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        border: pw.TableBorder.all(
                          width: 0.5,
                          color: PdfColors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 16),

              // Hotel and Stay Details
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColors.purple50,
                  border: pw.Border.all(color: PdfColors.purple300),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Hotel and Stay Details",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        font: notoFont,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      result.hotelName ?? 'Hotel Name',
                      style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        font: notoFont,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      "${result.addressLine1 ?? ''}${result.addressLine2 != null ? ', ${result.addressLine2}' : ''}${result.city != null ? ', ${result.city}' : ''}${result.countryCode != null ? ', ${result.countryCode}' : ''}",
                      style: pw.TextStyle(fontSize: 10, font: notoFont),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Text(
                          "Rating: ",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        pw.SizedBox(width: 8),
                        pw.Text(
                          List.generate(result.starRating ?? 0, (index) => '*').join(''),
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.amber,
                            font: notoFont,
                          ),
                        ),
                        pw.SizedBox(width: 8),
                        if (result.starRating != null && result.starRating! > 0) ...[
                          pw.SizedBox(width: 4),
                          pw.Text(
                            "(${result.starRating} Star${result.starRating != 1 ? 's' : ''})",
                            style: pw.TextStyle(
                              fontSize: 10,
                              font: notoFont,
                            ),
                          ),
                        ],
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "CheckInDate:",
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                                font: notoFont,
                              ),
                            ),
                            pw.Text(
                              formatHotelDate(result.checkInDate),
                              style: pw.TextStyle(fontSize: 10, font: notoFont),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "CheckOutDate:",
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                                font: notoFont,
                              ),
                            ),
                            pw.Text(
                              formatHotelDate(result.checkOutDate),
                              style: pw.TextStyle(fontSize: 10, font: notoFont),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "ConfirmationNo:",
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                                font: notoFont,
                              ),
                            ),
                            pw.Text(
                              result.confirmationNo ?? 'N/A',
                              style: pw.TextStyle(fontSize: 10, font: notoFont),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "NoOfRooms:",
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                                font: notoFont,
                              ),
                            ),
                            pw.Text(
                              "${result.noOfRooms ?? 0}",
                              style: pw.TextStyle(fontSize: 10, font: notoFont),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 12),

              // Room Details
              if (result.rooms != null && result.rooms!.isNotEmpty)
                ...result.rooms!.asMap().entries.map((entry) {
                  final room = entry.value;
                  final index = entry.key;
                  return pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 12),
                    padding: const pw.EdgeInsets.all(12),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Room ${room.roomIndex ?? index + 1}",
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont,
                          ),
                        ),
                        pw.SizedBox(height: 8),
                        pw.Text(
                          "RoomType: ${room.roomTypeName ?? 'N/A'}",
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                        if (room.hotelPassenger != null &&
                            room.hotelPassenger!.isNotEmpty) ...[
                          pw.SizedBox(height: 8),
                          pw.Text(
                            "Guest Details",
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                              font: notoFont,
                            ),
                          ),
                          pw.SizedBox(height: 4),
                          ...room.hotelPassenger!.map((passenger) {
                            return pw.Container(
                              margin: const pw.EdgeInsets.only(bottom: 4),
                              child: pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    "Guest: ${passenger.title ?? ''} ${passenger.firstName ?? ''} ${passenger.lastName ?? ''}",
                                    style: pw.TextStyle(fontSize: 9, font: notoFont),
                                  ),
                                  pw.Text(
                                    "Type: ${passenger.paxType == 1 ? 'Adult' : 'Child'}${passenger.leadPassenger == true ? ', Lead Pax: true' : ''}",
                                    style: pw.TextStyle(fontSize: 9, font: notoFont),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ],
                    ),
                  );
                }).toList(),

              pw.SizedBox(height: 12),

              // Inclusion
              if (result.rooms != null && result.rooms!.isNotEmpty)
                ...result.rooms!.map((room) {
                  if (room.inclusion == null || room.inclusion!.isEmpty) {
                    return pw.SizedBox.shrink();
                  }
                  return pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 8),
                    padding: const pw.EdgeInsets.all(12),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Inclusion",
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          room.inclusion!,
                          style: pw.TextStyle(fontSize: 10, font: notoFont),
                        ),
                      ],
                    ),
                  );
                }).toList(),

              pw.SizedBox(height: 12),

              // Cancellation Policy
              if (result.rooms != null && result.rooms!.isNotEmpty)
                ...result.rooms!.map((room) {
                  if (room.cancelPolicies == null ||
                      room.cancelPolicies!.isEmpty) {
                    return pw.SizedBox.shrink();
                  }
                  return pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 8),
                    padding: const pw.EdgeInsets.all(12),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.red50,
                      border: pw.Border.all(color: PdfColors.red200),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Cancellation Policy",
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            font: notoFont,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        ...room.cancelPolicies!.map((policy) {
                          return pw.Text(
                            "${policy.cancellationCharge}${policy.chargeType == 1 ? policy.currency : '%'} of total amount will be charged, If cancelled between ${formatHotelDate(policy.fromDate)} and ${formatHotelDate(policy.toDate)}.",
                            style: pw.TextStyle(fontSize: 9, font: notoFont),
                          );
                        }),
                      ],
                    ),
                  );
                }).toList(),

              pw.SizedBox(height: 12),

              // Fare Summary
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Fare Summary",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        font: notoFont,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      "Thank you for making the payment of ₹ ${result.invoiceAmount ?? 0}. Fare detail are mentioned below",
                      style: pw.TextStyle(fontSize: 10, font: notoFont),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Table(
                      columnWidths: {
                        0: pw.FlexColumnWidth(2),
                        1: pw.FlexColumnWidth(1),
                      },
                      children: [
                        pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "Net Amount:",
                                style: pw.TextStyle(fontSize: 10, font: notoFont),
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "₹ ${result.netAmount?.toStringAsFixed(2) ?? '0.00'}",
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  fontWeight: pw.FontWeight.bold,
                                  font: notoFont,
                                ),
                              ),
                            ),
                          ],
                        ),
                        pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "Tax:",
                                style: pw.TextStyle(fontSize: 10, font: notoFont),
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "₹ ${result.netTax?.toStringAsFixed(2) ?? '0.00'}",
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  fontWeight: pw.FontWeight.bold,
                                  font: notoFont,
                                ),
                              ),
                            ),
                          ],
                        ),
                        pw.TableRow(
                          decoration: pw.BoxDecoration(color: PdfColors.grey100),
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "Total Invoice Amount:",
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  fontWeight: pw.FontWeight.bold,
                                  font: notoFont,
                                ),
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                "₹ ${result.invoiceAmount?.toStringAsFixed(2) ?? '0.00'}",
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  font: notoFont,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      border: pw.TableBorder.all(
                        width: 0.5,
                        color: PdfColors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 12),

              // Hotel Policy Detail
              if (result.hotelPolicyDetail != null &&
                  result.hotelPolicyDetail.toString().isNotEmpty)
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(12),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "Hotel Policy Detail",
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          font: notoFont,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        result.hotelPolicyDetail.toString(),
                        style: pw.TextStyle(fontSize: 10, font: notoFont),
                      ),
                    ],
                  ),
                ),

              pw.SizedBox(height: 12),

              // Footer note
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      "You can always view, change or cancel your booking online at: tourquest.travel (https://tourquest.travel)",
                      style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                        font: notoFont,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        );
      },
    ),
  );

  final Uint8List pdfBytes = await pdf.save();
  await FileSaver.savePdfToDownloads(
      "hotel-voucher_${result.bookingId ?? "voucher"}.pdf", pdfBytes);
  Fluttertoast.showToast(msg: "Hotel Voucher Downloaded successfully");
}

void showErrorToast(String massage) {
  Get.snackbar(
    'Oops Error!',
    massage,
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.red.shade800,
    colorText: Colors.white,
  );
}

Future<void> showErrorDialog(
  BuildContext context, {
  String title = 'Error',
  required String message,
  VoidCallback? onRetry,
  String? details, // optional: show raw error details / stacktrace
}) {
  return showDialog(
    context: context,
    barrierDismissible: false, // user must tap button
    builder: (ctx) {
      return _ErrorDialog(
        title: title,
        message: message,
        onRetry: onRetry,
        details: details,
      );
    },
  );
}

class _ErrorDialog extends StatefulWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String? details;

  const _ErrorDialog({
    Key? key,
    required this.title,
    required this.message,
    this.onRetry,
    this.details,
  }) : super(key: key);

  @override
  State<_ErrorDialog> createState() => _ErrorDialogState();
}

class _ErrorDialogState extends State<_ErrorDialog> {
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
          const SizedBox(width: 8),
          Expanded(child: Text(widget.title)),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.message),
            if (widget.details != null) ...[
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => setState(() => _showDetails = !_showDetails),
                child: Row(
                  children: [
                    Text(
                      _showDetails ? 'Hide details' : 'Show details',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(_showDetails ? Icons.expand_less : Icons.expand_more,
                        size: 18, color: Theme.of(context).colorScheme.primary),
                  ],
                ),
              ),
              if (_showDetails) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white10
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SelectableText(
                    widget.details!,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: "mflsdmlf"));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Copied details to clipboard')),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 16),
                      label: const Text('Copy'),
                    ),
                  ],
                )
              ]
            ]
          ],
        ),
      ),
      actions: [
        if (widget.onRetry != null)
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              widget.onRetry?.call();
            },
            child: const Text('Retry'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
