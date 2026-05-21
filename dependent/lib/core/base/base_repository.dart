
import 'package:dependent/data/model/test.dart';
import 'package:dependent/core/base/base_api.dart';

class BaseRepository {
  static BaseRepository? _instance;
  static BaseRepository get instance => _instance ??= BaseRepository._();

  BaseApi myApi = BaseApi();

  BaseRepository._() {
    _init();
  }

  _init() {}

  Future<Test> getTest(String deviceId) async {
    return myApi.getTest(deviceId);
  }
}