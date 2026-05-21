import 'package:dependent/core/base/base_api.dart';
import 'package:dependent/data/model/dementia_score.dart';

class MyApi extends BaseApi {

  Future<bool> insertScore(DementiaScore dementiaScore) async {
    var response = await httpClient.get(
        Uri.parse('$baseUrl/dementia/create'),
        headers: dementiaScore.toJson()
      ).timeout(const Duration(seconds: 5)
    );

    if (response.statusCode == 200) {
      //TODO final test = Test.fromJson(json.decode(response.body));
      return true;
    } else {
      throw Exception("200 아님");
    }
  }
}