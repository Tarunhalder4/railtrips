import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
import 'package:makeyourtripapp/Constants/colors.dart';

// class TravellerSelectionPage extends StatefulWidget {
//
//   final Rx<TravellerAndCabinClass> rxTravellerAndCabinClass;
//   TravellerSelectionPage({Key? key, required this.rxTravellerAndCabinClass}) : super(key: key);
//
//   @override
//   _TravellerSelectionPageState createState() {
//     return _TravellerSelectionPageState();
//   }
// }

class TravellerSelectionPage extends StatefulWidget {
  final Rx<TravellerAndCabinClass> rxTravellerAndCabinClass;

  TravellerSelectionPage({Key? key, required this.rxTravellerAndCabinClass})
      : super(key: key);

  @override
  _TravellerSelectionPageState createState() => _TravellerSelectionPageState();
}

class _TravellerSelectionPageState extends State<TravellerSelectionPage> {
  late int adults;
  late int children;
  late int infants;
  late String selectedClass;

  @override
  void initState() {
    super.initState();
    adults = widget.rxTravellerAndCabinClass.value.adult;
    children = widget.rxTravellerAndCabinClass.value.child;
    infants = widget.rxTravellerAndCabinClass.value.infant;
    selectedClass = widget.rxTravellerAndCabinClass.value.cabinClass;
  }

  void incrementTraveller(String type) {
    setState(() {
      if (type == "Adults") {
        adults++;
      } else if (type == "Children") {
        children++;
      } else if (type == "Infants") {
        infants++;
      }
    });
  }

  void decrementTraveller(String type) {
    setState(() {
      if (type == "Adults" && adults > 1) {
        adults--;
      } else if (type == "Children" && children > 0) {
        children--;
      } else if (type == "Infants" && infants > 0) {
        infants--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final isTablet = width > 600;
    final isLargeScreen = width > 900;

    final horizontalPadding =
    isTablet ? (isLargeScreen ? width * 0.2 : width * 0.15) : 20.0;
    final verticalPadding = isTablet ? 50.0 : 20.0;
    final cardMaxWidth =
    isLargeScreen ? 900.0 : (isTablet ? 800.0 : double.infinity);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Select Travellers & Class",
          style: TextStyle(
            fontSize: isTablet ? 28 : 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: white,
        elevation: 0,
        toolbarHeight: isTablet ? 70 : 56,
        leading: IconButton(
          icon: Icon(
            Icons.close,
            color: Colors.black,
            size: isTablet ? 36 : 24,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(maxWidth: cardMaxWidth),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Travellers Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isTablet ? 40 : 20),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ADD NUMBER OF TRAVELLERS",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isTablet ? 24 : 16,
                        color: black2E2,
                      ),
                    ),
                    SizedBox(height: isTablet ? 32 : 20),
                    buildTravellerRow(
                        context, "Adults", "12 yrs & above", adults, isTablet),
                    Divider(height: isTablet ? 40 : 24, thickness: 1),
                    buildTravellerRow(
                        context, "Children", "2 – 12 yrs", children, isTablet),
                    Divider(height: isTablet ? 40 : 24, thickness: 1),
                    buildTravellerRow(
                        context, "Infants", "Under 2 yrs", infants, isTablet),
                  ],
                ),
              ),
              SizedBox(height: isTablet ? 40 : 24),
              // Cabin Class Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isTablet ? 40 : 20),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(isTablet ? 20 : 12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CHOOSE CABIN CLASS",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isTablet ? 24 : 16,
                        color: black2E2,
                      ),
                    ),
                    SizedBox(height: isTablet ? 28 : 16),
                    buildCabinClassButtons(context, isTablet, isLargeScreen),
                  ],
                ),
              ),
              SizedBox(height: isTablet ? 40 : 24),
              // Done Button
              Container(
                width: double.infinity,
                height: isTablet ? 70 : 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [green00A, Color(0xff00C9A7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(isTablet ? 18 : 12),
                ),
                child: InkWell(
                  onTap: () {
                    TravellerAndCabinClass traveller = TravellerAndCabinClass(
                      adult: adults,
                      child: children,
                      infant: infants,
                      cabinClass: selectedClass,
                    );
                    Get.back(result: traveller);
                  },
                  borderRadius: BorderRadius.circular(isTablet ? 18 : 12),
                  child: Center(
                    child: Text(
                      "DONE",
                      style: TextStyle(
                        color: white,
                        fontSize: isTablet ? 24 : 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTravellerRow(
      BuildContext context, String title, String subtitle, int count, bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isTablet ? 12 : 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isTablet ? 22 : 16,
                    color: black2E2,
                  ),
                ),
                SizedBox(height: isTablet ? 6 : 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: grey717,
                    fontSize: isTablet ? 18 : 12,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () => decrementTraveller(title),
                icon: Icon(
                  Icons.remove_circle_outline,
                  color: count > (title == "Adults" ? 1 : 0)
                      ? Colors.blue
                      : Colors.grey,
                  size: isTablet ? 48 : 28,
                ),
              ),
              Container(
                width: isTablet ? 70 : 40,
                alignment: Alignment.center,
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    fontSize: isTablet ? 28 : 18,
                    fontWeight: FontWeight.bold,
                    color: black2E2,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => incrementTraveller(title),
                icon: Icon(
                  Icons.add_circle_outline,
                  color: Colors.blue,
                  size: isTablet ? 48 : 28,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildCabinClassButtons(
      BuildContext context, bool isTablet, bool isLargeScreen) {
    final cabinClasses = [
      TravellerAndCabinClass.ECONOMY_AND_PREMIUM_ECONOMY,
      TravellerAndCabinClass.PREMIUM_ECONOMY,
      TravellerAndCabinClass.BUSINESS_CLASS,
      TravellerAndCabinClass.FIRST_CLASS,
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: isTablet ? 16 : 8,
      //runSpacing: isTablet ? 16 : 8,
      children: cabinClasses.map((cabinClass) {
        final isSelected = selectedClass == cabinClass;
        return ChoiceChip(
          label: Text(
            cabinClass,
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? white : black2E2,
            ),
          ),
          selected: isSelected,
          onSelected: (bool value) {
            setState(() {
              selectedClass = cabinClass;
            });
          },
          selectedColor: green00A,
          backgroundColor: Colors.grey.shade200,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isTablet ? 16 : 8),
            side: BorderSide(
              color: isSelected ? green00A : Colors.grey.shade300,
              width: isSelected ? 2.5 : 1.5,
            ),
          ),
        );
      }).toList(),
    );
  }
}

// Model class
class TravellerAndCabinClass {
  static String ECONOMY_AND_PREMIUM_ECONOMY = "Economy and Premium Economy";
  static String PREMIUM_ECONOMY = "Premium Economy";
  static String BUSINESS_CLASS = "Business class";
  static String FIRST_CLASS = "First class";

  int adult;
  int child;
  int infant;
  String cabinClass;

  TravellerAndCabinClass({
    required this.adult,
    required this.child,
    required this.infant,
    required this.cabinClass,
  });
}