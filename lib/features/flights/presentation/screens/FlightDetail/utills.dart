import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../data/models/ResponseModel/response_model.dart';
import '../../../data/models/ResponseModel/ssr_response.dart';
import '../../../data/models/ResponseModel/fare_quote_response.dart' as FareQuote;
import '../../../data/models/RequestModel/book_lcc_request.dart';

double twoWayCalculateTotalFare(
    RxList<MealDynamicModel> selectedMeals,
    RxList<BaggageModel> selectedBaggage,
    double totalSeatPrice,
    RxList<Passenger> adults,
    RxList<Passenger> children,
    RxList<Passenger> infants,
    ResultModel? departureResultModel,
    ResultModel? returnResultModel) {
  double totalMealPrice = 0.0;
  for (var meal in selectedMeals) {
    totalMealPrice = totalMealPrice + meal.price;
  }

  double totalBaggagePrice = 0.0;
  for (var baggage in selectedBaggage) {
    totalBaggagePrice = totalBaggagePrice + baggage.price;
  }

  final int adultCount =
      adults.where((passenger) => passenger.isChecked).length;
  final int childCount =
      children.where((passenger) => passenger.isChecked).length;
  final int infantCount =
      infants.where((passenger) => passenger.isChecked).length;

  final int totalCount = adultCount + childCount + infantCount;

  final int countToUse = totalCount > 0 ? totalCount : 1;

  return (countToUse *
          (departureResultModel!.fare.publishedFare +
              returnResultModel!.fare.publishedFare) +
      totalMealPrice +
      totalBaggagePrice +
      totalSeatPrice);
}

// Comprehensive validation function for all required fields
bool validateRequiredFields(
    FareQuote.Results results,
    RxList<MealDynamicModel> selectedMeals,
    RxList<BaggageModel> selectedBaggage,
    double totalSeatPrice,
    {String? panNumber,
    String? passportNumber,
    String? passportExpiryDate,
    String? gstNumber,
    String? dateOfBirth,
    String? gender}) {
  final requiredFields = results.requiredFieldValidators;

  // Check PAN Number requirement
  if ((results.isPanRequiredAtBook || requiredFields.isPanRequired) &&
      (panNumber == null || panNumber.isEmpty)) {
    Fluttertoast.showToast(msg: "PAN Number is required");
    return false;
  }

  // Check Passport requirement
  if ((results.isPassportRequiredAtBook || requiredFields.isPassportRequired) &&
      (passportNumber == null || passportNumber.isEmpty)) {
    Fluttertoast.showToast(msg: "Passport Number is required");
    return false;
  }

  if ((results.isPassportRequiredAtBook || requiredFields.isPassportRequired) &&
      (passportExpiryDate == null || passportExpiryDate.isEmpty)) {
    Fluttertoast.showToast(msg: "Passport Expiry Date is required");
    return false;
  }

  // Check GST requirement
  if (results.isGstMandatory && (gstNumber == null || gstNumber.isEmpty)) {
    Fluttertoast.showToast(msg: "GST Number is required");
    return false;
  }

  // Check Date of Birth requirement
  if (requiredFields.isDateOfBirthRequired &&
      (dateOfBirth == null || dateOfBirth.isEmpty)) {
    Fluttertoast.showToast(msg: "Date of Birth is required");
    return false;
  }

  // Check Gender requirement
  if (requiredFields.isGenderRequired && (gender == null || gender.isEmpty)) {
    Fluttertoast.showToast(msg: "Gender is required");
    return false;
  }

  // Check Meal requirement
  if (requiredFields.isMealRequired && selectedMeals.isEmpty) {
    Fluttertoast.showToast(msg: "Meal selection is required");
    return false;
  }

  // // Check Seat requirement
  // if (requiredFields.isSeatRequired && totalSeatPrice == 0.0) {
  //   Fluttertoast.showToast(msg: "Seat selection is required");
  //   return false;
  // }

  return true;
}

