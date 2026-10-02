import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  // Update these with your actual contact details
  static const String email = "support@gototrip.com";
  static const String phone = "+91 XXXXXXXXXX";
  static const String whatsapp = "+91 XXXXXXXXXX";
  static const String officeAddress = "Your Company Name\nCity, State, Country";

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      Get.snackbar(
        'Error',
        'Could not launch email app',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: white,
      );
    }
  }

  Future<void> _launchPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(' ', '').replaceAll('-', ''),
    );
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      Get.snackbar(
        'Error',
        'Could not launch phone app',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: white,
      );
    }
  }

  Future<void> _launchWhatsApp() async {
    final String phoneNumber = whatsapp.replaceAll(' ', '').replaceAll('-', '').replaceAll('+', '');
    final Uri whatsappUri = Uri.parse('https://wa.me/$phoneNumber');
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        'Error',
        'Could not launch WhatsApp',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: redCA0,
        colorText: white,
      );
    }
  }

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
          text: "Contact Us",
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
            // Introduction
            CommonTextWidget.PoppinsRegular(
              text: "We're here to help you with your travel needs. If you have any questions, booking issues, or feedback, feel free to reach out to us anytime.",
              color: grey717,
              fontSize: 14,
            ),
            SizedBox(height: 30),
            // Email Support
            _buildContactSection(
              icon: Icons.email_outlined,
              iconText: "📧",
              title: "Email Support",
              content: email,
              onTap: _launchEmail,
            ),
            SizedBox(height: 24),
            // Phone Support
            _buildContactSection(
              icon: Icons.phone_outlined,
              iconText: "📞",
              title: "Phone Support",
              content: "$phone\n\nSupport Hours:\nMonday – Sunday | 9:00 AM – 9:00 PM",
              onTap: _launchPhone,
            ),
            SizedBox(height: 24),
            // WhatsApp Support
            _buildContactSection(
              icon: Icons.chat_bubble_outline,
              iconText: "💬",
              title: "WhatsApp Support",
              content: "$whatsapp\n\nFast and easy support on WhatsApp.",
              onTap: _launchWhatsApp,
            ),
            SizedBox(height: 24),
            // Office Address (Optional)
            _buildInfoSection(
              icon: Icons.location_on_outlined,
              iconText: "📍",
              title: "Office Address",
              content: officeAddress,
            ),
            SizedBox(height: 30),
            // Feedback & Queries
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: greyE8E.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsMedium(
                    text: "📝 Feedback & Queries",
                    color: black2E2,
                    fontSize: 16,
                  ),
                  SizedBox(height: 12),
                  CommonTextWidget.PoppinsRegular(
                    text: "You can also contact us through the Support / Help section inside the app.",
                    color: grey717,
                    fontSize: 14,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Thank You Message
            Center(
              child: CommonTextWidget.PoppinsRegular(
                text: "We value your time and strive to respond as quickly as possible.\n\nThank you for choosing GoToTrip 🙏",
                color: grey717,
                fontSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildContactSection({
    required IconData icon,
    required String iconText,
    required String title,
    required String content,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: greyE8E, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: redFAE,
                borderRadius: BorderRadius.circular(8),
              ),
              child: CommonTextWidget.PoppinsRegular(
                text: iconText,
                color: redCA0,
                fontSize: 24,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonTextWidget.PoppinsSemiBold(
                    text: title,
                    color: black2E2,
                    fontSize: 16,
                  ),
                  SizedBox(height: 8),
                  CommonTextWidget.PoppinsRegular(
                    text: content,
                    color: grey717,
                    fontSize: 14,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: greyC7C, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String iconText,
    required String title,
    required String content,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyE8E, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: redFAE,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CommonTextWidget.PoppinsRegular(
              text: iconText,
              color: redCA0,
              fontSize: 24,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTextWidget.PoppinsSemiBold(
                  text: title,
                  color: black2E2,
                  fontSize: 16,
                ),
                SizedBox(height: 8),
                CommonTextWidget.PoppinsRegular(
                  text: content,
                  color: grey717,
                  fontSize: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
