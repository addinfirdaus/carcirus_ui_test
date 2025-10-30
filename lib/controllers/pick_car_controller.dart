import 'package:get/get.dart';

class PickCarController extends GetxController {
  var selectedIndex = (-1).obs; // tidak ada yang dipilih di awal

  void selectCar(int index) {
    selectedIndex.value = index;
  }
}
