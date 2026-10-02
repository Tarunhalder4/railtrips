import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Screens/HomeScreen/DrawerScreen/language_screen.dart';
import 'package:makeyourtripapp/Screens/Utills/common_button_widget.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Controller/data_source_controller.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dataSourceController = Get.find<DataSourceController>();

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
          text: "Settings",
          color: white,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonTextWidget.PoppinsMedium(
                          text: "Country/Region",
                          color: black2E2,
                          fontSize: 16,
                        ),
                        Image.asset(settingImage1, height: 31, width: 109),
                      ],
                    ),
                    SizedBox(height: 35),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonTextWidget.PoppinsMedium(
                          text: "Language",
                          color: black2E2,
                          fontSize: 16,
                        ),
                        InkWell(
                          onTap: () {
                            Get.to(() => LanguageScreen());
                          },
                          child: Image.asset(settingImage2,
                              height: 31, width: 109),
                        ),
                      ],
                    ),
                    SizedBox(height: 35),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonTextWidget.PoppinsMedium(
                          text: "Currency",
                          color: black2E2,
                          fontSize: 16,
                        ),
                        CommonTextWidget.PoppinsMedium(
                          text: "Indian Rupee (₹)",
                          color: greyBCB,
                          fontSize: 14,
                        ),
                      ],
                    ),
                    SizedBox(height: 35),
                    // Data Source Toggle Section
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonTextWidget.PoppinsMedium(
                                    text: "Data Source",
                                    color: black2E2,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 4),
                                  Obx(() => CommonTextWidget.PoppinsMedium(
                                        text:
                                            "Currently using: ${dataSourceController.currentDataSource}",
                                        color: dataSourceController
                                            .currentDataSourceColor,
                                        fontSize: 12,
                                      )),
                                ],
                              ),
                              Obx(() => Switch(
                                    value:
                                        dataSourceController.useLiveData.value,
                                    onChanged: (value) {
                                      dataSourceController.toggleDataSource();
                                    },
                                    activeColor: Colors.green,
                                    inactiveThumbColor: Colors.orange,
                                    inactiveTrackColor: Colors.orange.shade200,
                                  )),
                            ],
                          ),
                          SizedBox(height: 8),
                          Obx(() => CommonTextWidget.PoppinsMedium(
                                text: dataSourceController.useLiveData.value
                                    ? "Live API calls will be made to fetch real-time data"
                                    : "Fake data from assets will be used for testing",
                                color: greyBCB,
                                fontSize: 11,
                              )),
                          SizedBox(height: 8),
                          // Debug buttons for testing
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () =>
                                    dataSourceController.setDataSource(false),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                ),
                                child: Text("Force Fake",
                                    style: TextStyle(
                                        fontSize: 10, color: Colors.white)),
                              ),
                              ElevatedButton(
                                onPressed: () =>
                                    dataSourceController.setDataSource(true),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                ),
                                child: Text("Force Live",
                                    style: TextStyle(
                                        fontSize: 10, color: Colors.white)),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          // Debug state button
                          Center(
                            child: ElevatedButton(
                              onPressed: () =>
                                  dataSourceController.debugCurrentState(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                              ),
                              child: Text("Debug State",
                                  style: TextStyle(
                                      fontSize: 10, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            CommonButtonWidget.button(
              buttonColor: redCA0,
              onTap: () {},
              text: "APPLY CHANGES",
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
