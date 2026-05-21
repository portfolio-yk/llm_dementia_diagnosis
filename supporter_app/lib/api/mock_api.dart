import 'dart:convert';
import 'package:supporter_app/api/api.dart';
import 'package:supporter_app/model/dementia_score.dart';
import 'package:supporter_app/model/message.dart';

class MockMyApi extends MyApi{
  Future<DementiaScore> getDementiaScore() async {
    final data = '{ "sense" : "0.0", "cognition" : "0.0" , "memory" : "20.0" , "dailylife" : "20.0",  "stuttering" : "0.0" }';
    DementiaScore dementiaScore = DementiaScore.fromJson(jsonDecode(data));
    print("더미 데이터1");
    return dementiaScore;
  }

  Future<bool> sendMessage(Message message) async {
    print("더미 데이터2");
    return true;
  }
}