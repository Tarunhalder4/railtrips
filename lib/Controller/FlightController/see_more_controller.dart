import 'package:get/get.dart';

class SeeMoreController extends GetxController {
  // ignore: prefer_typing_uninitialized_variables
  var seeMore;

  onIndexChange(index) {
    seeMore = index;
    update();
  }

  // // ignore: prefer_typing_uninitialized_variables
  // var selectedIndex1;
  //
  // onIndexChange1(index) {
  //   selectedIndex1 = index;
  //   update();
  // }
}