import 'package:flutter_blue_plus/flutter_blue_plus.dart';

abstract class ObdRepository {
  Future<List<ScanResult>> scanDevices();
  Future<void> connect(BluetoothDevice device);
  Future<void> disconnect();
  Future<String> sendCommand(String command);
}
