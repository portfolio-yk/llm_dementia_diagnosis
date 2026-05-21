import 'dart:convert';

import 'package:dependent/core/config/app_config.dart';
import 'package:dependent/data/model/test.dart';
import 'package:http/http.dart' as http;


class BaseApi {
  late http.Client httpClient;
  String baseUrl = AppConfig.BASE_URL;

  BaseApi() {
    httpClient = http.Client();
  }


  Future<Test> getTest(String deviceId) async {
    var response = await httpClient.get(
        Uri.parse(baseUrl),
        headers: {
          'deviceIdSearch': deviceId,
        }).timeout(const Duration(seconds: 5)
    );

    if (response.statusCode == 200) {
      final test = Test.fromJson(json.decode(response.body));
      return test;
    } else {
      throw Exception("200 아님");
    }
  }

}