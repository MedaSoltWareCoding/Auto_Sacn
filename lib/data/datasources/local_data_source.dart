import 'package:hive/hive.dart';

class LocalDataSource {
  static const String boxName = 'autoScanBox';
  
  Future<void> saveSettings(String key, dynamic value) async {
    var box = await Hive.openBox(boxName);
    await box.put(key, value);
  }

  Future<dynamic> getSettings(String key) async {
    var box = await Hive.openBox(boxName);
    return box.get(key);
  }
}
