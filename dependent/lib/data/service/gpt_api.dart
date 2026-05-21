import 'package:dependent/data/model/gpt_request.dart';
import 'package:http/http.dart' as http;


class GptApi {
  late http.Client httpClient;
  String baseUrl = "";

  GptApi() {
    httpClient = http.Client();
  }

  Future<String> sendConversation(List<GptMessage> conversation) async {
    //GptRequest(conversation: conversation);
    return "하이하이";

    // var response = await httpClient.get(
    //     Uri.parse(baseUrl),
    //     headers: {
    //       'deviceIdSearch': deviceId,
    //     }).timeout(const Duration(seconds: 5)
    // );
    //
    // if (response.statusCode == 200) {
    //   final test = "";
    //   return test;
    // } else {
    //   throw Exception("200 아님");
    // }
  }
}
