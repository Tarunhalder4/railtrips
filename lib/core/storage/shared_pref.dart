import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/buses/data/models/bus_city.dart';
import '../../features/profile/data/passenger_model.dart';

class SharedPref {
  static String USER_TOKEN = "user_token";
  static String TRAIN_TOKEN = "tarin_token";
  static String TRAIN_AUTH_TOKEN = "tarin_auth_token";
  static String USER_TOKEN_TIME = "user_token_time";
  static String TRAIN_TOKEN_TIME = "train_token_time";
  static String FLIGHT_TOKEN = "flight_token";
  static String FLIGHT_TOKEN_TIME = "flight_token_time";
  static String FLIGHT_TOKEN_EXPIRES = "flight_token_expires";
  static String AGENT_ID_KEY = "agent_id";
  static String USER_PROFILE = "user_profile";
  static String RESPONSE_TYPE = "3";
  static String PASSENGER_LIST = "passenger_list";
  static String HOTEL_AGENT_ID = SharedPref.agentId; /////////// gototrip

  static String _agentId = "";

  static String get agentId => _agentId.isNotEmpty ? _agentId : "TE60000";

  static Future<void> saveAgentId(String id) async {
    _agentId = id;
    await saveDataInString(AGENT_ID_KEY, id);
  }

  static Future<void> loadAgentId() async {
    _agentId = await getDataString(AGENT_ID_KEY) ?? "";
  }

  //static String AGENT_ID = "LLF101";   /////////// bil payment

  // static String RAZORPAY_KEYS = "rzp_test_f2TCOBCw4SyMNh";
  // static String RAZORPAY_KEYS = "rzp_test_kL9pnzjyCDWHSw;

  /////////////// daker shab
  static String RAZORPAY_KEYS = "rzp_test_RkK9z7Iv862DZQ";
  static String RAZORPAY_SECRETS_KEYS = "1OlCrf2joOhHGDuqJSskoUEf";

  // static String RAZORPAY_KEYS = "rzp_test_Rjvcbq6infPyEw";
  // static String RAZORPAY_SECRETS_KEYS = "5N0El4jmYCbHkjPNEuKzKdab";

  static Future<void> saveDataInString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value); // Save string data
  }

  static Future<String?> getDataString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key); // Get string data
  }

  static Future<void> saveDataInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value); // Save string data
  }

  static Future<int?> getDataInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key); // Get string data
  }

  static Future<void> saveDataBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value); // Save string data
  }

  static Future<bool> getDataBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false; // Get string data
  }

  static Future<void> removeData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key); // Remove data
  }

  // static Future<void> clearAllData() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.clear(); // Clear all stored data
  // }

  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(userData); // Convert Map to JSON String
    await prefs.setString(USER_PROFILE, jsonString);
  }

  static Future<void> deleteUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(USER_PROFILE, "");
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(USER_PROFILE); // Get JSON String

    if (jsonString != null) {
      return jsonDecode(jsonString); // Convert JSON String back to Map
    }
    return null; // Return null if no data found
  }

  static Future<void> saveBusCity(BusCity? city, String key) async {
    final prefs = await SharedPreferences.getInstance();
    if (city == null) {
      return;
    }
    await prefs.setString(
      key,
      jsonEncode(city.toJson()),
    );
  }

  static Future<BusCity?> getBusCity(String key) async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(key);

    if (data == null) return null;

    final map = jsonDecode(data);

    return BusCity(
      id: map["id"],
      cityId: map["cityId"],
      cityName: map["cityName"],
    );
  }

  static Future<void> updatePassengerData(PassengerModel updatedPassenger) async {
    final prefs = await SharedPreferences.getInstance();
    final String? existingData = prefs.getString(PASSENGER_LIST);
    List<dynamic> list = existingData != null ? jsonDecode(existingData) : [];
    final index = list.indexWhere(
      (item) => item['id'] == updatedPassenger.id,
    );
    if (index != -1) {
      list[index] = updatedPassenger.toJson();
      await prefs.setString(
        PASSENGER_LIST,
        jsonEncode(list),
      );
    }
  }

  static savePassengerData(PassengerModel newPassenger) async {
    final prefs = await SharedPreferences.getInstance();
    final String? existingData = prefs.getString(PASSENGER_LIST);
    List<dynamic> list = existingData != null ? jsonDecode(existingData) : [];
    list.add(newPassenger.toJson());
    prefs.setString(PASSENGER_LIST, jsonEncode(list));
  }

  static Future<List<PassengerModel>> getPassengerData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? existingData = prefs.getString(PASSENGER_LIST);
    if (existingData == null) {
      return [];
    }
    final List<dynamic> list = jsonDecode(existingData);
    return list.map((item) => PassengerModel.fromJson(item)).toList();
  }

  static Future<void> removePassenger(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final String? existingData = prefs.getString(PASSENGER_LIST);
    if (existingData == null) return;
    final List<dynamic> list = jsonDecode(existingData);
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      await prefs.setString(PASSENGER_LIST, jsonEncode(list));
    }
  }
}
