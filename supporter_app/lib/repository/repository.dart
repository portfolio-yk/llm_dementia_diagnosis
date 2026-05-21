import 'package:supporter_app/model/dementia_score.dart';
import 'package:supporter_app/model/message.dart';

abstract class MyRepository {
  Future<DementiaScore> getDementiaScore();
  Future<void> sendMessage(Message message);
}