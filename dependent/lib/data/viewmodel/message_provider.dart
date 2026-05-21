import 'package:dependent/data/model/chat_message.dart';
import 'package:dependent/data/model/gpt_request.dart';
import 'package:flutter/material.dart';

class MessageProvider extends ChangeNotifier {
  List<ChatMessage> messages = [
    ChatMessage(content: "안녕하세요", type: "sender"),
    ChatMessage(content: "반갑습니다.", type: "receiver"),
  ];

  List<GptMessage> get gptMessageList => messages.map(
          (message) => GptMessage(message: message.toMap())
  ).toList();

  addMessage(ChatMessage message) {
    messages.add(message);
    notifyListeners();
  }
}