import 'package:dependent/core/base/base_repository.dart';
import 'package:dependent/data/model/gpt_request.dart';
import 'package:dependent/data/service/gpt_api.dart';

class GptRepository {
  static GptRepository? _instance;
  static GptRepository get instance => _instance ??= GptRepository._();

  GptApi gptApi = GptApi();

  GptRepository._() {
    _init();
  }

  _init() {}

  Future<String> sendConversation(List<GptMessage> conversation) async {
    return gptApi.sendConversation(conversation);
  }
}

extension GptRepositoryExtension on BaseRepository {
  Future<String> sendConversation(List<GptMessage> conversation) async {
    return GptRepository.instance.sendConversation(conversation);
  }
}