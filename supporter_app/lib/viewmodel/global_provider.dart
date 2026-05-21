import 'package:flutter/material.dart';
import 'package:supporter_app/api/api.dart';
import 'package:supporter_app/api/mock_api.dart';
import 'package:supporter_app/model/alarm.dart';
import 'package:supporter_app/model/dementia_score.dart';
import 'package:supporter_app/repository/repository_impl.dart';
import 'package:supporter_app/shared_preference.dart';

class GlobalProvider extends ChangeNotifier {

  GlobalProvider() {
    repository = MyRepositoryImpl(api: MyApi());
    setAlarmData();
  }

  late MyRepositoryImpl repository;

  List<Alarm> _alarmData = [
  ];

  List<Alarm> get alarmData => _alarmData;

  DementiaScore _dementiaScore = DementiaScore(
      sense: 0.0, cognition: 0.0, conversation: 0.0, stuttering: 0.0, memory: 0.0, dailylife: 0.0);
  DementiaStatus get dementiaStatus => _dementiaScore.toStatus();

  int get dangerDementia => _dementiaScore.toStatus().toDanger();

  setDementiaScore() async {
    final dementiaScore = await repository.getDementiaScore();
    _dementiaScore = dementiaScore;
    notifyListeners();
  }

  setAlarmData() async {
    List<String> alarmStringList = await getLocalData(LocalData(key: "alarm", type: List<String>));
    _alarmData = alarmStringList.map((e) {
        print("ASDDSA" + e);
       final value = e.split("_");
       return Alarm(message: value[0], time: value[1]);
    }).toList();
    notifyListeners();
  }

  add(String message, String time) {
    _alarmData.add(Alarm(message: message, time: time));
    store();
    notifyListeners();
  }
  remove(int index) {
    _alarmData.removeAt(index);
    store();
    notifyListeners();
  }
  store() {
    List<String> alarmStringList = _alarmData.map((e) => "${e.message}_${e.time}").toList();
    setLocalData(LocalData(key: "alarm", type: List<String>), alarmStringList);
  }
}