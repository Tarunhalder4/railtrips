import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/features/support/general%20_booking_queries_screen.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final List<Map<String, dynamic>> _guideItems = [
    {
      'icon': Icons.help_outline,
      'title': 'General Booking Queries',
      'subtitle': 'Not able to book ticket?',
    },
    {
      'icon': Icons.confirmation_number_outlined,
      'title': 'Modify or Cancel Booking',
      'subtitle': 'Train Booking Changes',
    },
    {
      'icon': Icons.receipt_long_outlined,
      'title': 'Issues in Booking Train Ticket',
      'subtitle': 'Issues related to Train Booking',
    },
    {
      'icon': Icons.settings_outlined,
      'title': 'Train Related Queries',
      'subtitle': 'Update email, phone no. or password',
    },
    {
      'icon': Icons.currency_rupee,
      'title': 'Payments & Refunds',
      'subtitle': 'Payments and EMI',
    },
    {
      'icon': Icons.map_outlined,
      'title': 'Vikalp Scheme',
      'subtitle': 'Vikalp Travel Plan for Passengers',
    },
    {
      'icon': Icons.shield_outlined, // Using a shield icon for FCF
      'title': 'Free Cancellation',
      'subtitle': 'Our Premium Services',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title:  const Padding(
        padding: EdgeInsets.fromLTRB(20,8, 8, 8),
        child: Text(
          'Support',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
            height: 1.3,
          ),
        ),
      ),
      centerTitle: true,
      ) ,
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

            // --- Quick Guide Title ---
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                'Quick Guide',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ),

            // --- List of Queries ---
            Expanded(
              child: ListView.separated(
                itemCount: _guideItems.length,
                padding: const EdgeInsets.only(bottom: 20),
                separatorBuilder: (context, index) {
                  return Divider(
                    color: Colors.grey.shade400,
                    thickness: 1,
                    indent: 70, // Indent to align with text
                    endIndent: 20,
                  );
                },
                itemBuilder: (context, index) {
                  final item = _guideItems[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Icon(
                      item['icon'],
                      color: Colors.grey.shade700,
                      size: 28,
                    ),
                    title: Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        item['subtitle'],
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
                      if(Url.featureDiable){
                        Get.to(() => GeneralBookingQueriesScreen());
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: Duration(milliseconds: 2000),
                            content: Text('coming Soon'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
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