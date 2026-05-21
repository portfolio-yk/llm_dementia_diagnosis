import 'package:flutter/cupertino.dart';

class AlarmDataProvider extends ChangeNotifier {
  String message = "";
  String _selectedAmPm = "AM";
  String get amPm => _selectedAmPm;
  String _selectedHour = "01";
  String get hour => _selectedHour;
  String _selectedMinute = "01";
  String get minute => _selectedMinute;

  setAmPm(String amPm) {
    _selectedAmPm = amPm;
    notifyListeners();
  }
  setHour(String hour) {
    _selectedHour = hour;
    notifyListeners();
  }
  setMinute(String minute) {
    _selectedMinute = minute;
    notifyListeners();
  }
}