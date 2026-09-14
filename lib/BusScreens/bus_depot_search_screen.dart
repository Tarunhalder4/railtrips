import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/bus_api.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';

import '../Model/BusModel/bus_city.dart';

class BusDepotSearchScreen extends StatefulWidget {
  final bool isDeparture;

  const BusDepotSearchScreen({Key? key, required this.isDeparture})
      : super(key: key);

  @override
  _BusDepotSearchScreenState createState() => _BusDepotSearchScreenState();
}

class _BusDepotSearchScreenState extends State<BusDepotSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  BusCity selectedBusCity = BusCity(
    id: 0,
    cityId: 0,
    cityName: '',
  );

  final RxList<BusCity> _filteredBusCities = <BusCity>[].obs;
  final RxBool _isLoading = false.obs;

  @override
  void initState() {
    super.initState();
  }

  void _filterBusCities(String query) async {
    if (query.isEmpty) {
      _filteredBusCities.clear();
      return;
    }

    setState(() async {
      _isLoading.value = true;
      try {
        sleep(const Duration(milliseconds: 500));
        List<BusCity> list = await BusApi.getSuggestion(query);
        _filteredBusCities.clear();
        _filteredBusCities.addAll(list);
        _filteredBusCities.refresh();
      } catch (e) {
        print('Error fetching bus cities: $e');
        _filteredBusCities.clear();
      } finally {
        _isLoading.value = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: redCA0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: CommonTextWidget.PoppinsBold(
          text: widget.isDeparture
              ? "Select Departure City"
              : "Select Destination City",
          color: Colors.white,
          fontSize: 16,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search field
            Container(
              decoration: BoxDecoration(
                color: whiteF2F,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: greyD8D),
              ),
              child: TextField(
                controller: _controller,
                onChanged: _filterBusCities,
                decoration: InputDecoration(
                  labelText: widget.isDeparture ? "From City" : "To City",
                  hintText: "Enter city name",
                  prefixIcon: Icon(
                    widget.isDeparture
                        ? Icons.location_on
                        : Icons.location_on_outlined,
                    color: redCA0,
                  ),
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Results list
            Expanded(
              child: Obx(() {
                if (_isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: redCA0),
                  );
                }

                if (_filteredBusCities.isEmpty && _controller.text.isNotEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: grey717,
                        ),
                        const SizedBox(height: 16),
                        CommonTextWidget.PoppinsMedium(
                          text: 'No cities found',
                          fontSize: 16,
                          color: grey717,
                        ),
                        const SizedBox(height: 8),
                        CommonTextWidget.PoppinsRegular(
                          text: 'Try a different search term',
                          fontSize: 14,
                          color: greyA1A,
                        ),
                      ],
                    ),
                  );
                }

                if (_filteredBusCities.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_city,
                          size: 64,
                          color: grey717,
                        ),
                        const SizedBox(height: 16),
                        CommonTextWidget.PoppinsMedium(
                          text: 'Search for cities',
                          fontSize: 16,
                          color: grey717,
                        ),
                        const SizedBox(height: 8),
                        CommonTextWidget.PoppinsRegular(
                          text: 'Enter city name to find bus depots',
                          fontSize: 14,
                          color: greyA1A,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: _filteredBusCities.length,
                  itemBuilder: (context, index) {
                    final busCity = _filteredBusCities[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: greyE9E),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: redCA0.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.directions_bus,
                            color: redCA0,
                            size: 20,
                          ),
                        ),
                        title: CommonTextWidget.PoppinsMedium(
                          text: busCity.cityName,
                          fontSize: 16,
                          color: black2E2,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: greyA1A,
                          size: 16,
                        ),
                        onTap: () {
                          selectedBusCity = busCity;
                          Get.back(result: selectedBusCity);
                        },
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
