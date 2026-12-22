import 'package:flutter/foundation.dart';

class Url {
  static final String companyUrl = "https://makeontrips.com/";

  static final String _base_url = "https://travelapi.makeontrips.com/api/"; /////////////// testing Api base Url

  static final String _flight_base_url = _base_url;
  static final String _bus_base_url = _base_url;
  static final String _hotel_base_url = "${_base_url}v2/Hotel/";
  static final String train_base_url = "https://railapi.railtips.com";

  static final String _pg_base_url = "https://travelapi.makeontrips.com/api/";

  // B2c for mobile Customer API base url
  static final String _b2c_user_account_base_url = "https://travelapi.makeontrips.com/api/";

  // web Customer API base url
  static final String _web_user_account_base_url = "https://appservices.go2trip.in/api/";

  // flight API endpoints start
  static String flightTokenUrl = "${_flight_base_url}Auth/login";
  static String flight_search = "${_flight_base_url}flight/search";
  static String getAirport = "${_flight_base_url}flight/GetAirport";
  static String fareQuote = "${_flight_base_url}flight/farequote";
  static String fareRule = "${_flight_base_url}flight/farerule";
  static String ssr = "${_flight_base_url}Flight/SSR";
  static String bookLcc = "${_flight_base_url}Flight/BookLCC";
  static String bookNonLcc = "${_flight_base_url}Flight/BookNonLCC";
  static String bookingReport = "${_flight_base_url}Booking/Report";
  static String bookingDetails = "${_flight_base_url}Booking/Details";
  static String cancelTicket = "${_flight_base_url}Flight/CancelTicket";
  static String cancellationCharges = "${_flight_base_url}Flight/CancellationReissueCharges";
  // flight API endpoints end

  // Bus API endpoints start
  static String bus_search = "${_bus_base_url}Bus/Search";
  static String bus_suggestion = "${_bus_base_url}Bus/GetSuggestion";
  static String bus_seat_layout = "${_bus_base_url}Bus/SeatLayout";
  static String bus_boarding_points = "${_bus_base_url}Bus/GetBoardingPoint";
  static String bus_hold_seat = "${_bus_base_url}Bus/HoldSeat";
  static String bus_book_ticket = "${_bus_base_url}Bus/BookTicket";
  static String bus_bookingReport = "${_bus_base_url}Booking/Report";
  //static String bus_cancel_ticket = "${_flight_base_url}Bus/CancelTicket";
  static String bus_cancel_ticket = "${_bus_base_url}Flight/CancelTicket";
  // Bus API endpoints end

  // hotel API endpoints start
  static String hotel_search = "${_hotel_base_url}Search";
  static String hotel_details = "${_hotel_base_url}GetHotelDetails";
  static String hotel_city_suggestion = "${_hotel_base_url}CitySuggestion";
  static String hotel_suggestion = "${_hotel_base_url}HotelSuggestion";
  static String hotel_pre_book = "${_hotel_base_url}PreBook";
  static String hotel_book = "${_hotel_base_url}Book";
  static String hotelBookingReport = "${_hotel_base_url}Report";
  static String hotelBookingDetails = "${_hotel_base_url}GetBookingDetails";
  static String hotelCancelBooking = "${_hotel_base_url}CancelBooking";
  static String hotel_list = "${_hotel_base_url}HotelList";
  // hotel API endpoints end

  // train Api
  static String trainStation = "$train_base_url/api/stations";
  static String trainSearch = "$train_base_url/api/trains";
  static String trainBook = "$train_base_url/api/bookings123456789";


  static String trainLoginOrSignup = "$train_base_url/api/loginorsignup";
  static String trainVerifyOtp = "$train_base_url/api/verifyotp";
  static String trainCustomersBookings = "$train_base_url/api/customers/bookings";
  static String trainCustomersPayments = "$train_base_url/api/customers/payments";

