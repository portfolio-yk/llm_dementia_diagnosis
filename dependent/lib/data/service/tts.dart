import 'package:flutter_tts/flutter_tts.dart';

class Tts {
  late FlutterTts flutterTts;

  Tts() {
    flutterTts = FlutterTts();
    flutterTts.setLanguage("ko-KR");
  }

  Future speak(String voiceText) async {
    // await flutterTts.setVolume(volume);
    // await flutterTts.setSpeechRate(rate);
    // await flutterTts.setPitch(pitch);

    if (voiceText != null) {
      if (voiceText!.isNotEmpty) {
        await flutterTts.speak(voiceText!);
      }
    }
  }
}