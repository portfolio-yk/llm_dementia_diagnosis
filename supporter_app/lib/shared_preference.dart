
import 'package:shared_preferences/shared_preferences.dart';

class LocalData {

  String key;
  Type type;
  dynamic defaultValue;

  LocalData({required this.key, required this.type, this.defaultValue});
}

resetAllData() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.remove('NOTICE');
}

setLocalData(LocalData localData, value) async {
  if (value.runtimeType != localData.type) {
    throw Exception("넣으려는 value가 세팅된 타입과 다릅니다만");
  }
  SharedPreferences prefs = await SharedPreferences.getInstance();

  try {
    switch (localData.type) {
      case bool:
        await prefs.setBool(localData.key, value);
        break;
      case int:
        await prefs.setInt(localData.key, value);
        break;
      case String:
        await prefs.setString(localData.key, value);
        break;
      case const (List<String>):
        await prefs.setStringList(localData.key, value);
      default:
        throw Exception('타입 에러');
    }
  } catch (e) {
    print(e);
  }
}

Future<dynamic> getLocalData(LocalData localData) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  switch (localData.type) {
    case bool:
      return prefs.getBool(localData.key) ?? localData.defaultValue;
    case int:
      return prefs.getInt(localData.key) ?? localData.defaultValue;
    case String:
      return prefs.getString(localData.key) ?? localData.defaultValue;
    case const (List<String>):
      return prefs.getStringList(localData.key) ?? localData.defaultValue;
    default:
      throw Exception('타입 에러');
  }

}