  // web Customer API endpoints start
  static String userAccountTokenUrl = "${_web_user_account_base_url}Login";
  static String sendOtp = "${_web_user_account_base_url}User/CustomerLogin";
  static String verifyOTP = "${_web_user_account_base_url}User/CustomerVerifyOTP";
  static String customerProfileById = "${_web_user_account_base_url}User/CustomerProfileById/";
  static String updateCustomerProfile = "${_web_user_account_base_url}User/UpdateCustomerProfile";
  // web Customer API endpoints end

  // B2c for mobile Customer API endpoints start
  static String customerGenerateOTP = "${_b2c_user_account_base_url}Customer/GenerateOTP";
  static String customerVerifyOTP = "${_b2c_user_account_base_url}Customer/VerifyOTP";
  static String customerCreateOrGet = "${_b2c_user_account_base_url}Customer/CreateOrGet";
  static String customerProfile = "${_b2c_user_account_base_url}Customer/Profile/";
  static String customerUpdateProfile = "${_b2c_user_account_base_url}Customer/UpdateProfile";
  static String customerUploadProfilePic = "${_b2c_user_account_base_url}Customer/upload-profile-pic";
  static String customerUpdateMobileEmail = "${_b2c_user_account_base_url}Customer/UpdateMobileEmail";
  static String customerImageBaseUrl = "${_b2c_user_account_base_url}Customer/image/";
  static String customerProfileImage = "https://travelapi.tripelco.com/ProfileImages/";

  // B2c for mobile Customer API endpoints end

  // Razorpay API endpoints start
  static String razorpayCreateOrder = "http://192.168.1.6:5000/api/razorpay/create-order";
  // Razorpay API endpoints end

  // MainPayment Gateway API endpoints start
  static String pgList = "${_pg_base_url}Payment/pglist";
  static String createOrder = "${_pg_base_url}Payment/CreateOrder";
  static String orderStatus = "${_pg_base_url}Payment/OrderStatus";
  static String paymentDetails = "${_pg_base_url}Payment/PaymentDetails";
  static String transactions = "${_pg_base_url}Payment/Transactions";
  static String refundPayment = "${_pg_base_url}Payment/Refund";
  static String refundStatus = "${_pg_base_url}Payment/RefundStatus";
  // MainPayment Gateway API endpoints end
  
  // Legacy Vegaah APIs (keeping for backward compatibility) start
  static final String _vegaah_base_url = "https://wsapi.tourquest.travel/api/";
  static String vegaahPayRequest = "${_vegaah_base_url}PgMasterApi/VegaahPayRequest";
  static String vegaahStatus = "${_vegaah_base_url}PgMasterApi/VegaahStatus";
  // Legacy Vegaah APIs (keeping for backward compatibility) end

  // phonePay Gateway API endpoints start
  static String phonePayAuthToken = "${_b2c_user_account_base_url}payment/SDKAuthToken";
  static String phonePayCreateOrder = "${_b2c_user_account_base_url}payment/SDKCreateOrderToken";
  static String phonePayGetStatus = "${_b2c_user_account_base_url}payment/SDKOrderStatus";
  static String phonePayRefundInitiate = "${_b2c_user_account_base_url}payment/SDKRefundInitiate";
  static String phonePayRefundStatus = "${_b2c_user_account_base_url}payment/SDKRefundStatus";
  // phonePay Gateway API endpoints start

  // EDSPL Payment APIs endPoints start
  static final String _edspl_base_url = "https://payment.edspltravels.com/api/";
  static String idfcFirstBankUPIIntent = "${_edspl_base_url}PgMasterApi/IdfcFirstBankUPIIntent";
  // EDSPL Payment APIs endPoints end

  /////// token generate credentials start
  static final String user_name = "Tech";
  static final String password = "Tech8878";
  /////// token generate credentials end


  /////// train token generate credentials start
  static final String tarin_user_name = "railtips";
  static final String train_password = "rlEYwXAYZucGkjf9DaKdKUkG";
  /////// train token generate credentials end


  static final bool featureDiable = kDebugMode;
  static int user_account_token_expiry_duration = 20 * 60 * 1000; // 20 min.

}

final String TAG = "komal";
