import 'package:get/get.dart';

class ActuationController extends GetxController {
  var isLightsOn = false.obs;
  var isWipersActive = false.obs;
  var isWindowsDown = false.obs;
  var isEngineRunning = false.obs;
  var isHvacActive = false.obs;

  void toggleLights() => isLightsOn.value = !isLightsOn.value;
  void toggleWipers() => isWipersActive.value = !isWipersActive.value;
  void toggleWindows() => isWindowsDown.value = !isWindowsDown.value;
  void toggleEngine() => isEngineRunning.value = !isEngineRunning.value;
  void toggleHvac() => isHvacActive.value = !isHvacActive.value;

  String get carStatus {
    List<String> activeSystems = [];
    if (isLightsOn.value) activeSystems.add('Lighting');
    if (isWipersActive.value) activeSystems.add('Wipers');
    if (isWindowsDown.value) activeSystems.add('Windows');
    if (isEngineRunning.value) activeSystems.add('Engine');
    if (isHvacActive.value) activeSystems.add('HVAC');
    
    return activeSystems.isEmpty ? 'All systems idle' : 'Active: ${activeSystems.join(", ")}';
  }
}
