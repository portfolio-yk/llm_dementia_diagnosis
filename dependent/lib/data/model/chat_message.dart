class ChatMessage{
  String content;
  String type;

  ChatMessage({required this.content, required this.type});

  Map<String, String> toMap() {
    Map<String, String> map = {
      'type' : type,
      'content' : content,
    };
    return map;
  }
}