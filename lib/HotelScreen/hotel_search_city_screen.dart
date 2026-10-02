import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Model/HotelModel/ResponseModel/hotel_suggestion.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/hotel_api.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Screens/Utills/common_text_widget.dart';
import 'package:makeyourtripapp/Model/HotelModel/ResponseModel/city_model.dart';

import 'hotel_search_screen.dart';

class HotelSearchCityScreen extends StatefulWidget {
  const HotelSearchCityScreen({Key? key}) : super(key: key);

  @override
  _HotelSearchCityScreenState createState() => _HotelSearchCityScreenState();
}

class _HotelSearchCityScreenState extends State<HotelSearchCityScreen> {
  final TextEditingController _controller = TextEditingController();
  Data selectedCity = Data();

  final RxList<Data> _filteredCities = <Data>[].obs;
  final RxBool _isLoading = false.obs;

  @override
  void initState() {
    super.initState();
  }

  void _filterCities(String query) async {
    if (query.isEmpty) {
      _filteredCities.clear();
      return;
    }

    setState(() async {
      _isLoading.value = true;
      try {
       // sleep(const Duration(milliseconds: 1000));
        List<Data> list = await HotelApi.getHotelSuggestion(query);
        _filteredCities.clear();
        _filteredCities.addAll(list);
        _filteredCities.refresh();
      } catch (e) {
        print('Error fetching hotel cities: $e');
        _filteredCities.clear();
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
          text: "Select Destination City",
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
                onChanged: _filterCities,
                decoration: InputDecoration(
                  labelText: "Destination City",
                  hintText: "Enter city name",
                  prefixIcon: Icon(
                    Icons.search,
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

                if (_filteredCities.isEmpty && _controller.text.isNotEmpty) {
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

                if (_filteredCities.isEmpty) {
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
                          text: 'Enter city name to find hotels',
                          fontSize: 14,
                          color: greyA1A,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: _filteredCities.length,
                  itemBuilder: (context, index) {
                    final city = _filteredCities[index];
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
                      child:  city.type == 'city' ? buildCityTile(city) : buildHotelTile(city),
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


  Widget? buildHotelTile(Data city) {
    if (city.type != 'hotel') {
      return null;
    }

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: redCA0.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.hotel,
          color: redCA0,
          size: 20,
        ),
      ),
      title: CommonTextWidget.PoppinsMedium(
        text: city.hotelName,
        fontSize: 16,
        color: black2E2,
      ),
      subtitle: city.address != null
          ? CommonTextWidget.PoppinsRegular(
        text: '${city.address}',
        fontSize: 12,
        color: grey717,
      )
          : null,
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: greyA1A,
        size: 16,
      ),
      onTap: () {
        selectedCity = city;
        HotelSearchController.searchHotelCode = "";
        Get.back(result: selectedCity);
      },
    );
  }

  Widget? buildCityTile(Data city) {
    if (city.type != 'city') {
      return null;
    }

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: redCA0.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.location_city_outlined,
          color: redCA0,
          size: 20,
        ),
      ),
      title: CommonTextWidget.PoppinsMedium(
        text: city.cityName,
        fontSize: 16,
        color: black2E2,
      ),
      subtitle: city.state != null
          ? CommonTextWidget.PoppinsRegular(
        text: '${city.state}',
        fontSize: 12,
        color: grey717,
      )
          : null,
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: greyA1A,
        size: 16,
      ),
      onTap: () {
         selectedCity = city;
         HotelSearchController.searchHotelCode = "";
        Get.back(result: selectedCity);
      },
    );
  }



}
