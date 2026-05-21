class GptRequest {
  List<GptMessage> conversation;

  GptRequest({required this.conversation});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = <String, dynamic>{};
    data['conversation'] = conversation;
    return data;
  }
}

class GptMessage {
  Map<String, String> message;

  GptMessage({required this.message});
}