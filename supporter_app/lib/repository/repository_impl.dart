
import 'package:supporter_app/api/api.dart';
import 'package:supporter_app/model/dementia_score.dart';
import 'package:supporter_app/model/message.dart';
import 'package:supporter_app/repository/repository.dart';

class MyRepositoryImpl implements MyRepository {
  MyRepositoryImpl({required this.api});

  final MyApi api;

  @override
  Future<DementiaScore> getDementiaScore() async {
    return api.getDementiaScore();
  }

  @override
  Future<bool> sendMessage(Message message) {
    return api.sendMessage(message);
  }
}