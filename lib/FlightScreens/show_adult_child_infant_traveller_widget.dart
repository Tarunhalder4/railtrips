import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../Model/RequestModel/book_lcc_request.dart';
import '../Model/ResponseModel/fare_quote_response.dart' as FareQuote;
import 'add_traveller_screen.dart'; // import your screen

class ShowAdultChildInfantTravellerWidget extends StatelessWidget {
//  final RxList<Passenger> users;
  final RxList<Passenger> adults;
  final RxList<Passenger> children;
  final RxList<Passenger> infants;
  final int travellerCount;
  final String travellerType;
  final FareQuote.Results fareQuoteResults;

  const ShowAdultChildInfantTravellerWidget(
      {super.key,
      //  required this.users,
      required this.adults,
      required this.children,
      required this.infants,
      required this.travellerCount,
      required this.travellerType,
      required this.fareQuoteResults});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Title Row
        Row(
          children: [
            const Icon(Icons.person, size: 36, color: Colors.blueAccent),
            const SizedBox(width: 8),
            if (travellerType == "adult")
              const Text(
                'ADULT (12 yrs+)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            if (travellerType == "child")
              const Text(
                'child (2-12 yrs)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            if (travellerType == "infant")
              const Text(
                'Infant (15 days - 2yrs)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            const Spacer(),
            if (travellerType == "adult")
              Obx(() => Text(
                    //  '${users.where((u) => u.isChecked).length}/${users.length} added',
                    '${adults.where((u) => u.isChecked).length}/$travellerCount added',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  )),
            if (travellerType == "child")
              Obx(() => Text(
                    //  '${users.where((u) => u.isChecked).length}/${users.length} added',
                    '${children.where((u) => u.isChecked).length}/$travellerCount added',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  )),
            if (travellerType == "infant")
              Obx(() => Text(
                    //  '${users.where((u) => u.isChecked).length}/${users.length} added',
                    '${infants.where((u) => u.isChecked).length}/$travellerCount added',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  )),
          ],
        ),

        const SizedBox(height: 8),

        /// List of users
        if (travellerType == "adult")
          TravellerListWidget(
            users: adults,
            travellerType: "adult",
            fareQuoteResults: fareQuoteResults,
          ),
        if (travellerType == "child")
          TravellerListWidget(
            users: children,
            travellerType: "child",
            fareQuoteResults: fareQuoteResults,
          ),
        if (travellerType == "infant")
          TravellerListWidget(
            users: infants,
            travellerType: "infant",
            fareQuoteResults: fareQuoteResults,
          ),

        /// Add New Button
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () async {
            if (travellerType == "adult" && adults.length >= travellerCount) {
              Fluttertoast.showToast(msg: "Only add $travellerCount adult");
              return;
            }

            if (travellerType == "child" && children.length >= travellerCount) {
              Fluttertoast.showToast(msg: "Only add $travellerCount child");
              return;
            }

            if (travellerType == "infant" && infants.length >= travellerCount) {
              Fluttertoast.showToast(msg: "Only add $travellerCount infant");
              return;
            }

            print("tarun goOn}");
            var result = await Get.to(() => AddTravellerFlightScreen(
                  null,
                  travellerType: travellerType,
                  fareQuoteResults: fareQuoteResults,
                ));
            print("tarun calling4");
            if (result != null && result is Passenger) {
              print("tarun ${result.isBlank}");
              if (travellerType == "adult") {
                // print("tarun ${result.isBlank}");
                print("tarun calling1");
                adults.add(result);
                adults.refresh();
              } else if (travellerType == "child") {
                print("tarun calling2");
                children.add(result);
                children.refresh();
              } else if (travellerType == "infant") {
                print("tarun calling3");
                infants.add(result);
                infants.refresh();
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: Colors.blueAccent),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            travellerType == "adult"
                ? 'Add new adult'
                : travellerType == "child"
                    ? 'Add new child'
                    : travellerType == "infant"
                        ? 'Add new infant'
                        : '',
            style: TextStyle(color: Colors.blueAccent),
          ),
        ),
      ],
    );
  }
}

class TravellerListWidget extends StatelessWidget {
  final RxList<Passenger> users;
  final String travellerType;
  final FareQuote.Results fareQuoteResults;

  const TravellerListWidget({
    Key? key,
    required this.users,
    required this.travellerType,
    required this.fareQuoteResults,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        constraints: const BoxConstraints(maxHeight: 250),
        width: Get.width,
        height: 100.0 * users.length,
        child: ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
              child: ListTile(
                leading: Checkbox(
                  value: user.isChecked,
                  onChanged: (value) {
                    users[index].isChecked = value!;
                    users.refresh();
                  },
                ),
                title: Text(
                  '${user.firstName} ${user.lastName}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  [
                    if (user.email.isNotEmpty) user.email,
                    if (user.contactNo.isNotEmpty) user.contactNo,
                  ].join(' ').isNotEmpty
                      ? [
                          if (user.email.isNotEmpty) user.email,
                          if (user.contactNo.isNotEmpty) user.contactNo,
                        ].join(' ')
                      : 'No contact info available',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () async {
                    var result = await Get.to(() => AddTravellerFlightScreen(
                          user,
                          travellerType: travellerType,
                          fareQuoteResults: fareQuoteResults,
                        ));

                    if (result != null && result is Passenger) {
                      result.paxType = "1";
                      users[index] = result;
                      users.refresh();
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Edit ${user.firstName} info"),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      );
    });

    // Obx(() =>
    //
    //  //Obx(() {
    //
    //
    //  );
  }
}
