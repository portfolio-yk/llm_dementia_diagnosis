import 'package:dependent/core/base/base_repository.dart';
import 'package:dependent/data/model/dementia_score.dart';
import 'package:dependent/data/model/gpt_request.dart';
import 'package:dependent/data/service/gpt_api.dart';
import 'package:dependent/data/service/my_api.dart';

class MyRepository {
  static MyRepository? _instance;
  static MyRepository get instance => _instance ??= MyRepository._();

  MyApi myApi = MyApi();

  MyRepository._() {
    _init();
  }

  _init() {}

  Future<bool> insertScore(DementiaScore dementiaScore) async {
    return myApi.insertScore(dementiaScore);
  }
}

extension MyRepositoryExtension on BaseRepository {
  Future<bool> insertScore(DementiaScore dementiaScore) async {
    return MyRepository.instance.insertScore(dementiaScore);
  }
}