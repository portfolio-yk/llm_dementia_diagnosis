import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dependent/data/service/tts.dart';
import 'package:flutter/cupertino.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:http/http.dart' as http;

class SpeechConversation {
  static SpeechConversation? _instance;
  static SpeechConversation get instance => _instance ??= SpeechConversation._();

  bool _hasSpeech = false;
  bool _logEvents = false;
  double level = 0.0;
  double minSoundLevel = 50000;
  double maxSoundLevel = -50000;
  String lastWords = '';
  String lastError = '';
  String lastStatus = '';
  String _currentLocaleId = '';
  List<LocaleName> _localeNames = [];
  final SpeechToText speech = SpeechToText();

  SpeechConversation._() {

  }

  List<String> fakeAnswers = ["응 나 조금 전에 약을 먹었어.", "기분이 무척 좋아", "날씨가 춥긴해도 나가서 산책하니까 좋아", ""];
  List<String> gptFakeAnswers = ["오 그럼 좋네요. 건강하시길 바랍니다. 요즘은 기분은 어떠세요?", "기분이 좋으시군요. 요즘 날씨는 어떤거 같나요? 추운날씨에도 나가서 산책을 하시나요?", "그렇네요. 산책하면서 상쾌한 기분을 느끼실 수 있겠네요. 건강에 유의하시면서 즐거운 시간 보내시길 바랄게요."];

  List<String> badFakeAnswers = ["뭐? 내가 약을 먹었었나? 그게 뭐가 중요해?", "그게 뭐가 중요해? 다 똑같아.", ""];
  List<String> badGptAnswers = ["죄송합니다 할아버지, 제가 확인차 물어본거에요. 그럼 오늘 날씨는 어때요? 창 밖을 보셨나요?", "할아버지, 혹시 뭔가 불편하신 점이 있으시면 언제든지 말씀해주세요. 저는 할아버지가 좋아하시는 이야기를 들어드리고 싶어요."];
  int answerCount = 0;

  init() async {
    speech.initialize();
    var systemLocale = await speech.systemLocale();
    _currentLocaleId = systemLocale!.localeId;
  }




  SpeechConversation() {
    speech.initialize();
  }

  List<Map<String, String>> conversation = [];


  Future<String> start(String talkId) async {
    String words = '';

    List<String> answers = [];
    List<String> gptAnswers = [];

    if(talkId == "1") {
      //정상
      answers = fakeAnswers;
      gptAnswers = gptFakeAnswers;
    } else {
      answers = badFakeAnswers;
      gptAnswers = badGptAnswers;
    }

    //final Completer<String> completer = Completer();
    await Future.delayed(Duration(milliseconds : 10000));

    //String answer = await sendQuestion(answers[0], talkId);
    await Tts().speak(gptAnswers[0]);

    await Future.delayed(Duration(milliseconds : 15000));

    //String answer2 = await sendQuestion(answers[1], talkId);
    await Tts().speak(gptAnswers[1]);

    await Future.delayed(Duration(milliseconds : 15000));


    //String answer3 = await sendQuestion(answers[2], talkId);
    await Tts().speak(gptAnswers[2]);


    // startListening((String result) async {
    //   print(
    //       'Result listener final: $result');
    //   words = result;
    //
    //   String answer = await sendQuestion(words, talkId);
    //
    //   if(answer == "") {
    //     completer.complete(words);
    //     return;
    //   }
    //
    //   await Tts().speak(answer);
    //
    //   start(talkId);
    // });

    return "";
  }





  Future<String> sendQuestion(String question, int talkID) async {
    print(question);
    try {
      http.Response _response = await http.post(
          Uri.parse("http://52.78.129.37/talk"), body: {"user" : "할머니" , "message" : question, "talkID" : talkID.toString(), "dateTime" : ""});
      if (_response.statusCode == 200) {
        final _data = json.decode(_response.body);
        return _data["answer"];
      } else {
        return "";
      }
    } catch (error) {
      return "";
    }
  }

  void sendConversation(List<Map<String, String>> conversation) {
    print(conversation);
  }

  void startListening(resultListener) {
    print('start listening');
    lastWords = '';
    lastError = '';
    // speech.listen(
    //     onResult: resultListener,
    //     listenFor: Duration(seconds: 10),
    //     pauseFor: Duration(seconds: 5),
    //     partialResults: true,
    //     localeId: _currentLocaleId,
    //     onSoundLevelChange: soundLevelListener,
    //     cancelOnError: true,
    //     listenMode: ListenMode.confirmation);

    Timer(Duration(seconds: 3), () {
      if(fakeAnswers.length - 1 < answerCount) {
        resultListener("");
        return;
      }
      resultListener(fakeAnswers[answerCount]);
      answerCount++;
    });

  }


  void soundLevelListener(double level) {
    minSoundLevel = min(minSoundLevel, level);
    maxSoundLevel = max(maxSoundLevel, level);

    print('sound : min $minSoundLevel max $maxSoundLevel');
  }

  void errorListener(SpeechRecognitionError error) {
    print(
        'Received error status: $error, listening: ${speech.isListening}');
  }

  void statusListener(String status) {
    print(
        'Received listener status: $status, listening: ${speech.isListening}');
  }
}