import 'package:flutter/material.dart';
import 'package:makeyourtripapp/features/support/show_support_answer_sheet.dart';

class GeneralBookingQueriesScreen extends StatefulWidget {
  const GeneralBookingQueriesScreen({super.key});

  @override
  State<GeneralBookingQueriesScreen> createState() => _GeneralBookingQueriesScreenState();
}

class _GeneralBookingQueriesScreenState extends State<GeneralBookingQueriesScreen> {
  final List<Map<String, dynamic>> _guideItems = [
    {
      'title': 'Cancellation of a train booking made through a service provider other than ConfirmTkt',
      'subTitle': 'Sorry! for cancellation in such cases, we recommend contacting the service provider through whom the booking was made',
    },
    {
      'title': 'Are Concessions Available on Tatkal Tickets?',
      'subTitle': 'The Tatkal scheme is designed for last- minute train booking, does not offer any concessions on ticket book under the quota',
    },
    {
      'title': 'Cancellation of an E-ticket offline from the reservation counters',
      'subTitle': 'Cancellation of an E-ticket is not possible offline form the reservation counter '
          'and can only be done online. Please login in to the app, Go to the My tripe section to initiate cancellation on your booking',
    },
    {
      'title': 'Maximum numbers of tickets that can be booked in a month (via IRCTC)',
      'subTitle': "can be booked in a month (via IRCTC) You can book 12 train tickets via ConfirmTkt in a month. In order to book up to 24 tickets, you need to link your Aadhaar with IRCTC. Follow these simple steps below to link your Aadhaar card with your IRCTC account: \n* Login to your IRCTC account on the official IRCTC website www.irctc.co.in by entering your User ID and Password \n* Under the 'My Profile' section, click on Aadhaar KYC \n* Here enter your Aadhaar number and then click on the 'Send OTP' option \n* You will now receive an OTP on your registered phone number \n* Enter this OTP and select 'Proceed'. Then, click on the verify option \n* Submit this OTP to initiate the process of KYC verification \n* Your Aadhaar will now be verified!",
    },
    {
      'title': 'Symbol Meanings in Train Bookings',
      'subTitle': 'Symbol Meanings in Train Bookings '
          '\n* WL- Waitlist Confirmation of seats is subject to availability. '
          '\n* NA- Not Available / Seats are not available '
          '\n* AVL- Available / shows the available seats* RAC- Reservation Against Cancellation Booking is confirmed, however, the seat allocation will be done once the final chart is prepared. RAC booking status assures you half a seat on the train.'
          '\n* CNF / Confirmed Confirmed (Coach/Berth number will be available after chart preparation)'
          '\n* PQWL- Pooled Quota Waiting List. The Pooled Quota is generally allotted for passengers traveling from the originating station to a station short of the terminating station, from an intermediate station to the terminating station, or between two intermediate stations.'
          '\n* TQWL- Tatkal Waiting List.'
          '\n* RLWL- Remote Location Waiting List (RLWL). It means a ticket is issued for intermediate stations (between the originating and * terminating stations) because usually, these are the most important towns or cities on that particular route.'
          '\n* CAN / MOD : Cancelled or Modified Passenger'
          '\n* GNWL : General Wait List'
          '\n* REGRET/WL : No More Booking Permitted'
          '\n* RELEASED : Ticket Not Cancelled but Alternative Accommodation Provided'
          '\n* WEBCAN : Railway Counter Ticket Passenger cancelled through internet and Refund not collected'
          '\n* WEBCANRF : Railway Counter Ticket Passenger cancelled through internet and Refund collected'
          '\n* RQWL : Roadside Quota Waitlist'
          '\n* DPWL : Duty Pass Waitlist',
    },
    {
      'title': 'Payment gateway charge on train booking',
      'subTitle': 'Gateway fee is the cost charged when you access the networks that handle the financial data processing of online purchases.',
    },
    {
      'title': 'Maximum number of people under a single PNR for Train booking',
      'subTitle': 'You can book tickets for a maximum of six (6) people under a single booking. However, for Tatkal booking you can only book a maximum of four (4) people under a single booking. This number includes children and senior citizens traveling together.',
    },
    {
      'title': 'Features of Tatkal bookings',
      'subTitle': 'Tatkal is a quota offered by the Indian Railways. Bookings under Tatkal are meant for last minute plans.Tatkal booking opens 24 hrs in advance, at 10 am for AC class and 11 AM for Non AC class. While booking through ConfirmTkt, bookings can only be made 30 minutes after the Tatkal booking window opens on IRCTC. You can also check tatkal availability for all trains.',
    },
    {
      'title': 'Booking Schedule for Tatkal Tickets via ConfirmTkt',
      'subTitle': 'Yes, you can book tatkal tickets via ConfirmTkt. However, the booking window opens 30 minutes after IRCTC, i.e., if bookings start on IRCTC at 10:00 AM, then you will be able to book via ConfirmTkt from 10:30 AM (for AC classes). For non-AC classes, you can book tickets from 11:30 AM.',
    },
    {
      'title': 'Boarding the train in case of Waitlist (WL) Ticket',
      'subTitle': 'You can only board the train when the ticket status is CNF (Confirmed) or RAC (reservation against cancellation). \n Note : In case of partial ticket confirmation (where multiple passengers are present and only few passengers end up with confirmed booking status post chart preparation), customers will be eligible to get only the confirmed seats during their train journey',
    },
    {
      'title': 'What is the meaning of PQWL, RLWL, GNWL in a railway waiting list?',
      'subTitle': 'CA Waiting List Ticket (WL) is issued when there are no more reserved/confirm seats available for booking. The Indian Railways has different quotas for each train, with a fixed number of reserved seats across various classes in each quota. Here are some of the common Waitlist abbreviations: '
          '\n1) GNWL (General Waiting List): A ticket with a GNWL is issued when the passengers source station is either the same as the trains source station or one of its nearby stations.'
          '\n--This quota has the highest number of seats on any train and the highest chance of confirmation at the time of chart preparation.'
          '\n2) PQWL (Pooled Quota Waiting List): Most trains have a defined pooled quota for passengers who begin their journey from the trains source station but get off at a station before its destination.'
          '\n--This has fewer seats as compared to GNWL, thus a lesser probability for confirmation.'
          '\n3) RLWL (Remote Location Waiting List): Most trains have significant stations along their route designated as Remote Locations, which mark the beginning of the RLWL quotas.'
          '\n-- This quota also has a fewer number of seats as compared to GNWL. thus a lesser probability for confirmation.'
          '\n3) RLWL (Remote Location Waiting List): Most trains have significant stations along their route designated as Remote Locations, which mark the beginning of the RLWL quotas.'
          '\n-- This quota also has a fewer number of seats as compared to GNWL.',
    },
    {
      'title': 'What is the meaning of RLGN, RSWL, RQWL, in a railway waiting list?',
      'subTitle': 'A Waiting List Ticket (WL) is issued when there are no more reserved seats available for booking.'
          '\n1) RLGN: Remote Location General Waiting List (RLGN) is issued when a user books a ticket that falls under the RLWL (Remote Location Waiting List) quota.'
          '\n---This means after the ticket is booked, RLWL gets renamed as RLGN.'
          '\n2) RSWL: Roadside Station Waiting List (RSWL) is issued when berths or seats are booked from the originating station for journeys to the roadside station, with no distance restrictions applicable.'
          '\n---This waiting list also has very less chances of confirmation.'
          '\n3) RQWL: Request Waiting List (RQWL) is issued when a ticket is booked from an intermediate station to another intermediate station.'
          '\n---If the ticket is not covered under the general quota, remote location quota, or pooled quota, it will be added to the Request Waiting List (RQWL).'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 8, 8),
          child: Text(
            'General Booking Queries',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
              height: 1.3,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Grey Divider line (matching the image)
            Container(
              height: 8,
              width: double.infinity,
              color: Colors.grey.shade100,
            ),

            // --- List of Queries ---
            Expanded(
              child: ListView.separated(
                itemCount: _guideItems.length,
                //   padding: const EdgeInsets.only(bottom: 20),
                separatorBuilder: (context, index) {
                  return Divider(
                    color: Colors.grey.shade400,
                    thickness: 1,
                    indent: 20, // Indent to align with text
                    endIndent: 20,
                  );
                },
                itemBuilder: (context, index) {
                  final item = _guideItems[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      // vertical: 8,
                    ),
                    title: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        item['title']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    onTap: () {
                      // Handle tap
                      showSupportAnswerSheet(
                        title: item['title']!,
                        description: item['subTitle']!,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
