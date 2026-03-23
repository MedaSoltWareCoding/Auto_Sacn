import 'package:get/get.dart';

class HomeController extends GetxController {
  var isConnected = false.obs;
  var rpm = 0.obs;
  var speed = 0.obs;
  var temp = 0.0.obs;
  var fuel = 0.0.obs;

  void toggleConnection() {
    isConnected.value = !isConnected.value;
    if (isConnected.value) {
      // Simulate live data
      rpm.value = 800;
      speed.value = 0;
      temp.value = 90.5;
      fuel.value = 75.0;
    } else {
      rpm.value = 0;
      speed.value = 0;
      temp.value = 0.0;
      fuel.value = 0.0;
    }
  }
}
