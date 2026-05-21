import 'dart:convert';

import 'package:supporter_app/config.dart';
import 'package:supporter_app/model/dementia_score.dart';
import 'package:http/http.dart' as http;
import 'package:supporter_app/model/message.dart';

class MyApi {
  Future<DementiaScore> getDementiaScore() async {
    http.Response response = await http.get(
        Uri.parse(Config.BASE_URL + "/getRecordfake"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return DementiaScore.fromJson(data["diagnosisResults"]["status"]);
    } else {
      throw Exception("200 아님");
    }
  }

  Future<bool> sendMessage(Message message) async {
    http.Response _response = await http.post(Uri.parse(Config.BASE_URL + "/recordRequest"), body: message.toJson());
    if (_response.statusCode == 200) {
      return true;
    } else {
      throw Exception("200 아님");
    }
  }
}