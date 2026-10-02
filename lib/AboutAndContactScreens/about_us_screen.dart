import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: redCA0,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: white, size: 20),
        ),
        title: CommonTextWidget.PoppinsSemiBold(
          text: "About Us",
          color: white,
          fontSize: 18,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            // Welcome Section
            CommonTextWidget.PoppinsSemiBold(
              text: "About Us",
              color: black2E2,
              fontSize: 24,
            ),
            SizedBox(height: 16),
            CommonTextWidget.PoppinsRegular(
              text: "Welcome to GoToTrip, your one-stop solution for booking Flights, Hotels, and Bus tickets quickly, securely, and affordably.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 16),
            CommonTextWidget.PoppinsRegular(
              text: "We are committed to making travel planning simple and stress-free. Whether you are traveling for business, leisure, or family trips, GoToTrip helps you find the best options at the best prices—all in one app.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 30),
            // What We Offer Section
            CommonTextWidget.PoppinsSemiBold(
              text: "What We Offer",
              color: black2E2,
              fontSize: 20,
            ),
            SizedBox(height: 20),
            _buildOfferItem("✈", "Flight Bookings", "Search, compare, and book domestic and international flights with ease."),
            SizedBox(height: 16),
            _buildOfferItem("🏨", "Hotel Reservations", "Choose from budget stays to luxury hotels with transparent pricing and trusted reviews."),
            SizedBox(height: 16),
            _buildOfferItem("🚌", "Bus Ticket Booking", "Book bus tickets across multiple routes with real-time seat availability."),
            SizedBox(height: 30),
            // Why Choose Us Section
            CommonTextWidget.PoppinsSemiBold(
              text: "Why Choose Us?",
              color: black2E2,
              fontSize: 20,
            ),
            SizedBox(height: 20),
            _buildFeatureItem("✔", "Easy-to-use mobile app"),
            SizedBox(height: 12),
            _buildFeatureItem("✔", "Secure payments"),
            SizedBox(height: 12),
            _buildFeatureItem("✔", "Transparent pricing"),
            SizedBox(height: 12),
            _buildFeatureItem("✔", "Fast booking & instant confirmation"),
            SizedBox(height: 12),
            _buildFeatureItem("✔", "24/7 customer support"),
            SizedBox(height: 12),
            _buildFeatureItem("✔", "Trusted travel partners"),
            SizedBox(height: 30),
            // Our Mission Section
            CommonTextWidget.PoppinsSemiBold(
              text: "Our Mission",
              color: black2E2,
              fontSize: 20,
            ),
            SizedBox(height: 16),
            CommonTextWidget.PoppinsRegular(
              text: "Our mission is to simplify travel booking by providing a reliable, fast, and user-friendly platform that saves time and money for every traveler.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 30),
            // Our Vision Section
            CommonTextWidget.PoppinsSemiBold(
              text: "Our Vision",
              color: black2E2,
              fontSize: 20,
            ),
            SizedBox(height: 16),
            CommonTextWidget.PoppinsRegular(
              text: "To become a trusted travel companion for millions of users by offering seamless booking experiences and exceptional customer service.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 30),
            // Customer Support Section
            CommonTextWidget.PoppinsSemiBold(
              text: "Customer Support",
              color: black2E2,
              fontSize: 20,
            ),
            SizedBox(height: 16),
            CommonTextWidget.PoppinsRegular(
              text: "We value our users and are always here to help. For any queries, issues, or feedback, please contact us through the Support section in the app.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 30),
            // Thank You Section
            Center(
              child: Column(
                children: [
                  CommonTextWidget.PoppinsMedium(
                    text: "Thank you for choosing GoToTrip.",
                    color: black2E2,
                    fontSize: 16,
                  ),
                  SizedBox(height: 8),
                  CommonTextWidget.PoppinsSemiBold(
                    text: "✨ Plan Smart. Travel Easy. ✨",
                    color: redCA0,
                    fontSize: 16,
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferItem(String icon, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTextWidget.PoppinsRegular(
          text: icon,
          color: redCA0,
          fontSize: 24,
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextWidget.PoppinsMedium(
                text: title,
                color: black2E2,
                fontSize: 16,
              ),
              SizedBox(height: 4),
              CommonTextWidget.PoppinsRegular(
                text: description,
                color: grey717,
                fontSize: 14,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(String icon, String text) {
    return Row(
      children: [
        CommonTextWidget.PoppinsRegular(
          text: icon,
          color: redCA0,
          fontSize: 18,
        ),
        SizedBox(width: 12),
        Expanded(
          child: CommonTextWidget.PoppinsRegular(
            text: text,
            color: grey717,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