// Helper function to calculate fare for individual passenger
double calculatePassengerFare(FareQuote.FareQuoteResponse fareQuoteResponse,
    String passengerPaxType, String fareType) {
  try {
    // Convert passenger type string to integer for comparison
    int passengerTypeInt;
    switch (passengerPaxType) {
      case "1":
        passengerTypeInt = 1;
        break;
      case '2':
        passengerTypeInt = 2;
        break;
      case '3':
        passengerTypeInt = 3;
        break;
      default:
        passengerTypeInt = 1; // Default to adult
    }

    // Find the matching fare breakdown for this passenger type
    for (var breakdown in fareQuoteResponse.response.results.fareBreakdown) {
      if (breakdown.passengerType == passengerTypeInt) {
        // Calculate per-passenger fare based on fare type
        if (breakdown.passengerCount > 0) {
          switch (fareType.toLowerCase()) {
            case 'basefare':
              return breakdown.baseFare / breakdown.passengerCount;
            case 'tax':
              return breakdown.tax / breakdown.passengerCount;
            case 'yqtax':
              return breakdown.yqTax / breakdown.passengerCount;
            default:
              return breakdown.baseFare / breakdown.passengerCount;
          }
        }
      }
    }

    // Fallback: if no matching breakdown found, use the first one
    if (fareQuoteResponse.response.results.fareBreakdown.isNotEmpty) {
      var firstBreakdown = fareQuoteResponse.response.results.fareBreakdown[0];
      if (firstBreakdown.passengerCount > 0) {
        switch (fareType.toLowerCase()) {
          case 'basefare':
            return firstBreakdown.baseFare / firstBreakdown.passengerCount;
          case 'tax':
            return firstBreakdown.tax / firstBreakdown.passengerCount;
          case 'yqtax':
            return firstBreakdown.yqTax / firstBreakdown.passengerCount;
          default:
            return firstBreakdown.baseFare / firstBreakdown.passengerCount;
        }
      }
    }

    // Final fallback: use total fare from main fare object
    switch (fareType.toLowerCase()) {
      case 'basefare':
        return fareQuoteResponse.response.results.fare.baseFare.toDouble();
      case 'tax':
        return fareQuoteResponse.response.results.fare.tax.toDouble();
      case 'yqtax':
        return fareQuoteResponse.response.results.fare.YQTax;
      default:
        return fareQuoteResponse.response.results.fare.baseFare.toDouble();
    }
  } catch (e) {
    print("Error calculating passenger fare for $fareType: $e");
    // Fallback to total fare if calculation fails
    switch (fareType.toLowerCase()) {
      case 'basefare':
        return fareQuoteResponse.response.results.fare.baseFare.toDouble();
      case 'tax':
        return fareQuoteResponse.response.results.fare.tax.toDouble();
      case 'yqtax':
        return fareQuoteResponse.response.results.fare.YQTax;
      default:
        return fareQuoteResponse.response.results.fare.baseFare.toDouble();
    }
  }
}

// Function to calculate total price including base fare, meals, baggage, and seats
double calculateOneWayTotalPrice(
    FareQuote.FareQuoteResponse fareQuoteResponse,
    RxList<MealDynamicModel> selectedMeals,
    RxList<BaggageModel> selectedBaggage,
    double totalSeatPrice) {
  // Base fare from API
  double baseFare = fareQuoteResponse.response.results.fare.offeredFare;

  // Calculate total meal price
  double totalMealPrice = 0.0;
  for (var meal in selectedMeals) {
    totalMealPrice += meal.price;
  }

  // Calculate total baggage price
  double totalBaggagePrice = 0.0;
  for (var baggage in selectedBaggage) {
    totalBaggagePrice += baggage.price;
  }

  // Return total: base fare + meals + baggage + seats
  return baseFare + totalMealPrice + totalBaggagePrice + totalSeatPrice;
}
