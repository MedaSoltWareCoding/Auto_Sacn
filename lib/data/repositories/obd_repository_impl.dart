import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../../domain/repositories/obd_repository.dart';
import '../datasources/obd_data_source.dart';

class ObdRepositoryImpl implements ObdRepository {
  final ObdDataSource dataSource;

  ObdRepositoryImpl({required this.dataSource});

  @override
  Future<List<ScanResult>> scanDevices() {
    return dataSource.scanForDevices();
  }

  @override
  Future<void> connect(BluetoothDevice device) {
    return dataSource.connectToDevice(device);
  }

  @override
  Future<void> disconnect() {
    return dataSource.disconnect();
  }

  @override
  Future<String> sendCommand(String command) {
    return dataSource.sendObdCommand(command);
  }
}
