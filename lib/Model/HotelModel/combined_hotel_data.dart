import 'package:makeyourtripapp/Model/HotelModel/ResponseModel/hotel_list_response.dart';
import 'package:makeyourtripapp/Model/HotelModel/ResponseModel/hotel_details_response.dart';
import 'ResponseModel/hotel_search_response.dart' as hotel_search_response;

// Combined data model to hold hotel information
class CombinedHotelData {
  final HotelListItem hotelItem;
  final hotel_search_response.HotelResult? search1Result;
  final HotelDetails? hotelDetails;

  CombinedHotelData({
    required this.hotelItem,
    this.search1Result,
    this.hotelDetails,
  });
}

