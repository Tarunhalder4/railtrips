import 'models/ResponseModel/hotel_details_response.dart';
import 'models/ResponseModel/hotel_list_response.dart';
import 'models/ResponseModel/hotel_search_response.dart' as hotel_search_response;

class CombinedHotelData {
  final HotelListItem hotelItem;
  final hotel_search_response.HotelResult? search1Result;
  final HotelDetails? hotelDetails;

  double? distanceKm;

  CombinedHotelData({
    required this.hotelItem,
    this.search1Result,
    this.hotelDetails,
    this.distanceKm,
  });
}
